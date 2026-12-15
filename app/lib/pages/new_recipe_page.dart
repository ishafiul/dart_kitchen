import 'package:dart_kitchen_contract/dart_kitchen_contract.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../kitchen.dart';
import '../theme.dart';

const _emojis = [
  '🍲', '🍛', '🍜', '🍝', '🍕', '🌮', '🥗', '🍣', '🥘', '🍳', //
  '🥞', '🧇', '🍰', '🍪', '🥧', '🍩', '🥐', '🥪', '🍔', '🥟', //
  '🍤', '🍗', '🥩', '🥦', '🍅', '🥑', '🍋', '🍓', '🥭', '🍵', //
];

class _Ingredient {
  final amount = TextEditingController();
  final unit = TextEditingController();
  final name = TextEditingController();

  void dispose() {
    amount.dispose();
    unit.dispose();
    name.dispose();
  }
}

/// The form checks nothing itself: the server does, with the Luthor rules on
/// CreateRecipeDto and its own checks, and each issue comes back with its
/// path (`ingredients.2.name`), shown under that field.
class NewRecipePage extends StatefulWidget {
  const NewRecipePage({super.key, required this.kitchen});

  final Kitchen kitchen;

  @override
  State<NewRecipePage> createState() => _NewRecipePageState();
}

class _NewRecipePageState extends State<NewRecipePage> {
  final _title = TextEditingController();
  final _summary = TextEditingController();
  final _chef = TextEditingController();
  final _minutes = TextEditingController(text: '30');
  final _servings = TextEditingController(text: '2');
  final _tags = TextEditingController();
  final _ingredients = [_Ingredient(), _Ingredient()];
  final _steps = [TextEditingController()];
  String _emoji = _emojis.first;

  Map<String, String> _errors = const {};
  String? _failure;
  bool _saving = false;

  @override
  void dispose() {
    for (final c in [
      _title,
      _summary,
      _chef,
      _minutes,
      _servings,
      _tags,
      ..._steps,
    ]) {
      c.dispose();
    }
    for (final i in _ingredients) {
      i.dispose();
    }
    super.dispose();
  }

  /// The issue at [key], or the first one under it (`tags` finds `tags.1`).
  String? _error(String key) =>
      _errors[key] ??
      _errors.entries
          .where((e) => e.key.startsWith('$key.'))
          .firstOrNull
          ?.value;

  Future<void> _save() async {
    final local = <String, String>{};
    final ingredients = <IngredientDto>[];
    for (final (n, i) in _ingredients.indexed) {
      final amountText = i.amount.text.trim().replaceAll(',', '.');
      final amount = num.tryParse(amountText);
      if (amountText.isNotEmpty && amount == null) {
        local['ingredients.$n.amount'] = 'A number, like 2 or 0.5.';
      }
      if (amountText.isEmpty &&
          i.unit.text.trim().isEmpty &&
          i.name.text.trim().isEmpty) {
        continue; // an empty row
      }
      ingredients.add(
        IngredientDto(amount: amount, unit: i.unit.text, name: i.name.text),
      );
    }
    if (local.isNotEmpty) {
      setState(() => _errors = local);
      return;
    }

    setState(() {
      _saving = true;
      _failure = null;
    });
    try {
      final recipe = await widget.kitchen.api.recipe.create(
        CreateRecipeDto(
          title: _title.text,
          summary: _summary.text,
          chef: _chef.text,
          emoji: _emoji,
          minutes: int.tryParse(_minutes.text.trim()) ?? 0,
          servings: int.tryParse(_servings.text.trim()) ?? 0,
          tags: [
            for (final t in _tags.text.split(','))
              if (t.trim().isNotEmpty) t.trim(),
          ],
          ingredients: ingredients,
          steps: [
            for (final s in _steps)
              if (s.text.trim().isNotEmpty) s.text,
          ],
        ),
      );
      if (mounted) context.go('/r/${recipe.id}');
    } on Object catch (error) {
      if (!mounted) return;
      setState(() {
        _saving = false;
        _errors = fieldErrors(error);
        // Each issue shows under its field; the summary just points there.
        _failure = _errors.isEmpty
            ? describeError(error)
            : 'Some fields need a look: they\'re marked in red.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text('Add a recipe'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          tooltip: 'Cancel',
          onPressed: () => context.go('/'),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 64),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Recipes people add stay for a week. Everyone sees them, '
                  'live.',
                  style: text.bodyMedium?.copyWith(
                    color: ink.withValues(alpha: 0.65),
                  ),
                ),
                const SizedBox(height: 20),
                _label('Pick a plate'),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final e in _emojis)
                      ChoiceChip(
                        label: Text(e, style: const TextStyle(fontSize: 22)),
                        selected: _emoji == e,
                        showCheckmark: false,
                        onSelected: (_) => setState(() => _emoji = e),
                      ),
                  ],
                ),
                const SizedBox(height: 20),
                _field(_title, 'Name', 'title', hint: 'Grandma\'s lentil soup'),
                _field(_summary, 'In a sentence', 'summary', lines: 2),
                _field(_chef, 'Your name', 'chef', hint: 'Shown as the chef'),
                Row(
                  children: [
                    Expanded(
                      child: _field(
                        _minutes,
                        'Minutes',
                        'minutes',
                        number: true,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _field(
                        _servings,
                        'Servings',
                        'servings',
                        number: true,
                      ),
                    ),
                  ],
                ),
                _field(
                  _tags,
                  'Tags',
                  'tags',
                  hint: 'dinner, vegan, quick (up to 5)',
                ),
                const SizedBox(height: 8),
                _label('Ingredients'),
                if (_error('ingredients') case final e?
                    when _errors.containsKey('ingredients'))
                  _errorText(e),
                for (final (n, i) in _ingredients.indexed) _ingredientRow(n, i),
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton.icon(
                    onPressed: () =>
                        setState(() => _ingredients.add(_Ingredient())),
                    icon: const Icon(Icons.add),
                    label: const Text('Ingredient'),
                  ),
                ),
                const SizedBox(height: 8),
                _label('Steps'),
                if (_errors['steps'] case final e?) _errorText(e),
                for (final (n, step) in _steps.indexed)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: TextField(
                      controller: step,
                      maxLines: null,
                      decoration: InputDecoration(
                        labelText: 'Step ${n + 1}',
                        errorText: _errors['steps.$n'],
                      ),
                    ),
                  ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton.icon(
                    onPressed: () =>
                        setState(() => _steps.add(TextEditingController())),
                    icon: const Icon(Icons.add),
                    label: const Text('Step'),
                  ),
                ),
                const SizedBox(height: 20),
                if (_failure case final failure?) ...[
                  _errorText(failure),
                  const SizedBox(height: 8),
                ],
                FilledButton(
                  onPressed: _saving ? null : _save,
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 18),
                  ),
                  child: Text(
                    _saving ? 'Sending to the kitchen…' : 'Share recipe',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _ingredientRow(int n, _Ingredient i) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 90,
            child: TextField(
              controller: i.amount,
              decoration: InputDecoration(
                labelText: 'Amount',
                errorText: _errors['ingredients.$n.amount'],
              ),
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 90,
            child: TextField(
              controller: i.unit,
              decoration: InputDecoration(
                labelText: 'Unit',
                errorText: _errors['ingredients.$n.unit'],
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: i.name,
              decoration: InputDecoration(
                labelText: 'Ingredient ${n + 1}',
                errorText: _errors['ingredients.$n.name'],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _field(
    TextEditingController controller,
    String label,
    String key, {
    String? hint,
    int lines = 1,
    bool number = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: controller,
        maxLines: lines,
        keyboardType: number ? TextInputType.number : null,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          errorText: _error(key),
        ),
      ),
    );
  }

  Widget _label(String label) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Text(
      label,
      style: Theme.of(context).textTheme.titleMedium
          ?.copyWith(fontWeight: FontWeight.w700),
    ),
  );

  Widget _errorText(String message) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text(
      message,
      style: TextStyle(color: Theme.of(context).colorScheme.error),
    ),
  );
}
