import 'dart:convert';

import 'package:dart_kitchen_contract/dart_kitchen_contract.dart';

import 'dart:async';
import 'dart:ui' show Size;

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:kitchen_app/kitchen.dart';
import 'package:kitchen_app/main.dart';

final _at = DateTime.utc(2026, 12, 1);

final _card = RecipeCardDto(
  id: 'shakshuka',
  title: 'Shakshuka',
  summary: 'Eggs in tomato sauce.',
  chef: 'Noor',
  emoji: '🍳',
  minutes: 30,
  tags: ['breakfast'],
  likes: 3,
  createdAt: _at,
  house: true,
);

/// Answers `POST /rpc` like the server, from [answers] by method name.
final _calls = <String>[];

http.Client _server(Map<String, Object? Function(Object? input)> answers) =>
    MockClient((request) async {
      final call = jsonDecode(request.body) as Map<String, dynamic>;
      _calls.add(call['method'] as String);
      final answer = answers[call['method']];
      if (answer == null) {
        return http.Response(
          '{"error":{"code":"NOT_FOUND","message":"nope"}}',
          404,
        );
      }
      final result = answer(call['input']);
      if (result is RpcException) {
        return http.Response(
          jsonEncode({'error': result.toResponse().toJson()['error']}),
          result.statusCode,
          headers: {'content-type': 'application/json'},
        );
      }
      return http.Response(
        jsonEncode({'data': result}),
        200,
        headers: {'content-type': 'application/json; charset=utf-8'},
      );
    });

/// A kitchen whose live feed is [events], with no WebSocket.
class _Kitchen extends Kitchen {
  _Kitchen(http.Client client)
    : super(apiUrl: 'http://kitchen.test', httpClient: client);

  final feed = StreamController<ActivityDto>.broadcast();

  @override
  Stream<ActivityDto> live() => feed.stream;
}

final _answers = <String, Object? Function(Object?)>{
  'recipe.list': (_) => RecipeListDto(
    items: [_card],
    tags: const [TagCountDto(tag: 'breakfast', count: 1)],
    total: 1,
  ).toJson(),
  'activity.stats': (_) => const KitchenStatsDto(
    recipes: 1,
    chefs: 1,
    likes: 3,
    watching: 2,
  ).toJson(),
  'recipe.get': (input) => RpcException.notFound('There is no recipe "x".'),
};

void main() {
  setUp(() {
    final view =
        TestWidgetsFlutterBinding.instance.platformDispatcher.views.first;
    view.physicalSize = const Size(1400, 1000);
    view.devicePixelRatio = 1;
  });

  testWidgets('lists recipes, tags, numbers and the live feed', (tester) async {
    addTearDown(tester.view.reset);
    final kitchen = _Kitchen(_server(_answers));

    await tester.pumpWidget(KitchenApp(kitchen: kitchen));
    await tester.pumpAndSettle();

    expect(find.text('Shakshuka'), findsOneWidget);
    expect(find.text('breakfast · 1'), findsOneWidget);
    expect(find.text('2 watching now'), findsOneWidget);
    expect(find.text('3'), findsOneWidget);

    kitchen.feed.add(
      ActivityDto(
        kind: ActivityKind.liked,
        recipeId: 'shakshuka',
        title: 'Shakshuka',
        emoji: '🍳',
        chef: 'Noor',
        likes: 4,
        at: _at,
      ),
    );
    await tester.pumpAndSettle(const Duration(seconds: 3));

    expect(find.textContaining('Someone liked'), findsOneWidget);
    // The like from the feed changes the card in place.
    expect(find.text('4'), findsOneWidget);
  });

  testWidgets('a recipe that is gone gets the not-found page', (tester) async {
    addTearDown(tester.view.reset);
    final kitchen = _Kitchen(_server(_answers));

    await tester.pumpWidget(KitchenApp(kitchen: kitchen));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Shakshuka'));
    await tester.pumpAndSettle();

    expect(find.text('Nothing on this plate'), findsOneWidget);
    expect(find.text('There is no recipe "x".'), findsOneWidget);
  });

  testWidgets('a burst of feed events reloads once', (tester) async {
    addTearDown(tester.view.reset);
    final kitchen = _Kitchen(_server(_answers));
    await tester.pumpWidget(KitchenApp(kitchen: kitchen));
    await tester.pumpAndSettle();
    _calls.clear();

    for (var n = 0; n < 6; n++) {
      kitchen.feed.add(
        ActivityDto(
          kind: ActivityKind.added,
          recipeId: 'r$n',
          title: 'Recipe $n',
          emoji: '🍳',
          chef: 'Noor',
          likes: 0,
          at: _at.add(Duration(minutes: n)),
        ),
      );
    }
    await tester.pumpAndSettle(const Duration(seconds: 3));

    expect(_calls, ['recipe.list', 'activity.stats']);
  });
}
