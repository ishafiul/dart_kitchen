import 'dart:async';
import 'dart:math';

import 'package:dart_kitchen_contract/dart_kitchen_contract.dart';
import 'package:http/http.dart' as http;

/// The API's address. The server serves this app, so it's this page's
/// origin; `flutter run -d chrome --dart-define=API_URL=http://127.0.0.1:8080`
/// points the app at a server run alone.
const _apiUrl = String.fromEnvironment('API_URL');

/// Dart Kitchen's API, through the client generated from the server's
/// controllers ([AppClient], from the dart_kitchen_contract package).
class Kitchen {
  Kitchen({String? apiUrl, this.httpClient})
    : base = Uri.parse(
        apiUrl ?? (_apiUrl.isNotEmpty ? _apiUrl : Uri.base.origin),
      );

  final Uri base;

  /// For tests: answers the calls instead of the network.
  final http.Client? httpClient;

  /// Calls over HTTP: `POST /rpc`, one request per call.
  late final AppClient api = AppClient(
    transports: RpcClientTransports.unary(
      HttpRpcTransport(
        baseUrl: base.toString(),
        client: httpClient,
        interceptors: const [RpcRetryInterceptor()],
      ),
    ),
  );

  /// The live feed, over a WebSocket (`/rpc/ws`). When it drops, it's
  /// opened again, waiting longer each time; each connection starts with the
  /// latest events again.
  ///
  /// Cancelling closes the socket itself: cancelling a typed stream only
  /// takes effect at its next event (the client's stream is an `async*`
  /// generator waiting in `await for`), and a quiet feed may have none for a
  /// long time.
  Stream<ActivityDto> live() {
    final socketUri = base.replace(
      scheme: base.scheme == 'https' ? 'wss' : 'ws',
      path: '/rpc/ws',
    );
    WebSocketRpcTransport? socket;
    var stopped = false;
    late final StreamController<ActivityDto> events;

    Future<void> run() async {
      var wait = const Duration(seconds: 1);
      while (!stopped) {
        try {
          final connected = socket = await WebSocketRpcTransport.connect(
            socketUri,
          );
          // Left while it was connecting: close it below, don't listen.
          if (!stopped) {
            wait = const Duration(seconds: 1);
            final ended = Completer<void>();
            AppClient(transports: RpcClientTransports.duplex(connected))
                .activity
                .live()
                .listen(
                  events.add,
                  onError: (Object _) {
                    if (!ended.isCompleted) ended.complete();
                  },
                  onDone: () {
                    if (!ended.isCompleted) ended.complete();
                  },
                );
            await ended.future;
          }
        } on Object {
          // Refused: try again below.
        }
        unawaited(socket?.close());
        socket = null;
        if (stopped) break;
        await Future<void>.delayed(wait);
        wait = Duration(seconds: min(wait.inSeconds * 2, 30));
      }
    }

    events = StreamController<ActivityDto>(
      onListen: () => unawaited(run()),
      onCancel: () async {
        stopped = true;
        await socket?.close();
      },
    );
    return events.stream;
  }
}

/// Words for a failed call.
String describeError(Object error) => switch (error) {
  RpcException(code: RpcErrorCode.notFound, :final message) => message,
  RpcException(code: RpcErrorCode.resourceExhausted, :final message) => message,
  RpcException(code: RpcErrorCode.unavailable) =>
    'The kitchen is busy right now. Try again in a moment.',
  RpcException(:final message) => message,
  RpcClientException() =>
    'Can\'t reach the kitchen. Check your connection and try again.',
  _ => 'Something went wrong: $error',
};

/// A failed call's validation issues by field (`title`,
/// `ingredients.2.name`, `steps.0`), for showing next to each field.
Map<String, String> fieldErrors(Object error) => switch (error) {
  RpcException(:final validationIssues) => {
    for (final issue in validationIssues.reversed)
      issue.path.join('.'): issue.message,
  },
  _ => const {},
};
