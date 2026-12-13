import 'package:dart_orpc/dart_orpc.dart';

import 'modules/activity/activity_module.dart';
import 'modules/recipe/recipe_module.dart';
import 'store/store_module.dart';

@Module(imports: [StoreModule, RecipeModule, ActivityModule])
final class AppModule {
  const AppModule();
}
