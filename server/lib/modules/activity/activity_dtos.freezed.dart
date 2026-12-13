// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'activity_dtos.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ActivityDto {

 ActivityKind get kind; String get recipeId; String get title; String get emoji; String get chef;/// The recipe's likes after this happened.
 int get likes; DateTime get at;
/// Create a copy of ActivityDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActivityDtoCopyWith<ActivityDto> get copyWith => _$ActivityDtoCopyWithImpl<ActivityDto>(this as ActivityDto, _$identity);

  /// Serializes this ActivityDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ActivityDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActivityDto&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.recipeId, _this.recipeId) || other.recipeId == _this.recipeId)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.emoji, _this.emoji) || other.emoji == _this.emoji)&&(identical(other.chef, _this.chef) || other.chef == _this.chef)&&(identical(other.likes, _this.likes) || other.likes == _this.likes)&&(identical(other.at, _this.at) || other.at == _this.at));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ActivityDto;
  return Object.hash(runtimeType,_this.kind,_this.recipeId,_this.title,_this.emoji,_this.chef,_this.likes,_this.at);
}

@override
String toString() {
  final _this = this as ActivityDto;
  return 'ActivityDto(kind: ${_this.kind}, recipeId: ${_this.recipeId}, title: ${_this.title}, emoji: ${_this.emoji}, chef: ${_this.chef}, likes: ${_this.likes}, at: ${_this.at})';
}


}

/// @nodoc
abstract mixin class $ActivityDtoCopyWith<$Res>  {
  factory $ActivityDtoCopyWith(ActivityDto value, $Res Function(ActivityDto) _then) = _$ActivityDtoCopyWithImpl;
@useResult
$Res call({
 ActivityKind kind, String recipeId, String title, String emoji, String chef, int likes, DateTime at
});




}
/// @nodoc
class _$ActivityDtoCopyWithImpl<$Res>
    implements $ActivityDtoCopyWith<$Res> {
  _$ActivityDtoCopyWithImpl(this._self, this._then);

  final ActivityDto _self;
  final $Res Function(ActivityDto) _then;

/// Create a copy of ActivityDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,Object? recipeId = null,Object? title = null,Object? emoji = null,Object? chef = null,Object? likes = null,Object? at = null,}) {
  return _then(ActivityDto(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as ActivityKind,recipeId: null == recipeId ? _self.recipeId : recipeId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,emoji: null == emoji ? _self.emoji : emoji // ignore: cast_nullable_to_non_nullable
as String,chef: null == chef ? _self.chef : chef // ignore: cast_nullable_to_non_nullable
as String,likes: null == likes ? _self.likes : likes // ignore: cast_nullable_to_non_nullable
as int,at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [ActivityDto].
extension ActivityDtoPatterns on ActivityDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActivityDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActivityDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActivityDto value)  $default,){
final _that = this;
switch (_that) {
case _ActivityDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActivityDto value)?  $default,){
final _that = this;
switch (_that) {
case _ActivityDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ActivityKind kind,  String recipeId,  String title,  String emoji,  String chef,  int likes,  DateTime at)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActivityDto() when $default != null:
return $default(_that.kind,_that.recipeId,_that.title,_that.emoji,_that.chef,_that.likes,_that.at);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ActivityKind kind,  String recipeId,  String title,  String emoji,  String chef,  int likes,  DateTime at)  $default,) {final _that = this;
switch (_that) {
case _ActivityDto():
return $default(_that.kind,_that.recipeId,_that.title,_that.emoji,_that.chef,_that.likes,_that.at);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ActivityKind kind,  String recipeId,  String title,  String emoji,  String chef,  int likes,  DateTime at)?  $default,) {final _that = this;
switch (_that) {
case _ActivityDto() when $default != null:
return $default(_that.kind,_that.recipeId,_that.title,_that.emoji,_that.chef,_that.likes,_that.at);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ActivityDto implements ActivityDto {
  const _ActivityDto({required this.kind, required this.recipeId, required this.title, required this.emoji, required this.chef, required this.likes, required this.at});
  factory _ActivityDto.fromJson(Map<String, dynamic> json) => _$ActivityDtoFromJson(json);

@override final  ActivityKind kind;
@override final  String recipeId;
@override final  String title;
@override final  String emoji;
@override final  String chef;
/// The recipe's likes after this happened.
@override final  int likes;
@override final  DateTime at;

/// Create a copy of ActivityDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActivityDtoCopyWith<_ActivityDto> get copyWith => __$ActivityDtoCopyWithImpl<_ActivityDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ActivityDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActivityDto&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.recipeId, recipeId) || other.recipeId == recipeId)&&(identical(other.title, title) || other.title == title)&&(identical(other.emoji, emoji) || other.emoji == emoji)&&(identical(other.chef, chef) || other.chef == chef)&&(identical(other.likes, likes) || other.likes == likes)&&(identical(other.at, at) || other.at == at));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,kind,recipeId,title,emoji,chef,likes,at);
}

@override
String toString() {
    return 'ActivityDto(kind: $kind, recipeId: $recipeId, title: $title, emoji: $emoji, chef: $chef, likes: $likes, at: $at)';
}


}

/// @nodoc
abstract mixin class _$ActivityDtoCopyWith<$Res> implements $ActivityDtoCopyWith<$Res> {
  factory _$ActivityDtoCopyWith(_ActivityDto value, $Res Function(_ActivityDto) _then) = __$ActivityDtoCopyWithImpl;
@override @useResult
$Res call({
 ActivityKind kind, String recipeId, String title, String emoji, String chef, int likes, DateTime at
});




}
/// @nodoc
class __$ActivityDtoCopyWithImpl<$Res>
    implements _$ActivityDtoCopyWith<$Res> {
  __$ActivityDtoCopyWithImpl(this._self, this._then);

  final _ActivityDto _self;
  final $Res Function(_ActivityDto) _then;

/// Create a copy of ActivityDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? recipeId = null,Object? title = null,Object? emoji = null,Object? chef = null,Object? likes = null,Object? at = null,}) {
  return _then(_ActivityDto(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as ActivityKind,recipeId: null == recipeId ? _self.recipeId : recipeId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,emoji: null == emoji ? _self.emoji : emoji // ignore: cast_nullable_to_non_nullable
as String,chef: null == chef ? _self.chef : chef // ignore: cast_nullable_to_non_nullable
as String,likes: null == likes ? _self.likes : likes // ignore: cast_nullable_to_non_nullable
as int,at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$KitchenStatsDto {

 int get recipes; int get chefs; int get likes;/// People with the live feed open on this copy of the server.
 int get watching;
/// Create a copy of KitchenStatsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KitchenStatsDtoCopyWith<KitchenStatsDto> get copyWith => _$KitchenStatsDtoCopyWithImpl<KitchenStatsDto>(this as KitchenStatsDto, _$identity);

  /// Serializes this KitchenStatsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as KitchenStatsDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is KitchenStatsDto&&(identical(other.recipes, _this.recipes) || other.recipes == _this.recipes)&&(identical(other.chefs, _this.chefs) || other.chefs == _this.chefs)&&(identical(other.likes, _this.likes) || other.likes == _this.likes)&&(identical(other.watching, _this.watching) || other.watching == _this.watching));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as KitchenStatsDto;
  return Object.hash(runtimeType,_this.recipes,_this.chefs,_this.likes,_this.watching);
}

@override
String toString() {
  final _this = this as KitchenStatsDto;
  return 'KitchenStatsDto(recipes: ${_this.recipes}, chefs: ${_this.chefs}, likes: ${_this.likes}, watching: ${_this.watching})';
}


}

/// @nodoc
abstract mixin class $KitchenStatsDtoCopyWith<$Res>  {
  factory $KitchenStatsDtoCopyWith(KitchenStatsDto value, $Res Function(KitchenStatsDto) _then) = _$KitchenStatsDtoCopyWithImpl;
@useResult
$Res call({
 int recipes, int chefs, int likes, int watching
});




}
/// @nodoc
class _$KitchenStatsDtoCopyWithImpl<$Res>
    implements $KitchenStatsDtoCopyWith<$Res> {
  _$KitchenStatsDtoCopyWithImpl(this._self, this._then);

  final KitchenStatsDto _self;
  final $Res Function(KitchenStatsDto) _then;

/// Create a copy of KitchenStatsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? recipes = null,Object? chefs = null,Object? likes = null,Object? watching = null,}) {
  return _then(KitchenStatsDto(
recipes: null == recipes ? _self.recipes : recipes // ignore: cast_nullable_to_non_nullable
as int,chefs: null == chefs ? _self.chefs : chefs // ignore: cast_nullable_to_non_nullable
as int,likes: null == likes ? _self.likes : likes // ignore: cast_nullable_to_non_nullable
as int,watching: null == watching ? _self.watching : watching // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [KitchenStatsDto].
extension KitchenStatsDtoPatterns on KitchenStatsDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _KitchenStatsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _KitchenStatsDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _KitchenStatsDto value)  $default,){
final _that = this;
switch (_that) {
case _KitchenStatsDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _KitchenStatsDto value)?  $default,){
final _that = this;
switch (_that) {
case _KitchenStatsDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int recipes,  int chefs,  int likes,  int watching)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _KitchenStatsDto() when $default != null:
return $default(_that.recipes,_that.chefs,_that.likes,_that.watching);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int recipes,  int chefs,  int likes,  int watching)  $default,) {final _that = this;
switch (_that) {
case _KitchenStatsDto():
return $default(_that.recipes,_that.chefs,_that.likes,_that.watching);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int recipes,  int chefs,  int likes,  int watching)?  $default,) {final _that = this;
switch (_that) {
case _KitchenStatsDto() when $default != null:
return $default(_that.recipes,_that.chefs,_that.likes,_that.watching);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _KitchenStatsDto implements KitchenStatsDto {
  const _KitchenStatsDto({required this.recipes, required this.chefs, required this.likes, required this.watching});
  factory _KitchenStatsDto.fromJson(Map<String, dynamic> json) => _$KitchenStatsDtoFromJson(json);

@override final  int recipes;
@override final  int chefs;
@override final  int likes;
/// People with the live feed open on this copy of the server.
@override final  int watching;

/// Create a copy of KitchenStatsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$KitchenStatsDtoCopyWith<_KitchenStatsDto> get copyWith => __$KitchenStatsDtoCopyWithImpl<_KitchenStatsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$KitchenStatsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _KitchenStatsDto&&(identical(other.recipes, recipes) || other.recipes == recipes)&&(identical(other.chefs, chefs) || other.chefs == chefs)&&(identical(other.likes, likes) || other.likes == likes)&&(identical(other.watching, watching) || other.watching == watching));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,recipes,chefs,likes,watching);
}

@override
String toString() {
    return 'KitchenStatsDto(recipes: $recipes, chefs: $chefs, likes: $likes, watching: $watching)';
}


}

/// @nodoc
abstract mixin class _$KitchenStatsDtoCopyWith<$Res> implements $KitchenStatsDtoCopyWith<$Res> {
  factory _$KitchenStatsDtoCopyWith(_KitchenStatsDto value, $Res Function(_KitchenStatsDto) _then) = __$KitchenStatsDtoCopyWithImpl;
@override @useResult
$Res call({
 int recipes, int chefs, int likes, int watching
});




}
/// @nodoc
class __$KitchenStatsDtoCopyWithImpl<$Res>
    implements _$KitchenStatsDtoCopyWith<$Res> {
  __$KitchenStatsDtoCopyWithImpl(this._self, this._then);

  final _KitchenStatsDto _self;
  final $Res Function(_KitchenStatsDto) _then;

/// Create a copy of KitchenStatsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? recipes = null,Object? chefs = null,Object? likes = null,Object? watching = null,}) {
  return _then(_KitchenStatsDto(
recipes: null == recipes ? _self.recipes : recipes // ignore: cast_nullable_to_non_nullable
as int,chefs: null == chefs ? _self.chefs : chefs // ignore: cast_nullable_to_non_nullable
as int,likes: null == likes ? _self.likes : likes // ignore: cast_nullable_to_non_nullable
as int,watching: null == watching ? _self.watching : watching // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
