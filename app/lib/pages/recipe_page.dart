import 'package:dart_kitchen_contract/dart_kitchen_contract.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../kitchen.dart';
import '../theme.dart';
import 'not_found_page.dart';

/// Recipes liked in this tab, so a like button can only be pressed once.
final _liked = <String>{};

class RecipePage extends StatefulWidget {
  const RecipePage({super.key, required this.kitchen, required this.id});

  final Kitchen kitchen;
  final String id;

  @override
  State<RecipePage> createState() => _RecipePageState();
}

class _RecipePageState extends State<RecipePage> {
  RecipeDto? _recipe;
  Object? _error;
  int? _servings;
  final _have = <int>{};

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final recipe = await widget.kitchen.api.recipe.get(
        RecipeIdDto(id: widget.id),
      );
      if (mounted) setState(() => _recipe = recipe);
    } on Object catch (error) {
      if (mounted) setState(() => _error = error);
    }
  }

  Future<void> _like() async {
    final recipe = _recipe!;
    setState(() {
      _liked.add(recipe.id);
      _recipe = recipe.copyWith(likes: recipe.likes + 1);
    });
    try {
      final result = await widget.kitchen.api.recipe.like(
        RecipeIdDto(id: recipe.id),
      );
      if (!mounted) return;
      setState(() => _recipe = _recipe!.copyWith(likes: result.likes));
    } on Object catch (error) {
      if (!mounted) return;
      setState(() {
        _liked.remove(recipe.id);
        _recipe = recipe;
      });
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(describeError(error))));
    }
  }

  @override
  Widget build(BuildContext context) {
    final error = _error;
    // A typed error: NOT_FOUND gets its own page, anything else a retry.
    if (error case RpcException(code: RpcErrorCode.notFound)) {
      return NotFoundPage(message: describeError(error));
    }
    final recipe = _recipe;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          tooltip: 'All recipes',
          onPressed: () => context.go('/'),
        ),
      ),
      body: switch ((recipe, error)) {
        (final RecipeDto r, _) => _body(r),
        (_, final Object e) => Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(describeError(e)),
              TextButton(onPressed: _load, child: const Text('Try again')),
            ],
          ),
        ),
        _ => const Center(child: CircularProgressIndicator()),
      },
    );
  }

  Widget _body(RecipeDto r) {
    final text = Theme.of(context).textTheme;
    final servings = _servings ?? r.servings;
    final scale = servings / r.servings;
    final liked = _liked.contains(r.id);
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 48),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 200,
                decoration: BoxDecoration(
                  color: coverColor(r.id),
                  borderRadius: BorderRadius.circular(24),
                ),
                alignment: Alignment.center,
                child: Text(r.emoji, style: const TextStyle(fontSize: 96)),
              ),
              const SizedBox(height: 20),
              Text(
                r.title,
                style: text.headlineLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'by ${r.chef} · ${duration(r.minutes)}'
                '${r.house ? '' : ' · added ${ago(r.createdAt)}'}',
                style: text.titleSmall?.copyWith(
                  color: ink.withValues(alpha: 0.65),
                ),
              ),
              if (r.summary.isNotEmpty) ...[
                const SizedBox(height: 14),
                Text(r.summary, style: text.bodyLarge?.copyWith(height: 1.5)),
              ],
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  FilledButton.tonalIcon(
                    onPressed: liked ? null : _like,
                    icon: Icon(liked ? Icons.favorite : Icons.favorite_border),
                    label: Text('${r.likes}'),
                  ),
                  for (final tag in r.tags) Chip(label: Text(tag)),
                ],
              ),
              const SizedBox(height: 28),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Ingredients',
                      style: text.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  IconButton.outlined(
                    tooltip: 'Fewer servings',
                    onPressed: servings > 1
                        ? () => setState(() => _servings = servings - 1)
                        : null,
                    icon: const Icon(Icons.remove),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Text('$servings servings', style: text.titleSmall),
                  ),
                  IconButton.outlined(
                    tooltip: 'More servings',
                    onPressed: servings < 48
                        ? () => setState(() => _servings = servings + 1)
                        : null,
                    icon: const Icon(Icons.add),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              for (final (n, i) in r.ingredients.indexed)
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  value: _have.contains(n),
                  onChanged: (on) => setState(
                    () => on == true ? _have.add(n) : _have.remove(n),
                  ),
                  title: Text(
                    _ingredient(i, scale),
                    style: TextStyle(
                      decoration: _have.contains(n)
                          ? TextDecoration.lineThrough
                          : null,
                    ),
                  ),
                ),
              const SizedBox(height: 24),
              Text(
                'Steps',
                style: text.titleLarge?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 12),
              for (final (n, step) in r.steps.indexed)
                Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 14,
                        backgroundColor: tomato,
                        child: Text(
                          '${n + 1}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          step,
                          style: text.bodyLarge?.copyWith(height: 1.5),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// `300 g flour` for 1.5× `200 g flour`.
String _ingredient(IngredientDto i, double scale) {
  final amount = i.amount;
  if (amount == null) return i.name;
  return [
    _amount(amount * scale),
    if (i.unit.isNotEmpty) i.unit,
    i.name,
  ].join(' ');
}

/// Rounded the way a cook measures: whole numbers from 10, else quarters.
String _amount(num value) {
  if (value >= 10) return '${value.round()}';
  final quarters = (value * 4).round() / 4;
  if (quarters == 0) return value.toStringAsFixed(2);
  return quarters == quarters.truncate()
      ? '${quarters.truncate()}'
      : '$quarters';
}
