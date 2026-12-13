import 'package:dart_orpc/dart_orpc.dart';

import '../../store/activity_hub.dart';
import '../../store/kitchen_store.dart';
import '../activity/activity_dtos.dart';
import 'recipe_dtos.dart';

@Service()
final class RecipeService {
  RecipeService(this.store, this.hub);

  final KitchenStore store;
  final ActivityHub hub;

  Future<RecipeListDto> list(ListRecipesDto input) async {
    final all = await store.all();
    final words = (input.q ?? '').toLowerCase().split(' ')
      ..removeWhere((w) => w.isEmpty);
    final tag = input.tag?.toLowerCase();

    final items = all.where((recipe) {
      if (tag != null && tag.isNotEmpty && !recipe.tags.contains(tag)) {
        return false;
      }
      if (words.isEmpty) return true;
      final text = [
        recipe.title,
        recipe.summary,
        recipe.chef,
        ...recipe.tags,
        for (final i in recipe.ingredients) i.name,
      ].join(' ').toLowerCase();
      return words.every(text.contains);
    }).toList();

    final sort =
        RecipeSort.values.asNameMap()[input.sort] ??
        (throw RpcException.badRequest(
          'Sort by newest, popular or quickest.',
          details: rpcValidationIssueDetails([
            RpcValidationIssue(
              path: ['sort'],
              code: 'invalid',
              message: 'Sort by newest, popular or quickest.',
            ),
          ]),
        ));
    items.sort(switch (sort) {
      RecipeSort.newest => (a, b) => b.createdAt.compareTo(a.createdAt),
      RecipeSort.popular =>
        (a, b) => b.likes != a.likes
            ? b.likes.compareTo(a.likes)
            : b.createdAt.compareTo(a.createdAt),
      RecipeSort.quickest => (a, b) => a.minutes.compareTo(b.minutes),
    });

    final tags = <String, int>{};
    for (final recipe in all) {
      for (final t in recipe.tags) {
        tags[t] = (tags[t] ?? 0) + 1;
      }
    }
    final tagCounts =
        [
          for (final MapEntry(:key, :value) in tags.entries)
            TagCountDto(tag: key, count: value),
        ]..sort(
          (a, b) => b.count != a.count
              ? b.count.compareTo(a.count)
              : a.tag.compareTo(b.tag),
        );

    return RecipeListDto(
      items: [for (final r in items) _card(r)],
      tags: tagCounts,
      total: all.length,
    );
  }

  Future<RecipeDto> get(String id) async =>
      await store.find(id) ??
      (throw RpcException.notFound(
        'There is no recipe "$id". Recipes people add are kept for a week.',
      ));

  Future<RecipeDto> create(CreateRecipeDto input) async {
    _check(input);
    if (store.addedCount >= KitchenStore.maxAdded) {
      throw RpcException(
        code: RpcErrorCode.resourceExhausted,
        message:
            'The kitchen is full. Older recipes leave after a week; '
            'try again then.',
      );
    }
    final recipe = await store.add(
      RecipeDto(
        id: '',
        title: input.title.trim(),
        summary: input.summary.trim(),
        chef: input.chef.trim(),
        emoji: input.emoji,
        minutes: input.minutes,
        servings: input.servings,
        tags: {for (final t in input.tags) _tag(t)}.toList(),
        ingredients: [
          for (final i in input.ingredients)
            i.copyWith(unit: i.unit.trim(), name: i.name.trim()),
        ],
        steps: [for (final s in input.steps) s.trim()],
        likes: 0,
        createdAt: DateTime.now().toUtc(),
        house: false,
      ),
    );
    hub.publish(_event(ActivityKind.added, recipe));
    return recipe;
  }

  Future<LikeResultDto> like(String id) async {
    final recipe = await get(id);
    final likes = await store.like(id);
    hub.publish(_event(ActivityKind.liked, recipe.copyWith(likes: likes)));
    return LikeResultDto(id: id, likes: likes);
  }

  /// The checks Luthor can't express on the DTO: list sizes and the items
  /// of lists of strings. Reported the same way, so the app shows each one
  /// next to its field.
  void _check(CreateRecipeDto input) {
    final issues = <RpcValidationIssue>[];
    void issue(List<Object> path, String code, String message) => issues.add(
      RpcValidationIssue(path: path, code: code, message: message),
    );

    if (input.title.trim().length < 3) {
      issue(['title'], 'tooShort', 'Give it a name of at least 3 letters.');
    }
    if (input.chef.trim().length < 2) {
      issue(['chef'], 'tooShort', 'Sign it with at least 2 letters.');
    }
    if (input.tags.length > 5) {
      issue(['tags'], 'tooBig', 'Up to 5 tags.');
    }
    for (final (n, tag) in input.tags.indexed) {
      if (!RegExp(r'^[a-z0-9][a-z0-9-]{0,23}$').hasMatch(_tag(tag))) {
        issue(['tags', n], 'invalid', 'Tags are one word: letters, digits, -.');
      }
    }
    if (input.ingredients.isEmpty) {
      issue(['ingredients'], 'tooSmall', 'Add at least one ingredient.');
    } else if (input.ingredients.length > 30) {
      issue(['ingredients'], 'tooBig', 'Up to 30 ingredients.');
    }
    for (final (n, ingredient) in input.ingredients.indexed) {
      if (ingredient.name.trim().isEmpty) {
        issue(['ingredients', n, 'name'], 'tooShort', 'What is it?');
      }
    }
    if (input.steps.isEmpty) {
      issue(['steps'], 'tooSmall', 'Add at least one step.');
    } else if (input.steps.length > 20) {
      issue(['steps'], 'tooBig', 'Up to 20 steps.');
    }
    for (final (n, step) in input.steps.indexed) {
      final length = step.trim().length;
      if (length < 3 || length > 400) {
        issue(
          ['steps', n],
          length < 3 ? 'tooShort' : 'tooBig',
          'A step is 3 to 400 characters.',
        );
      }
    }
    if (issues.isNotEmpty) {
      throw RpcException.badRequest(
        'Some fields need a look.',
        details: rpcValidationIssueDetails(issues),
      );
    }
  }

  static String _tag(String tag) => tag.trim().toLowerCase();

  static ActivityDto _event(ActivityKind kind, RecipeDto recipe) => ActivityDto(
    kind: kind,
    recipeId: recipe.id,
    title: recipe.title,
    emoji: recipe.emoji,
    chef: recipe.chef,
    likes: recipe.likes,
    at: DateTime.now().toUtc(),
  );

  static RecipeCardDto _card(RecipeDto r) => RecipeCardDto(
    id: r.id,
    title: r.title,
    summary: r.summary,
    chef: r.chef,
    emoji: r.emoji,
    minutes: r.minutes,
    tags: r.tags,
    likes: r.likes,
    createdAt: r.createdAt,
    house: r.house,
  );
}
