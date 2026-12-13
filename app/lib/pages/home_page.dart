import 'dart:async';

import 'package:dart_kitchen_contract/dart_kitchen_contract.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../kitchen.dart';
import '../theme.dart';
import '../widgets/footer.dart';
import '../widgets/live_feed.dart';
import '../widgets/recipe_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.kitchen});

  final Kitchen kitchen;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _search = TextEditingController();
  Timer? _typing;
  String? _tag;
  RecipeSort _sort = RecipeSort.newest;

  RecipeListDto? _list;
  KitchenStatsDto? _stats;
  Object? _error;
  int _request = 0;

  final _events = <ActivityDto>[];
  final _glowing = <String>{};
  bool _live = false;
  StreamSubscription<ActivityDto>? _feed;
  Timer? _refresh;
  bool _refreshList = false;

  AppClient get _api => widget.kitchen.api;

  @override
  void initState() {
    super.initState();
    _load();
    _loadStats();
    _feed = widget.kitchen.live().listen(_onEvent);
  }

  @override
  void dispose() {
    // Cancelling the stream closes the WebSocket; the server sees the call
    // end and stops counting this page as watching.
    _feed?.cancel();
    _typing?.cancel();
    _refresh?.cancel();
    _search.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final request = ++_request;
    try {
      final list = await _api.recipe.list(
        ListRecipesDto(
          q: _search.text.trim().isEmpty ? null : _search.text.trim(),
          tag: _tag,
          sort: _sort.name,
        ),
      );
      if (!mounted || request != _request) return;
      setState(() {
        _list = list;
        _error = null;
      });
    } on Object catch (error) {
      if (!mounted || request != _request) return;
      setState(() => _error = error);
    }
  }

  Future<void> _loadStats() async {
    try {
      final stats = await _api.activity.stats();
      if (mounted) setState(() => _stats = stats);
    } on Object {
      // The header just leaves the numbers out.
    }
  }

  void _onEvent(ActivityDto event) {
    if (!mounted) return;
    final seen = _events.any(
      (e) =>
          e.kind == event.kind &&
          e.recipeId == event.recipeId &&
          e.at == event.at,
    );
    setState(() {
      _live = true;
      if (!seen) {
        _events.insert(0, event);
        _events.sort((a, b) => b.at.compareTo(a.at));
        if (_events.length > 30) _events.removeLast();
      }
      // A like changes one card in place; nothing to fetch.
      final list = _list;
      if (event.kind == ActivityKind.liked && list != null) {
        _list = list.copyWith(
          items: [
            for (final r in list.items)
              r.id == event.recipeId ? r.copyWith(likes: event.likes) : r,
          ],
        );
      }
    });
    if (seen) return;
    _glow(event.recipeId);
    _refreshSoon(list: event.kind == ActivityKind.added);
  }

  /// Reloads the numbers (and the list, for a new recipe) once per burst of
  /// events: a feed starts with the latest few at once.
  void _refreshSoon({required bool list}) {
    _refreshList |= list;
    _refresh ??= Timer(const Duration(milliseconds: 400), () {
      _refresh = null;
      if (_refreshList) _load();
      _refreshList = false;
      _loadStats();
    });
  }

  void _glow(String id) {
    setState(() => _glowing.add(id));
    Future<void>.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => _glowing.remove(id));
    });
  }

  void _onSearch(String _) {
    _typing?.cancel();
    _typing = Timer(const Duration(milliseconds: 250), _load);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.go('/new'),
        icon: const Icon(Icons.add),
        label: const Text('Add a recipe'),
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final wide = constraints.maxWidth >= 980;
            final feed = LiveFeed(events: _events, connected: _live);
            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: wide ? 40 : 16,
                vertical: 24,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1240),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _Header(stats: _stats),
                      const SizedBox(height: 24),
                      _filters(),
                      const SizedBox(height: 20),
                      if (wide)
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(child: _recipes()),
                            const SizedBox(width: 24),
                            SizedBox(width: 320, child: feed),
                          ],
                        )
                      else ...[
                        feed,
                        const SizedBox(height: 20),
                        _recipes(),
                      ],
                      const KitchenFooter(),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _filters() {
    final tags = _list?.tags ?? const <TagCountDto>[];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 12,
          runSpacing: 12,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            SizedBox(
              width: 420,
              child: TextField(
                controller: _search,
                onChanged: _onSearch,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.search),
                  hintText: 'Search: garlic, quick, Noor…',
                ),
              ),
            ),
            SegmentedButton<RecipeSort>(
              segments: const [
                ButtonSegment(value: RecipeSort.newest, label: Text('Newest')),
                ButtonSegment(
                  value: RecipeSort.popular,
                  label: Text('Popular'),
                ),
                ButtonSegment(
                  value: RecipeSort.quickest,
                  label: Text('Quickest'),
                ),
              ],
              selected: {_sort},
              onSelectionChanged: (s) {
                setState(() => _sort = s.first);
                _load();
              },
            ),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final t in tags.take(14))
              FilterChip(
                label: Text('${t.tag} · ${t.count}'),
                selected: _tag == t.tag,
                onSelected: (on) {
                  setState(() => _tag = on ? t.tag : null);
                  _load();
                },
              ),
          ],
        ),
      ],
    );
  }

  Widget _recipes() {
    final list = _list;
    final error = _error;
    if (error != null && list == null) {
      return _Message(
        emoji: '🔥',
        text: describeError(error),
        action: TextButton(onPressed: _load, child: const Text('Try again')),
      );
    }
    if (list == null) {
      return const Padding(
        padding: EdgeInsets.all(48),
        child: Center(child: CircularProgressIndicator()),
      );
    }
    if (list.items.isEmpty) {
      return const _Message(
        emoji: '🧺',
        text: 'No recipe matches. Try another word, or add yours.',
      );
    }
    return LayoutBuilder(
      builder: (context, constraints) {
        const gap = 16.0;
        final columns = (constraints.maxWidth / 260).floor().clamp(1, 4);
        final width = (constraints.maxWidth - gap * (columns - 1)) / columns;
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (final recipe in list.items)
              SizedBox(
                key: ValueKey(recipe.id),
                width: width,
                height: 270,
                child: RecipeCard(
                  recipe: recipe,
                  highlight: _glowing.contains(recipe.id),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.stats});

  final KitchenStatsDto? stats;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final stats = this.stats;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '🍲 Dart Kitchen',
          style: text.displaySmall?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 6),
        Text(
          'Recipes from everyone, live. No account needed.',
          style: text.titleMedium?.copyWith(color: ink.withValues(alpha: 0.7)),
        ),
        if (stats != null) ...[
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _Stat('${stats.recipes} recipes'),
              _Stat('${stats.chefs} chefs'),
              _Stat('${stats.likes} likes'),
              _Stat('${stats.watching} watching now'),
            ],
          ),
        ],
      ],
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: tomato.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(99),
      ),
      child: Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
    );
  }
}

class _Message extends StatelessWidget {
  const _Message({required this.emoji, required this.text, this.action});

  final String emoji;
  final String text;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(40),
      child: Center(
        child: Column(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 48)),
            const SizedBox(height: 12),
            Text(text, textAlign: TextAlign.center),
            ?action,
          ],
        ),
      ),
    );
  }
}
