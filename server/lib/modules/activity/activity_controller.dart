import 'package:dart_orpc/dart_orpc.dart';

import '../../store/activity_hub.dart';
import '../../store/kitchen_store.dart';
import 'activity_dtos.dart';

@Controller('activity')
final class ActivityController {
  ActivityController(this.hub, this.store);

  final ActivityHub hub;
  final KitchenStore store;

  @RpcMethod(
    name: 'live',
    path: RestMapping.sse('/activity'),
    description: 'The latest recipes and likes, then each one as it happens.',
    tags: ['activity'],
  )
  Stream<ActivityDto> live(RpcContext _) async* {
    var backlog = hub.recent;
    if (backlog.isEmpty) {
      // A fresh copy of the server has seen nothing yet: start with the
      // newest recipes, so the feed is never empty.
      final recipes = await store.all()
        ..sort((a, b) => a.createdAt.compareTo(b.createdAt));
      backlog = [
        for (final r in recipes.skip(recipes.length - 6))
          ActivityDto(
            kind: ActivityKind.added,
            recipeId: r.id,
            title: r.title,
            emoji: r.emoji,
            chef: r.chef,
            likes: r.likes,
            at: r.createdAt,
          ),
      ];
    }
    yield* hub.watch(backlog);
  }

  @RpcMethod(
    name: 'stats',
    path: RestMapping.get('/stats'),
    description:
        'Recipes, chefs and likes in the kitchen, and who is watching.',
    tags: ['activity'],
  )
  Future<KitchenStatsDto> stats(RpcContext _) async {
    final recipes = await store.all();
    return KitchenStatsDto(
      recipes: recipes.length,
      chefs: {for (final r in recipes) r.chef.toLowerCase()}.length,
      likes: recipes.fold(0, (sum, r) => sum + r.likes),
      watching: hub.watching,
    );
  }
}
