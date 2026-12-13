import 'package:dart_orpc/dart_orpc.dart';

import '../../store/store_module.dart';
import 'recipe_controller.dart';
import 'recipe_service.dart';

@Module(
  imports: [StoreModule],
  controllers: [RecipeController],
  providers: [RecipeService],
)
final class RecipeModule {
  const RecipeModule();
}
