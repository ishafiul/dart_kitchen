import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

class NotFoundPage extends StatelessWidget {
  const NotFoundPage({super.key, this.message});

  final String? message;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('🍽️', style: TextStyle(fontSize: 72)),
              const SizedBox(height: 16),
              Text('Nothing on this plate', style: text.headlineMedium),
              const SizedBox(height: 8),
              Text(
                message ?? 'This page isn\'t on the menu.',
                textAlign: TextAlign.center,
                style: text.bodyLarge,
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: () => context.go('/'),
                child: const Text('Browse recipes'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
