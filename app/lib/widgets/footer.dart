import 'package:material_ui/material_ui.dart';

import '../theme.dart';

/// How this app is made.
class KitchenFooter extends StatelessWidget {
  const KitchenFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.bodySmall
        ?.copyWith(color: ink.withValues(alpha: 0.6), height: 1.5);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 32),
      child: Text(
        'Flutter web calling a dart_orpc server through its generated, '
        'browser-safe typed client. Calls over HTTP, the live feed over a '
        'WebSocket, validation errors field by field. Served by Dart on '
        'Demand: the app sleeps when nobody cooks.  ·  API docs at /docs',
        textAlign: TextAlign.center,
        style: style,
      ),
    );
  }
}
