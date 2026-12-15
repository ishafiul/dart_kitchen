// Dart Kitchen's server: the recipe API (RPC on POST /rpc and over a
// WebSocket on /rpc/ws, REST on /recipes, OpenAPI on /openapi.json).
//
// On Dart on Demand it serves the app's private socket (APP_SOCKET), and the
// node serves the Flutter web app from public/ without waking it. Run alone,
// it serves on PORT (default 8080), public/ included, with CORS for
// `flutter run -d chrome`.
import 'dart:io';

import 'package:dart_kitchen/dart_kitchen.dart';
import 'package:dart_orpc/dart_orpc.dart';

Future<void> main() async {
  final socket = Platform.environment['APP_SOCKET'];
  final onDod = socket != null && socket.isNotEmpty;

  final app = await const AppModule().buildRpcApp(
    openApi: const OpenApiDocumentOptions(
      title: 'Dart Kitchen API',
      description:
          'Recipes, likes and a live feed, from one dart_orpc '
          'contract. The Flutter web app calls it with the generated '
          'typed client.',
    ),
    webSocket: const RpcWebSocketServerOptions(),
    // On the node, public/ is served without waking the app.
    staticAssets: onDod
        ? null
        : const RpcHttpStaticOptions(directory: 'public'),
    middleware: [if (!onDod) createCorsMiddleware()],
  );

  final RpcHttpServer server;
  if (onDod) {
    // listenUnix needs the path free; a crashed run can leave it behind.
    final file = File(socket);
    if (file.existsSync()) file.deleteSync();
    server = await app.listenUnix(socket);
  } else {
    final port = int.tryParse(Platform.environment['PORT'] ?? '') ?? 8080;
    server = await app.listen(port, hostname: '127.0.0.1');
    stdout.writeln('Dart Kitchen on http://127.0.0.1:$port');
  }

  // The runtime stops an idle app with SIGTERM, after its requests finish.
  // Closing the server disposes KitchenStore, which saves the last likes.
  var stopping = false;
  Future<void> stop(ProcessSignal _) async {
    if (stopping) return;
    stopping = true;
    await server.close(gracePeriod: const Duration(seconds: 3));
    exit(0);
  }

  ProcessSignal.sigterm.watch().listen(stop);
  ProcessSignal.sigint.watch().listen(stop);
}
