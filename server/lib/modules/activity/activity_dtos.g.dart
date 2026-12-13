// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activity_dtos.dart';

// **************************************************************************
// RpcDtoFieldRefGenerator
// **************************************************************************

abstract final class ActivityDtoFields {
  static const at = RpcInputField<ActivityDto>('at');
  static const chef = RpcInputField<ActivityDto>('chef');
  static const emoji = RpcInputField<ActivityDto>('emoji');
  static const kind = RpcInputField<ActivityDto>('kind');
  static const likes = RpcInputField<ActivityDto>('likes');
  static const recipeId = RpcInputField<ActivityDto>('recipeId');
  static const title = RpcInputField<ActivityDto>('title');
}

abstract final class KitchenStatsDtoFields {
  static const chefs = RpcInputField<KitchenStatsDto>('chefs');
  static const likes = RpcInputField<KitchenStatsDto>('likes');
  static const recipes = RpcInputField<KitchenStatsDto>('recipes');
  static const watching = RpcInputField<KitchenStatsDto>('watching');
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ActivityDto _$ActivityDtoFromJson(Map<String, dynamic> json) => _ActivityDto(
  kind: $enumDecode(_$ActivityKindEnumMap, json['kind']),
  recipeId: json['recipeId'] as String,
  title: json['title'] as String,
  emoji: json['emoji'] as String,
  chef: json['chef'] as String,
  likes: (json['likes'] as num).toInt(),
  at: DateTime.parse(json['at'] as String),
);

Map<String, dynamic> _$ActivityDtoToJson(_ActivityDto instance) =>
    <String, dynamic>{
      'kind': _$ActivityKindEnumMap[instance.kind]!,
      'recipeId': instance.recipeId,
      'title': instance.title,
      'emoji': instance.emoji,
      'chef': instance.chef,
      'likes': instance.likes,
      'at': instance.at.toIso8601String(),
    };

const _$ActivityKindEnumMap = {
  ActivityKind.added: 'added',
  ActivityKind.liked: 'liked',
};

_KitchenStatsDto _$KitchenStatsDtoFromJson(Map<String, dynamic> json) =>
    _KitchenStatsDto(
      recipes: (json['recipes'] as num).toInt(),
      chefs: (json['chefs'] as num).toInt(),
      likes: (json['likes'] as num).toInt(),
      watching: (json['watching'] as num).toInt(),
    );

Map<String, dynamic> _$KitchenStatsDtoToJson(_KitchenStatsDto instance) =>
    <String, dynamic>{
      'recipes': instance.recipes,
      'chefs': instance.chefs,
      'likes': instance.likes,
      'watching': instance.watching,
    };

// **************************************************************************
// LuthorGenerator
// **************************************************************************

// ignore: constant_identifier_names
const ActivityDtoSchemaKeys = (
  kind: "kind",
  recipeId: "recipeId",
  title: "title",
  emoji: "emoji",
  chef: "chef",
  likes: "likes",
  at: "at",
);

final SchemaValidator $ActivityDtoSchema = l
    .schema({
      ActivityDtoSchemaKeys.kind: l.oneOf(["added", "liked"]).required(),
      ActivityDtoSchemaKeys.recipeId: l.string().required(),
      ActivityDtoSchemaKeys.title: l.string().required(),
      ActivityDtoSchemaKeys.emoji: l.string().required(),
      ActivityDtoSchemaKeys.chef: l.string().required(),
      ActivityDtoSchemaKeys.likes: l.int().required(),
      ActivityDtoSchemaKeys.at: l.string().dateTime().required(),
    })
    .withName("ActivityDto");

ValidationResult<ActivityDto> $ActivityDtoValidate(Object? json) =>
    $ActivityDtoSchema.validateSchema(json, fromJson: ActivityDto.fromJson);

extension ActivityDtoValidationExtension on ActivityDto {
  ValidationResult<ActivityDto> validateSelf() =>
      $ActivityDtoValidate(_$luthorJsonMap(toJson()));
}

// ignore: constant_identifier_names
const ActivityDtoErrorKeys = (
  kind: "kind",
  recipeId: "recipeId",
  title: "title",
  emoji: "emoji",
  chef: "chef",
  likes: "likes",
  at: "at",
);

// ignore: constant_identifier_names
const KitchenStatsDtoSchemaKeys = (
  recipes: "recipes",
  chefs: "chefs",
  likes: "likes",
  watching: "watching",
);

final SchemaValidator $KitchenStatsDtoSchema = l
    .schema({
      KitchenStatsDtoSchemaKeys.recipes: l.int().required(),
      KitchenStatsDtoSchemaKeys.chefs: l.int().required(),
      KitchenStatsDtoSchemaKeys.likes: l.int().required(),
      KitchenStatsDtoSchemaKeys.watching: l.int().required(),
    })
    .withName("KitchenStatsDto");

ValidationResult<KitchenStatsDto> $KitchenStatsDtoValidate(Object? json) =>
    $KitchenStatsDtoSchema.validateSchema(
      json,
      fromJson: KitchenStatsDto.fromJson,
    );

extension KitchenStatsDtoValidationExtension on KitchenStatsDto {
  ValidationResult<KitchenStatsDto> validateSelf() =>
      $KitchenStatsDtoValidate(_$luthorJsonMap(toJson()));
}

// ignore: constant_identifier_names
const KitchenStatsDtoErrorKeys = (
  recipes: "recipes",
  chefs: "chefs",
  likes: "likes",
  watching: "watching",
);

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
