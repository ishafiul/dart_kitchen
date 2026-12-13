// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recipe_dtos.dart';

// **************************************************************************
// RpcDtoFieldRefGenerator
// **************************************************************************

abstract final class IngredientDtoFields {
  static const amount = RpcInputField<IngredientDto>('amount');
  static const name = RpcInputField<IngredientDto>('name');
  static const unit = RpcInputField<IngredientDto>('unit');
}

abstract final class RecipeDtoFields {
  static const chef = RpcInputField<RecipeDto>('chef');
  static const createdAt = RpcInputField<RecipeDto>('createdAt');
  static const emoji = RpcInputField<RecipeDto>('emoji');
  static const house = RpcInputField<RecipeDto>('house');
  static const id = RpcInputField<RecipeDto>('id');
  static const ingredients = RpcInputField<RecipeDto>('ingredients');
  static const likes = RpcInputField<RecipeDto>('likes');
  static const minutes = RpcInputField<RecipeDto>('minutes');
  static const servings = RpcInputField<RecipeDto>('servings');
  static const steps = RpcInputField<RecipeDto>('steps');
  static const summary = RpcInputField<RecipeDto>('summary');
  static const tags = RpcInputField<RecipeDto>('tags');
  static const title = RpcInputField<RecipeDto>('title');
}

abstract final class RecipeCardDtoFields {
  static const chef = RpcInputField<RecipeCardDto>('chef');
  static const createdAt = RpcInputField<RecipeCardDto>('createdAt');
  static const emoji = RpcInputField<RecipeCardDto>('emoji');
  static const house = RpcInputField<RecipeCardDto>('house');
  static const id = RpcInputField<RecipeCardDto>('id');
  static const likes = RpcInputField<RecipeCardDto>('likes');
  static const minutes = RpcInputField<RecipeCardDto>('minutes');
  static const summary = RpcInputField<RecipeCardDto>('summary');
  static const tags = RpcInputField<RecipeCardDto>('tags');
  static const title = RpcInputField<RecipeCardDto>('title');
}

abstract final class TagCountDtoFields {
  static const count = RpcInputField<TagCountDto>('count');
  static const tag = RpcInputField<TagCountDto>('tag');
}

abstract final class ListRecipesDtoFields {
  static const q = RpcInputField<ListRecipesDto>('q');
  static const sort = RpcInputField<ListRecipesDto>('sort');
  static const tag = RpcInputField<ListRecipesDto>('tag');
}

abstract final class RecipeListDtoFields {
  static const items = RpcInputField<RecipeListDto>('items');
  static const tags = RpcInputField<RecipeListDto>('tags');
  static const total = RpcInputField<RecipeListDto>('total');
}

abstract final class RecipeIdDtoFields {
  static const id = RpcInputField<RecipeIdDto>('id');
}

abstract final class CreateRecipeDtoFields {
  static const chef = RpcInputField<CreateRecipeDto>('chef');
  static const emoji = RpcInputField<CreateRecipeDto>('emoji');
  static const ingredients = RpcInputField<CreateRecipeDto>('ingredients');
  static const minutes = RpcInputField<CreateRecipeDto>('minutes');
  static const servings = RpcInputField<CreateRecipeDto>('servings');
  static const steps = RpcInputField<CreateRecipeDto>('steps');
  static const summary = RpcInputField<CreateRecipeDto>('summary');
  static const tags = RpcInputField<CreateRecipeDto>('tags');
  static const title = RpcInputField<CreateRecipeDto>('title');
}

abstract final class LikeResultDtoFields {
  static const id = RpcInputField<LikeResultDto>('id');
  static const likes = RpcInputField<LikeResultDto>('likes');
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_IngredientDto _$IngredientDtoFromJson(Map<String, dynamic> json) =>
    _IngredientDto(
      amount: json['amount'] as num?,
      unit: json['unit'] as String? ?? '',
      name: json['name'] as String,
    );

Map<String, dynamic> _$IngredientDtoToJson(_IngredientDto instance) =>
    <String, dynamic>{
      'amount': instance.amount,
      'unit': instance.unit,
      'name': instance.name,
    };

_RecipeDto _$RecipeDtoFromJson(Map<String, dynamic> json) => _RecipeDto(
  id: json['id'] as String,
  title: json['title'] as String,
  summary: json['summary'] as String,
  chef: json['chef'] as String,
  emoji: json['emoji'] as String,
  minutes: (json['minutes'] as num).toInt(),
  servings: (json['servings'] as num).toInt(),
  tags: (json['tags'] as List<dynamic>).map((e) => e as String).toList(),
  ingredients: (json['ingredients'] as List<dynamic>)
      .map((e) => IngredientDto.fromJson(e as Map<String, dynamic>))
      .toList(),
  steps: (json['steps'] as List<dynamic>).map((e) => e as String).toList(),
  likes: (json['likes'] as num).toInt(),
  createdAt: DateTime.parse(json['createdAt'] as String),
  house: json['house'] as bool,
);

Map<String, dynamic> _$RecipeDtoToJson(_RecipeDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'summary': instance.summary,
      'chef': instance.chef,
      'emoji': instance.emoji,
      'minutes': instance.minutes,
      'servings': instance.servings,
      'tags': instance.tags,
      'ingredients': instance.ingredients,
      'steps': instance.steps,
      'likes': instance.likes,
      'createdAt': instance.createdAt.toIso8601String(),
      'house': instance.house,
    };

_RecipeCardDto _$RecipeCardDtoFromJson(Map<String, dynamic> json) =>
    _RecipeCardDto(
      id: json['id'] as String,
      title: json['title'] as String,
      summary: json['summary'] as String,
      chef: json['chef'] as String,
      emoji: json['emoji'] as String,
      minutes: (json['minutes'] as num).toInt(),
      tags: (json['tags'] as List<dynamic>).map((e) => e as String).toList(),
      likes: (json['likes'] as num).toInt(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      house: json['house'] as bool,
    );

Map<String, dynamic> _$RecipeCardDtoToJson(_RecipeCardDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'summary': instance.summary,
      'chef': instance.chef,
      'emoji': instance.emoji,
      'minutes': instance.minutes,
      'tags': instance.tags,
      'likes': instance.likes,
      'createdAt': instance.createdAt.toIso8601String(),
      'house': instance.house,
    };

_TagCountDto _$TagCountDtoFromJson(Map<String, dynamic> json) => _TagCountDto(
  tag: json['tag'] as String,
  count: (json['count'] as num).toInt(),
);

Map<String, dynamic> _$TagCountDtoToJson(_TagCountDto instance) =>
    <String, dynamic>{'tag': instance.tag, 'count': instance.count};

_ListRecipesDto _$ListRecipesDtoFromJson(Map<String, dynamic> json) =>
    _ListRecipesDto(
      q: json['q'] as String?,
      tag: json['tag'] as String?,
      sort: json['sort'] as String? ?? 'newest',
    );

Map<String, dynamic> _$ListRecipesDtoToJson(_ListRecipesDto instance) =>
    <String, dynamic>{
      'q': instance.q,
      'tag': instance.tag,
      'sort': instance.sort,
    };

_RecipeListDto _$RecipeListDtoFromJson(Map<String, dynamic> json) =>
    _RecipeListDto(
      items: (json['items'] as List<dynamic>)
          .map((e) => RecipeCardDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      tags: (json['tags'] as List<dynamic>)
          .map((e) => TagCountDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      total: (json['total'] as num).toInt(),
    );

Map<String, dynamic> _$RecipeListDtoToJson(_RecipeListDto instance) =>
    <String, dynamic>{
      'items': instance.items,
      'tags': instance.tags,
      'total': instance.total,
    };

_RecipeIdDto _$RecipeIdDtoFromJson(Map<String, dynamic> json) =>
    _RecipeIdDto(id: json['id'] as String);

Map<String, dynamic> _$RecipeIdDtoToJson(_RecipeIdDto instance) =>
    <String, dynamic>{'id': instance.id};

_CreateRecipeDto _$CreateRecipeDtoFromJson(Map<String, dynamic> json) =>
    _CreateRecipeDto(
      title: json['title'] as String,
      summary: json['summary'] as String? ?? '',
      chef: json['chef'] as String,
      emoji: json['emoji'] as String,
      minutes: (json['minutes'] as num).toInt(),
      servings: (json['servings'] as num).toInt(),
      tags:
          (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          const <String>[],
      ingredients: (json['ingredients'] as List<dynamic>)
          .map((e) => IngredientDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      steps: (json['steps'] as List<dynamic>).map((e) => e as String).toList(),
    );

Map<String, dynamic> _$CreateRecipeDtoToJson(_CreateRecipeDto instance) =>
    <String, dynamic>{
      'title': instance.title,
      'summary': instance.summary,
      'chef': instance.chef,
      'emoji': instance.emoji,
      'minutes': instance.minutes,
      'servings': instance.servings,
      'tags': instance.tags,
      'ingredients': instance.ingredients,
      'steps': instance.steps,
    };

_LikeResultDto _$LikeResultDtoFromJson(Map<String, dynamic> json) =>
    _LikeResultDto(
      id: json['id'] as String,
      likes: (json['likes'] as num).toInt(),
    );

Map<String, dynamic> _$LikeResultDtoToJson(_LikeResultDto instance) =>
    <String, dynamic>{'id': instance.id, 'likes': instance.likes};

// **************************************************************************
// LuthorGenerator
// **************************************************************************

// ignore: constant_identifier_names
const IngredientDtoSchemaKeys = (amount: "amount", unit: "unit", name: "name");

final SchemaValidator $IngredientDtoSchema = l
    .schema({
      IngredientDtoSchemaKeys.amount: l.num().min(0).max(10000),
      IngredientDtoSchemaKeys.unit: l.string().max(16),
      IngredientDtoSchemaKeys.name: l.string().min(1).max(60).required(),
    })
    .withName("IngredientDto");

ValidationResult<IngredientDto> $IngredientDtoValidate(Object? json) =>
    $IngredientDtoSchema.validateSchema(json, fromJson: IngredientDto.fromJson);

extension IngredientDtoValidationExtension on IngredientDto {
  ValidationResult<IngredientDto> validateSelf() =>
      $IngredientDtoValidate(_$luthorJsonMap(toJson()));
}

// ignore: constant_identifier_names
const IngredientDtoErrorKeys = (amount: "amount", unit: "unit", name: "name");

// ignore: constant_identifier_names
const RecipeDtoSchemaKeys = (
  id: "id",
  title: "title",
  summary: "summary",
  chef: "chef",
  emoji: "emoji",
  minutes: "minutes",
  servings: "servings",
  tags: "tags",
  ingredients: "ingredients",
  steps: "steps",
  likes: "likes",
  createdAt: "createdAt",
  house: "house",
);

final SchemaValidator $RecipeDtoSchema = l
    .schema({
      RecipeDtoSchemaKeys.id: l.string().required(),
      RecipeDtoSchemaKeys.title: l.string().required(),
      RecipeDtoSchemaKeys.summary: l.string().required(),
      RecipeDtoSchemaKeys.chef: l.string().required(),
      RecipeDtoSchemaKeys.emoji: l.string().required(),
      RecipeDtoSchemaKeys.minutes: l.int().required(),
      RecipeDtoSchemaKeys.servings: l.int().required(),
      RecipeDtoSchemaKeys.tags: l.list(l.string().required()).required(),
      RecipeDtoSchemaKeys.ingredients: l
          .list(forwardRef(() => $IngredientDtoSchema.required()))
          .required(),
      RecipeDtoSchemaKeys.steps: l.list(l.string().required()).required(),
      RecipeDtoSchemaKeys.likes: l.int().required(),
      RecipeDtoSchemaKeys.createdAt: l.string().dateTime().required(),
      RecipeDtoSchemaKeys.house: l.bool().required(),
    })
    .withName("RecipeDto");

ValidationResult<RecipeDto> $RecipeDtoValidate(Object? json) =>
    $RecipeDtoSchema.validateSchema(json, fromJson: RecipeDto.fromJson);

extension RecipeDtoValidationExtension on RecipeDto {
  ValidationResult<RecipeDto> validateSelf() =>
      $RecipeDtoValidate(_$luthorJsonMap(toJson()));
}

// ignore: constant_identifier_names
const RecipeDtoErrorKeys = (
  id: "id",
  title: "title",
  summary: "summary",
  chef: "chef",
  emoji: "emoji",
  minutes: "minutes",
  servings: "servings",
  tags: "tags",
  ingredients: "ingredients",
  steps: "steps",
  likes: "likes",
  createdAt: "createdAt",
  house: "house",
);

// ignore: constant_identifier_names
const RecipeCardDtoSchemaKeys = (
  id: "id",
  title: "title",
  summary: "summary",
  chef: "chef",
  emoji: "emoji",
  minutes: "minutes",
  tags: "tags",
  likes: "likes",
  createdAt: "createdAt",
  house: "house",
);

final SchemaValidator $RecipeCardDtoSchema = l
    .schema({
      RecipeCardDtoSchemaKeys.id: l.string().required(),
      RecipeCardDtoSchemaKeys.title: l.string().required(),
      RecipeCardDtoSchemaKeys.summary: l.string().required(),
      RecipeCardDtoSchemaKeys.chef: l.string().required(),
      RecipeCardDtoSchemaKeys.emoji: l.string().required(),
      RecipeCardDtoSchemaKeys.minutes: l.int().required(),
      RecipeCardDtoSchemaKeys.tags: l.list(l.string().required()).required(),
      RecipeCardDtoSchemaKeys.likes: l.int().required(),
      RecipeCardDtoSchemaKeys.createdAt: l.string().dateTime().required(),
      RecipeCardDtoSchemaKeys.house: l.bool().required(),
    })
    .withName("RecipeCardDto");

ValidationResult<RecipeCardDto> $RecipeCardDtoValidate(Object? json) =>
    $RecipeCardDtoSchema.validateSchema(json, fromJson: RecipeCardDto.fromJson);

extension RecipeCardDtoValidationExtension on RecipeCardDto {
  ValidationResult<RecipeCardDto> validateSelf() =>
      $RecipeCardDtoValidate(_$luthorJsonMap(toJson()));
}

// ignore: constant_identifier_names
const RecipeCardDtoErrorKeys = (
  id: "id",
  title: "title",
  summary: "summary",
  chef: "chef",
  emoji: "emoji",
  minutes: "minutes",
  tags: "tags",
  likes: "likes",
  createdAt: "createdAt",
  house: "house",
);

// ignore: constant_identifier_names
const TagCountDtoSchemaKeys = (tag: "tag", count: "count");

final SchemaValidator $TagCountDtoSchema = l
    .schema({
      TagCountDtoSchemaKeys.tag: l.string().required(),
      TagCountDtoSchemaKeys.count: l.int().required(),
    })
    .withName("TagCountDto");

ValidationResult<TagCountDto> $TagCountDtoValidate(Object? json) =>
    $TagCountDtoSchema.validateSchema(json, fromJson: TagCountDto.fromJson);

extension TagCountDtoValidationExtension on TagCountDto {
  ValidationResult<TagCountDto> validateSelf() =>
      $TagCountDtoValidate(_$luthorJsonMap(toJson()));
}

// ignore: constant_identifier_names
const TagCountDtoErrorKeys = (tag: "tag", count: "count");

// ignore: constant_identifier_names
const ListRecipesDtoSchemaKeys = (q: "q", tag: "tag", sort: "sort");

final SchemaValidator $ListRecipesDtoSchema = l
    .schema({
      ListRecipesDtoSchemaKeys.q: l.string().max(80),
      ListRecipesDtoSchemaKeys.tag: l.string().max(24),
      ListRecipesDtoSchemaKeys.sort: l.string(),
    })
    .strict()
    .withName("ListRecipesDto");

ValidationResult<ListRecipesDto> $ListRecipesDtoValidate(Object? json) =>
    $ListRecipesDtoSchema.validateSchema(
      json,
      fromJson: ListRecipesDto.fromJson,
    );

extension ListRecipesDtoValidationExtension on ListRecipesDto {
  ValidationResult<ListRecipesDto> validateSelf() =>
      $ListRecipesDtoValidate(_$luthorJsonMap(toJson()));
}

// ignore: constant_identifier_names
const ListRecipesDtoErrorKeys = (q: "q", tag: "tag", sort: "sort");

// ignore: constant_identifier_names
const RecipeListDtoSchemaKeys = (items: "items", tags: "tags", total: "total");

final SchemaValidator $RecipeListDtoSchema = l
    .schema({
      RecipeListDtoSchemaKeys.items: l
          .list(forwardRef(() => $RecipeCardDtoSchema.required()))
          .required(),
      RecipeListDtoSchemaKeys.tags: l
          .list(forwardRef(() => $TagCountDtoSchema.required()))
          .required(),
      RecipeListDtoSchemaKeys.total: l.int().required(),
    })
    .withName("RecipeListDto");

ValidationResult<RecipeListDto> $RecipeListDtoValidate(Object? json) =>
    $RecipeListDtoSchema.validateSchema(json, fromJson: RecipeListDto.fromJson);

extension RecipeListDtoValidationExtension on RecipeListDto {
  ValidationResult<RecipeListDto> validateSelf() =>
      $RecipeListDtoValidate(_$luthorJsonMap(toJson()));
}

// ignore: constant_identifier_names
const RecipeListDtoErrorKeys = (items: "items", tags: "tags", total: "total");

// ignore: constant_identifier_names
const RecipeIdDtoSchemaKeys = (id: "id");

final SchemaValidator $RecipeIdDtoSchema = l
    .schema({RecipeIdDtoSchemaKeys.id: l.string().min(1).max(40).required()})
    .strict()
    .withName("RecipeIdDto");

ValidationResult<RecipeIdDto> $RecipeIdDtoValidate(Object? json) =>
    $RecipeIdDtoSchema.validateSchema(json, fromJson: RecipeIdDto.fromJson);

extension RecipeIdDtoValidationExtension on RecipeIdDto {
  ValidationResult<RecipeIdDto> validateSelf() =>
      $RecipeIdDtoValidate(_$luthorJsonMap(toJson()));
}

// ignore: constant_identifier_names
const RecipeIdDtoErrorKeys = (id: "id");

// ignore: constant_identifier_names
const CreateRecipeDtoSchemaKeys = (
  title: "title",
  summary: "summary",
  chef: "chef",
  emoji: "emoji",
  minutes: "minutes",
  servings: "servings",
  tags: "tags",
  ingredients: "ingredients",
  steps: "steps",
);

final SchemaValidator $CreateRecipeDtoSchema = l
    .schema({
      CreateRecipeDtoSchemaKeys.title: l.string().min(3).max(80).required(),
      CreateRecipeDtoSchemaKeys.summary: l.string().max(200),
      CreateRecipeDtoSchemaKeys.chef: l.string().min(2).max(40).required(),
      CreateRecipeDtoSchemaKeys.emoji: l.string().min(1).max(16).required(),
      CreateRecipeDtoSchemaKeys.minutes: l.int().min(1).max(600).required(),
      CreateRecipeDtoSchemaKeys.servings: l.int().min(1).max(24).required(),
      CreateRecipeDtoSchemaKeys.tags: l.list(l.string().required()),
      CreateRecipeDtoSchemaKeys.ingredients: l
          .list(forwardRef(() => $IngredientDtoSchema.required()))
          .required(),
      CreateRecipeDtoSchemaKeys.steps: l.list(l.string().required()).required(),
    })
    .strict()
    .withName("CreateRecipeDto");

ValidationResult<CreateRecipeDto> $CreateRecipeDtoValidate(Object? json) =>
    $CreateRecipeDtoSchema.validateSchema(
      json,
      fromJson: CreateRecipeDto.fromJson,
    );

extension CreateRecipeDtoValidationExtension on CreateRecipeDto {
  ValidationResult<CreateRecipeDto> validateSelf() =>
      $CreateRecipeDtoValidate(_$luthorJsonMap(toJson()));
}

// ignore: constant_identifier_names
const CreateRecipeDtoErrorKeys = (
  title: "title",
  summary: "summary",
  chef: "chef",
  emoji: "emoji",
  minutes: "minutes",
  servings: "servings",
  tags: "tags",
  ingredients: "ingredients",
  steps: "steps",
);

// ignore: constant_identifier_names
const LikeResultDtoSchemaKeys = (id: "id", likes: "likes");

final SchemaValidator $LikeResultDtoSchema = l
    .schema({
      LikeResultDtoSchemaKeys.id: l.string().required(),
      LikeResultDtoSchemaKeys.likes: l.int().required(),
    })
    .withName("LikeResultDto");

ValidationResult<LikeResultDto> $LikeResultDtoValidate(Object? json) =>
    $LikeResultDtoSchema.validateSchema(json, fromJson: LikeResultDto.fromJson);

extension LikeResultDtoValidationExtension on LikeResultDto {
  ValidationResult<LikeResultDto> validateSelf() =>
      $LikeResultDtoValidate(_$luthorJsonMap(toJson()));
}

// ignore: constant_identifier_names
const LikeResultDtoErrorKeys = (id: "id", likes: "likes");

Map<String, Object?> _$luthorJsonMap(Map<Object?, Object?> map) => {
  for (final entry in map.entries)
    entry.key.toString(): _$luthorJsonValue(entry.value),
};

Object? _$luthorJsonValue(Object? value) {
  if (value == null || value is String || value is num || value is bool) {
    return value;
  }
  if (value is Map) return _$luthorJsonMap(value);
  if (value is Iterable) {
    return [for (final item in value) _$luthorJsonValue(item)];
  }
  try {
    // ignore: avoid_dynamic_calls
    return _$luthorJsonValue((value as dynamic).toJson());
    // ignore: avoid_catching_errors
  } on NoSuchMethodError {
    return value;
  }
}
