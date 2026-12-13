import 'package:dart_orpc/dart_orpc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'activity_dtos.freezed.dart';
part 'activity_dtos.g.dart';

enum ActivityKind {
  /// Someone added a recipe.
  added,

  /// Someone liked a recipe.
  liked,
}

/// Something that happened in the kitchen, sent live to everyone watching.
@luthor
@freezed
abstract class ActivityDto with _$ActivityDto {
  const factory ActivityDto({
    required ActivityKind kind,
    required String recipeId,
    required String title,
    required String emoji,
    required String chef,

    /// The recipe's likes after this happened.
    required int likes,
    required DateTime at,
  }) = _ActivityDto;

  factory ActivityDto.fromJson(Map<String, dynamic> json) =>
      _$ActivityDtoFromJson(json);
}

/// Numbers for the kitchen's header.
@luthor
@freezed
abstract class KitchenStatsDto with _$KitchenStatsDto {
  const factory KitchenStatsDto({
    required int recipes,
    required int chefs,
    required int likes,

    /// People with the live feed open on this copy of the server.
    required int watching,
  }) = _KitchenStatsDto;

  factory KitchenStatsDto.fromJson(Map<String, dynamic> json) =>
      _$KitchenStatsDtoFromJson(json);
}
