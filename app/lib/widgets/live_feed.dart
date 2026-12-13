import 'package:dart_kitchen_contract/dart_kitchen_contract.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../theme.dart';

/// What's happening in the kitchen, newest first.
class LiveFeed extends StatelessWidget {
  const LiveFeed({super.key, required this.events, required this.connected});

  final List<ActivityDto> events;
  final bool connected;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                _Dot(on: connected),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    'Live from the kitchen',
                    style: text.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              connected
                  ? 'A stream over WebSocket, typed end to end.'
                  : 'Connecting…',
              style: text.bodySmall?.copyWith(
                color: ink.withValues(alpha: 0.6),
              ),
            ),
            const SizedBox(height: 12),
            if (events.isEmpty)
              Text('Quiet for now. Like a recipe!', style: text.bodyMedium),
            for (final event in events.take(10))
              _EventTile(key: ValueKey(event), event: event),
          ],
        ),
      ),
    );
  }
}

class _EventTile extends StatelessWidget {
  const _EventTile({super.key, required this.event});

  final ActivityDto event;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final what = switch (event.kind) {
      ActivityKind.added => '${event.chef} added',
      ActivityKind.liked => 'Someone liked',
    };
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 350),
      builder: (context, t, child) => Opacity(
        opacity: t,
        child: Transform.translate(
          offset: Offset(0, (1 - t) * -8),
          child: child,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: () => context.go('/r/${event.recipeId}'),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
          child: Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: coverColor(event.recipeId),
                child: Text(event.emoji, style: const TextStyle(fontSize: 18)),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text.rich(
                      TextSpan(
                        text: '$what ',
                        children: [
                          TextSpan(
                            text: event.title,
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ],
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: text.bodyMedium,
                    ),
                    Text(
                      event.kind == ActivityKind.liked
                          ? '${ago(event.at)} · ${event.likes} ♥'
                          : ago(event.at),
                      style: text.bodySmall?.copyWith(
                        color: ink.withValues(alpha: 0.55),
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

class _Dot extends StatelessWidget {
  const _Dot({required this.on});

  final bool on;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: on ? const Color(0xFF2EAD5B) : const Color(0xFFB0A49B),
      ),
    );
  }
}
