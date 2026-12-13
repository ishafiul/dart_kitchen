import 'package:dart_orpc/dart_orpc.dart';

import 'recipe_dtos.dart';
import 'recipe_service.dart';

@Controller('recipe')
final class RecipeController {
  RecipeController(this.recipes);

  final RecipeService recipes;

  @RpcMethod(
    name: 'list',
    path: RestMapping.get('/recipes'),
    description: 'Search and filter recipes, with every tag and its count.',
    tags: ['recipes'],
  )
  Future<RecipeListDto> list(RpcContext _, @RpcInput() ListRecipesDto input) =>
      recipes.list(input);

  @RpcMethod(
    name: 'get',
    path: RestMapping.get('/recipes/:id'),
    description: 'One recipe, or NOT_FOUND.',
    tags: ['recipes'],
  )
  Future<RecipeDto> get(RpcContext _, @RpcInput() RecipeIdDto input) =>
      recipes.get(input.id);

  @RpcMethod(
    name: 'create',
    path: RestMapping.post('/recipes', statusCode: 201),
    description: 'Add a recipe. It stays for a week.',
    tags: ['recipes'],
  )
  Future<RecipeDto> create(RpcContext _, @RpcInput() CreateRecipeDto input) =>
      recipes.create(input);

  @RpcMethod(
    name: 'like',
    path: RestMapping.post('/recipes/:id/like'),
    description: 'Like a recipe and get its new number of likes.',
    tags: ['recipes'],
  )
  Future<LikeResultDto> like(RpcContext _, @RpcInput() RecipeIdDto input) =>
      recipes.like(input.id);
}
