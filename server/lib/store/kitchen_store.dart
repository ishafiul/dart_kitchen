import 'dart:async';
import 'dart:math';

import 'package:dart_orpc/dart_orpc.dart';
import 'package:dod_platform/dod_platform.dart';

import '../modules/recipe/recipe_dtos.dart';
import 'house_recipes.dart';

/// The kitchen's recipes and likes.
///
/// House recipes are in the code. Recipes people add live in the node's
/// key-value store for a week (`recipe:<id>`), and every recipe's likes too
/// (`likes:<id>`). The app stops when it's idle and a busy one runs as
/// several copies, so this process only keeps a copy of them, read again
/// when it's older than [_fresh].
///
/// Likes are written at most every [_flushEvery] per recipe, and when the
/// app stops ([flush]): a store has a monthly write budget, and a popular
/// recipe shouldn't spend it one click at a time.
@Service()
final class KitchenStore implements RpcDisposable {
  static const _fresh = Duration(seconds: 15);
  static const _flushEvery = Duration(seconds: 10);
  static const keepFor = Duration(days: 7);

  /// Recipes people can add before the oldest have to expire.
  static const maxAdded = 300;

  final Kv _kv = Kv('KITCHEN');
  final Random _random = Random.secure();

  final Map<String, RecipeDto> _added = {};
  final Map<String, int> _likes = {};
  final Set<String> _unsaved = {};
  DateTime? _loadedAt;
  Future<void>? _loading;
  Timer? _flushTimer;

  /// Every recipe, house ones included, with its likes.
  Future<List<RecipeDto>> all() async {
    await _refresh();
    return [
      for (final recipe in [...houseRecipes, ..._added.values])
        recipe.copyWith(likes: _likes[recipe.id] ?? 0),
    ];
  }

  Future<RecipeDto?> find(String id) async {
    await _refresh();
    final recipe =
        _added[id] ?? houseRecipes.where((r) => r.id == id).firstOrNull;
    return recipe?.copyWith(likes: _likes[id] ?? 0);
  }

  int get addedCount => _added.length;

  Future<RecipeDto> add(RecipeDto recipe) async {
    final stored = recipe.copyWith(id: _newId(), likes: 0);
    await _write(
      () => _kv.putJson('recipe:${stored.id}', stored.toJson(), ttl: keepFor),
    );
    _added[stored.id] = stored;
    return stored;
  }

  /// Adds a like and returns the recipe's likes.
  Future<int> like(String id) async {
    await _refresh();
    final likes = (_likes[id] ?? 0) + 1;
    _likes[id] = likes;
    _unsaved.add(id);
    _flushTimer ??= Timer(_flushEvery, () => unawaited(flush()));
    return likes;
  }

  /// Saves the last likes when the app stops.
  @override
  Future<void> dispose() => flush();

  /// Writes the likes not saved yet.
  Future<void> flush() async {
    _flushTimer?.cancel();
    _flushTimer = null;
    final ids = _unsaved.toList();
    _unsaved.clear();
    for (final id in ids) {
      try {
        await _kv.put(
          'likes:$id',
          '${_likes[id] ?? 0}',
          ttl: _added.containsKey(id) ? keepFor : null,
        );
      } on KvException {
        // Not saved: a like or two lost is fine for a demo.
      }
    }
  }

  Future<void> _refresh() {
    final loadedAt = _loadedAt;
    if (loadedAt != null && DateTime.now().difference(loadedAt) < _fresh) {
      return Future.value();
    }
    return _loading ??= _load().whenComplete(() => _loading = null);
  }

  Future<void> _load() async {
    final added = <String, RecipeDto>{};
    final likes = <String, int>{};
    try {
      await for (final key in _kv.keys(prefix: 'recipe:')) {
        final json = await _kv.getJson(key.name);
        if (json is Map<String, dynamic>) {
          final recipe = RecipeDto.fromJson(json);
          added[recipe.id] = recipe;
        }
      }
      await for (final key in _kv.keys(prefix: 'likes:')) {
        final value = int.tryParse(await _kv.get(key.name) ?? '');
        if (value != null) likes[key.name.substring(6)] = value;
      }
    } on KvException catch (error) {
      if (_loadedAt != null) return; // keep what we have
      throw RpcException(
        code: RpcErrorCode.unavailable,
        message: 'The kitchen\'s storage is not answering. Try again.',
        diagnostic: '$error',
      );
    }
    _added
      ..clear()
      ..addAll(added);
    // Likes not written yet are newer than the stored ones.
    for (final MapEntry(:key, :value) in likes.entries) {
      if (!_unsaved.contains(key)) _likes[key] = value;
    }
    _loadedAt = DateTime.now();
  }

  Future<void> _write(Future<void> Function() write) async {
    try {
      await write();
    } on KvException catch (error) {
      throw RpcException(
        code: error.status == 429
            ? RpcErrorCode.resourceExhausted
            : RpcErrorCode.unavailable,
        message: error.status == 429
            ? 'The kitchen is full for this month. Try again next month.'
            : 'The kitchen\'s storage is not answering. Try again.',
        diagnostic: '$error',
      );
    }
  }

  String _newId() {
    const alphabet = 'abcdefghijkmnpqrstuvwxyz23456789';
    return List.generate(
      8,
      (_) => alphabet[_random.nextInt(alphabet.length)],
    ).join();
  }
}
