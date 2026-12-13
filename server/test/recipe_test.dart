import 'package:dart_kitchen/modules/activity/activity_dtos.dart';
import 'package:dart_kitchen/modules/recipe/recipe_dtos.dart';
import 'package:dart_kitchen/modules/recipe/recipe_service.dart';
import 'package:dart_kitchen/store/activity_hub.dart';
import 'package:dart_kitchen/store/kitchen_store.dart';
import 'package:dart_orpc/dart_orpc.dart';
import 'package:test/test.dart';

// Run alone, dod_platform keeps the store in memory.
void main() {
  late ActivityHub hub;
  late RecipeService recipes;

  setUp(() {
    hub = ActivityHub();
    recipes = RecipeService(KitchenStore(), hub);
  });

  CreateRecipeDto pizza({List<String> tags = const ['Dinner']}) =>
      CreateRecipeDto(
        title: 'Pizza night',
        chef: 'Sam',
        emoji: '🍕',
        minutes: 30,
        servings: 2,
        tags: tags,
        ingredients: const [
          IngredientDto(amount: 250, unit: 'g', name: 'flour'),
        ],
        steps: const ['Make the dough and bake it.'],
      );

  test('the house recipes are always there', () async {
    final list = await recipes.list(const ListRecipesDto());
    expect(list.total, greaterThanOrEqualTo(12));
    expect(list.tags.first.count, greaterThanOrEqualTo(list.tags.last.count));
  });

  test('search looks in ingredients and filters by tag', () async {
    final list = await recipes.list(
      const ListRecipesDto(q: 'chipotle', tag: 'spicy'),
    );
    expect(list.items.map((r) => r.id), ['chicken-tinga-tacos']);
  });

  test('sorts by time', () async {
    final list = await recipes.list(const ListRecipesDto(sort: 'quickest'));
    final minutes = [for (final r in list.items) r.minutes];
    expect(minutes, [...minutes]..sort());
  });

  test('an unknown sort is a validation issue on sort', () async {
    await expectLater(
      recipes.list(const ListRecipesDto(sort: 'tastiest')),
      throwsA(
        isA<RpcException>().having(
          (e) => e.validationIssues.single.path,
          'path',
          ['sort'],
        ),
      ),
    );
  });

  test('adds a recipe, tells the feed, and finds it', () async {
    final events = <ActivityDto>[];
    final feed = hub.watch(const []).listen(events.add);

    final recipe = await recipes.create(pizza());
    await Future<void>.delayed(Duration.zero);

    expect(recipe.tags, ['dinner']);
    expect(recipe.house, isFalse);
    expect((await recipes.get(recipe.id)).title, 'Pizza night');
    expect(events.single.kind, ActivityKind.added);
    await feed.cancel();
    expect(hub.watching, 0);
  });

  test('reports each bad list item by its path', () async {
    await expectLater(
      recipes.create(pizza(tags: ['ok', 'two words'])),
      throwsA(
        isA<RpcException>().having(
          (e) => [for (final i in e.validationIssues) i.path],
          'paths',
          [
            ['tags', 1],
          ],
        ),
      ),
    );
  });

  test('likes count up and a missing recipe is NOT_FOUND', () async {
    expect((await recipes.like('shakshuka')).likes, 1);
    expect((await recipes.like('shakshuka')).likes, 2);
    await expectLater(
      recipes.like('nope'),
      throwsA(
        isA<RpcException>().having(
          (e) => e.code,
          'code',
          RpcErrorCode.notFound,
        ),
      ),
    );
  });
}
