import 'package:dart_orpc/dart_orpc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'recipe_dtos.freezed.dart';
part 'recipe_dtos.g.dart';

/// How the recipe list is ordered.
enum RecipeSort { newest, popular, quickest }

/// One line of a recipe's ingredient list: `200 g flour`, `1 pinch salt`,
/// or just `fresh basil` (no amount).
@luthor
@freezed
abstract class IngredientDto with _$IngredientDto {
  const factory IngredientDto({
    @HasMin(0) @HasMax(10000) num? amount,
    @HasMax(16) @Default('') String unit,
    @HasMin(1) @HasMax(60) required String name,
  }) = _IngredientDto;

  factory IngredientDto.fromJson(Map<String, dynamic> json) =>
      _$IngredientDtoFromJson(json);
}

/// A whole recipe, as the recipe page shows it.
@luthor
@freezed
abstract class RecipeDto with _$RecipeDto {
  const factory RecipeDto({
    required String id,
    required String title,
    required String summary,
    required String chef,
    required String emoji,
    required int minutes,
    required int servings,
    required List<String> tags,
    required List<IngredientDto> ingredients,
    required List<String> steps,
    required int likes,
    required DateTime createdAt,

    /// One of the kitchen's own recipes, always there. Recipes people add
    /// are kept for a week.
    required bool house,
  }) = _RecipeDto;

  factory RecipeDto.fromJson(Map<String, dynamic> json) =>
      _$RecipeDtoFromJson(json);
}

/// A recipe in a list: what a card shows.
@luthor
@freezed
abstract class RecipeCardDto with _$RecipeCardDto {
  const factory RecipeCardDto({
    required String id,
    required String title,
    required String summary,
    required String chef,
    required String emoji,
    required int minutes,
    required List<String> tags,
    required int likes,
    required DateTime createdAt,
    required bool house,
  }) = _RecipeCardDto;

  factory RecipeCardDto.fromJson(Map<String, dynamic> json) =>
      _$RecipeCardDtoFromJson(json);
}

@luthor
@freezed
abstract class TagCountDto with _$TagCountDto {
  const factory TagCountDto({required String tag, required int count}) =
      _TagCountDto;

  factory TagCountDto.fromJson(Map<String, dynamic> json) =>
      _$TagCountDtoFromJson(json);
}

/// Search and filter the recipes. Every field is optional.
@Luthor(unknownKeys: .strict)
@freezed
abstract class ListRecipesDto with _$ListRecipesDto {
  const factory ListRecipesDto({
    /// Words to find in a recipe's title, summary, chef or ingredients.
    @FromQuery() @HasMax(80) String? q,

    /// Only recipes with this tag.
    @FromQuery() @HasMax(24) String? tag,

    /// A [RecipeSort] name: newest, popular or quickest. (Query parameters
    /// are strings, numbers or booleans.)
    @FromQuery() @Default('newest') String sort,
  }) = _ListRecipesDto;

  factory ListRecipesDto.fromJson(Map<String, dynamic> json) =>
      _$ListRecipesDtoFromJson(json);
}

@luthor
@freezed
abstract class RecipeListDto with _$RecipeListDto {
  const factory RecipeListDto({
    required List<RecipeCardDto> items,

    /// Every tag in the kitchen with its number of recipes, most used first,
    /// whatever the filter.
    required List<TagCountDto> tags,

    /// Recipes in the kitchen, whatever the filter.
    required int total,
  }) = _RecipeListDto;

  factory RecipeListDto.fromJson(Map<String, dynamic> json) =>
      _$RecipeListDtoFromJson(json);
}

@Luthor(unknownKeys: .strict)
@freezed
abstract class RecipeIdDto with _$RecipeIdDto {
  const factory RecipeIdDto({
    @FromPath() @HasMin(1) @HasMax(40) required String id,
  }) = _RecipeIdDto;

  factory RecipeIdDto.fromJson(Map<String, dynamic> json) =>
      _$RecipeIdDtoFromJson(json);
}

/// A new recipe. The server also checks the list sizes: 1 to 30 ingredients,
/// 1 to 20 steps of up to 400 characters, up to 5 tags.
@Luthor(unknownKeys: .strict)
@freezed
abstract class CreateRecipeDto with _$CreateRecipeDto {
  const factory CreateRecipeDto({
    @HasMin(3) @HasMax(80) required String title,
    @HasMax(200) @Default('') String summary,
    @HasMin(2) @HasMax(40) required String chef,
    @HasMin(1) @HasMax(16) required String emoji,
    @HasMin(1) @HasMax(600) required int minutes,
    @HasMin(1) @HasMax(24) required int servings,
    @Default(<String>[]) List<String> tags,
    required List<IngredientDto> ingredients,
    required List<String> steps,
  }) = _CreateRecipeDto;

  factory CreateRecipeDto.fromJson(Map<String, dynamic> json) =>
      _$CreateRecipeDtoFromJson(json);
}

@luthor
@freezed
abstract class LikeResultDto with _$LikeResultDto {
  const factory LikeResultDto({required String id, required int likes}) =
      _LikeResultDto;

  factory LikeResultDto.fromJson(Map<String, dynamic> json) =>
      _$LikeResultDtoFromJson(json);
}
