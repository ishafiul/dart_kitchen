// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recipe_dtos.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$IngredientDto {

@HasMin(0)@HasMax(10000) num? get amount;@HasMax(16) String get unit;@HasMin(1)@HasMax(60) String get name;
/// Create a copy of IngredientDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IngredientDtoCopyWith<IngredientDto> get copyWith => _$IngredientDtoCopyWithImpl<IngredientDto>(this as IngredientDto, _$identity);

  /// Serializes this IngredientDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as IngredientDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IngredientDto&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.unit, _this.unit) || other.unit == _this.unit)&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as IngredientDto;
  return Object.hash(runtimeType,_this.amount,_this.unit,_this.name);
}

@override
String toString() {
  final _this = this as IngredientDto;
  return 'IngredientDto(amount: ${_this.amount}, unit: ${_this.unit}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $IngredientDtoCopyWith<$Res>  {
  factory $IngredientDtoCopyWith(IngredientDto value, $Res Function(IngredientDto) _then) = _$IngredientDtoCopyWithImpl;
@useResult
$Res call({
@HasMin(0)@HasMax(10000) num? amount,@HasMax(16) String unit,@HasMin(1)@HasMax(60) String name
});




}
/// @nodoc
class _$IngredientDtoCopyWithImpl<$Res>
    implements $IngredientDtoCopyWith<$Res> {
  _$IngredientDtoCopyWithImpl(this._self, this._then);

  final IngredientDto _self;
  final $Res Function(IngredientDto) _then;

/// Create a copy of IngredientDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? amount = freezed,Object? unit = null,Object? name = null,}) {
  return _then(IngredientDto(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as num?,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [IngredientDto].
extension IngredientDtoPatterns on IngredientDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IngredientDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IngredientDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IngredientDto value)  $default,){
final _that = this;
switch (_that) {
case _IngredientDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IngredientDto value)?  $default,){
final _that = this;
switch (_that) {
case _IngredientDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@HasMin(0)@HasMax(10000)  num? amount, @HasMax(16)  String unit, @HasMin(1)@HasMax(60)  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IngredientDto() when $default != null:
return $default(_that.amount,_that.unit,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@HasMin(0)@HasMax(10000)  num? amount, @HasMax(16)  String unit, @HasMin(1)@HasMax(60)  String name)  $default,) {final _that = this;
switch (_that) {
case _IngredientDto():
return $default(_that.amount,_that.unit,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@HasMin(0)@HasMax(10000)  num? amount, @HasMax(16)  String unit, @HasMin(1)@HasMax(60)  String name)?  $default,) {final _that = this;
switch (_that) {
case _IngredientDto() when $default != null:
return $default(_that.amount,_that.unit,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _IngredientDto implements IngredientDto {
  const _IngredientDto({@HasMin(0)@HasMax(10000) this.amount, @HasMax(16) this.unit = '', @HasMin(1)@HasMax(60) required this.name});
  factory _IngredientDto.fromJson(Map<String, dynamic> json) => _$IngredientDtoFromJson(json);

@override@HasMin(0)@HasMax(10000) final  num? amount;
@override@JsonKey()@HasMax(16) final  String unit;
@override@HasMin(1)@HasMax(60) final  String name;

/// Create a copy of IngredientDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IngredientDtoCopyWith<_IngredientDto> get copyWith => __$IngredientDtoCopyWithImpl<_IngredientDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$IngredientDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _IngredientDto&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,amount,unit,name);
}

@override
String toString() {
    return 'IngredientDto(amount: $amount, unit: $unit, name: $name)';
}


}

/// @nodoc
abstract mixin class _$IngredientDtoCopyWith<$Res> implements $IngredientDtoCopyWith<$Res> {
  factory _$IngredientDtoCopyWith(_IngredientDto value, $Res Function(_IngredientDto) _then) = __$IngredientDtoCopyWithImpl;
@override @useResult
$Res call({
@HasMin(0)@HasMax(10000) num? amount,@HasMax(16) String unit,@HasMin(1)@HasMax(60) String name
});




}
/// @nodoc
class __$IngredientDtoCopyWithImpl<$Res>
    implements _$IngredientDtoCopyWith<$Res> {
  __$IngredientDtoCopyWithImpl(this._self, this._then);

  final _IngredientDto _self;
  final $Res Function(_IngredientDto) _then;

/// Create a copy of IngredientDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? amount = freezed,Object? unit = null,Object? name = null,}) {
  return _then(_IngredientDto(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as num?,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$RecipeDto {

 String get id; String get title; String get summary; String get chef; String get emoji; int get minutes; int get servings; List<String> get tags; List<IngredientDto> get ingredients; List<String> get steps; int get likes; DateTime get createdAt;/// One of the kitchen's own recipes, always there. Recipes people add
/// are kept for a week.
 bool get house;
/// Create a copy of RecipeDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecipeDtoCopyWith<RecipeDto> get copyWith => _$RecipeDtoCopyWithImpl<RecipeDto>(this as RecipeDto, _$identity);

  /// Serializes this RecipeDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RecipeDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecipeDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.summary, _this.summary) || other.summary == _this.summary)&&(identical(other.chef, _this.chef) || other.chef == _this.chef)&&(identical(other.emoji, _this.emoji) || other.emoji == _this.emoji)&&(identical(other.minutes, _this.minutes) || other.minutes == _this.minutes)&&(identical(other.servings, _this.servings) || other.servings == _this.servings)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&const DeepCollectionEquality().equals(other.ingredients, _this.ingredients)&&const DeepCollectionEquality().equals(other.steps, _this.steps)&&(identical(other.likes, _this.likes) || other.likes == _this.likes)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.house, _this.house) || other.house == _this.house));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RecipeDto;
  return Object.hash(runtimeType,_this.id,_this.title,_this.summary,_this.chef,_this.emoji,_this.minutes,_this.servings,const DeepCollectionEquality().hash(_this.tags),const DeepCollectionEquality().hash(_this.ingredients),const DeepCollectionEquality().hash(_this.steps),_this.likes,_this.createdAt,_this.house);
}

@override
String toString() {
  final _this = this as RecipeDto;
  return 'RecipeDto(id: ${_this.id}, title: ${_this.title}, summary: ${_this.summary}, chef: ${_this.chef}, emoji: ${_this.emoji}, minutes: ${_this.minutes}, servings: ${_this.servings}, tags: ${_this.tags}, ingredients: ${_this.ingredients}, steps: ${_this.steps}, likes: ${_this.likes}, createdAt: ${_this.createdAt}, house: ${_this.house})';
}


}

/// @nodoc
abstract mixin class $RecipeDtoCopyWith<$Res>  {
  factory $RecipeDtoCopyWith(RecipeDto value, $Res Function(RecipeDto) _then) = _$RecipeDtoCopyWithImpl;
@useResult
$Res call({
 String id, String title, String summary, String chef, String emoji, int minutes, int servings, List<String> tags, List<IngredientDto> ingredients, List<String> steps, int likes, DateTime createdAt, bool house
});




}
/// @nodoc
class _$RecipeDtoCopyWithImpl<$Res>
    implements $RecipeDtoCopyWith<$Res> {
  _$RecipeDtoCopyWithImpl(this._self, this._then);

  final RecipeDto _self;
  final $Res Function(RecipeDto) _then;

/// Create a copy of RecipeDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? summary = null,Object? chef = null,Object? emoji = null,Object? minutes = null,Object? servings = null,Object? tags = null,Object? ingredients = null,Object? steps = null,Object? likes = null,Object? createdAt = null,Object? house = null,}) {
  return _then(RecipeDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,chef: null == chef ? _self.chef : chef // ignore: cast_nullable_to_non_nullable
as String,emoji: null == emoji ? _self.emoji : emoji // ignore: cast_nullable_to_non_nullable
as String,minutes: null == minutes ? _self.minutes : minutes // ignore: cast_nullable_to_non_nullable
as int,servings: null == servings ? _self.servings : servings // ignore: cast_nullable_to_non_nullable
as int,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,ingredients: null == ingredients ? _self.ingredients : ingredients // ignore: cast_nullable_to_non_nullable
as List<IngredientDto>,steps: null == steps ? _self.steps : steps // ignore: cast_nullable_to_non_nullable
as List<String>,likes: null == likes ? _self.likes : likes // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,house: null == house ? _self.house : house // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [RecipeDto].
extension RecipeDtoPatterns on RecipeDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecipeDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecipeDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecipeDto value)  $default,){
final _that = this;
switch (_that) {
case _RecipeDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecipeDto value)?  $default,){
final _that = this;
switch (_that) {
case _RecipeDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String summary,  String chef,  String emoji,  int minutes,  int servings,  List<String> tags,  List<IngredientDto> ingredients,  List<String> steps,  int likes,  DateTime createdAt,  bool house)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecipeDto() when $default != null:
return $default(_that.id,_that.title,_that.summary,_that.chef,_that.emoji,_that.minutes,_that.servings,_that.tags,_that.ingredients,_that.steps,_that.likes,_that.createdAt,_that.house);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String summary,  String chef,  String emoji,  int minutes,  int servings,  List<String> tags,  List<IngredientDto> ingredients,  List<String> steps,  int likes,  DateTime createdAt,  bool house)  $default,) {final _that = this;
switch (_that) {
case _RecipeDto():
return $default(_that.id,_that.title,_that.summary,_that.chef,_that.emoji,_that.minutes,_that.servings,_that.tags,_that.ingredients,_that.steps,_that.likes,_that.createdAt,_that.house);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String summary,  String chef,  String emoji,  int minutes,  int servings,  List<String> tags,  List<IngredientDto> ingredients,  List<String> steps,  int likes,  DateTime createdAt,  bool house)?  $default,) {final _that = this;
switch (_that) {
case _RecipeDto() when $default != null:
return $default(_that.id,_that.title,_that.summary,_that.chef,_that.emoji,_that.minutes,_that.servings,_that.tags,_that.ingredients,_that.steps,_that.likes,_that.createdAt,_that.house);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RecipeDto implements RecipeDto {
  const _RecipeDto({required this.id, required this.title, required this.summary, required this.chef, required this.emoji, required this.minutes, required this.servings, required  List<String> tags, required  List<IngredientDto> ingredients, required  List<String> steps, required this.likes, required this.createdAt, required this.house}): _tags = tags,_ingredients = ingredients,_steps = steps;
  factory _RecipeDto.fromJson(Map<String, dynamic> json) => _$RecipeDtoFromJson(json);

@override final  String id;
@override final  String title;
@override final  String summary;
@override final  String chef;
@override final  String emoji;
@override final  int minutes;
@override final  int servings;
 final  List<String> _tags;
@override List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

 final  List<IngredientDto> _ingredients;
@override List<IngredientDto> get ingredients {
  if (_ingredients is EqualUnmodifiableListView) return _ingredients;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ingredients);
}

 final  List<String> _steps;
@override List<String> get steps {
  if (_steps is EqualUnmodifiableListView) return _steps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_steps);
}

@override final  int likes;
@override final  DateTime createdAt;
/// One of the kitchen's own recipes, always there. Recipes people add
/// are kept for a week.
@override final  bool house;

/// Create a copy of RecipeDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecipeDtoCopyWith<_RecipeDto> get copyWith => __$RecipeDtoCopyWithImpl<_RecipeDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecipeDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecipeDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.chef, chef) || other.chef == chef)&&(identical(other.emoji, emoji) || other.emoji == emoji)&&(identical(other.minutes, minutes) || other.minutes == minutes)&&(identical(other.servings, servings) || other.servings == servings)&&const DeepCollectionEquality().equals(other.tags, _tags)&&const DeepCollectionEquality().equals(other.ingredients, _ingredients)&&const DeepCollectionEquality().equals(other.steps, _steps)&&(identical(other.likes, likes) || other.likes == likes)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.house, house) || other.house == house));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,summary,chef,emoji,minutes,servings,const DeepCollectionEquality().hash(_tags),const DeepCollectionEquality().hash(_ingredients),const DeepCollectionEquality().hash(_steps),likes,createdAt,house);
}

@override
String toString() {
    return 'RecipeDto(id: $id, title: $title, summary: $summary, chef: $chef, emoji: $emoji, minutes: $minutes, servings: $servings, tags: $tags, ingredients: $ingredients, steps: $steps, likes: $likes, createdAt: $createdAt, house: $house)';
}


}

/// @nodoc
abstract mixin class _$RecipeDtoCopyWith<$Res> implements $RecipeDtoCopyWith<$Res> {
  factory _$RecipeDtoCopyWith(_RecipeDto value, $Res Function(_RecipeDto) _then) = __$RecipeDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String summary, String chef, String emoji, int minutes, int servings, List<String> tags, List<IngredientDto> ingredients, List<String> steps, int likes, DateTime createdAt, bool house
});




}
/// @nodoc
class __$RecipeDtoCopyWithImpl<$Res>
    implements _$RecipeDtoCopyWith<$Res> {
  __$RecipeDtoCopyWithImpl(this._self, this._then);

  final _RecipeDto _self;
  final $Res Function(_RecipeDto) _then;

/// Create a copy of RecipeDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? summary = null,Object? chef = null,Object? emoji = null,Object? minutes = null,Object? servings = null,Object? tags = null,Object? ingredients = null,Object? steps = null,Object? likes = null,Object? createdAt = null,Object? house = null,}) {
  return _then(_RecipeDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,chef: null == chef ? _self.chef : chef // ignore: cast_nullable_to_non_nullable
as String,emoji: null == emoji ? _self.emoji : emoji // ignore: cast_nullable_to_non_nullable
as String,minutes: null == minutes ? _self.minutes : minutes // ignore: cast_nullable_to_non_nullable
as int,servings: null == servings ? _self.servings : servings // ignore: cast_nullable_to_non_nullable
as int,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,ingredients: null == ingredients ? _self._ingredients : ingredients // ignore: cast_nullable_to_non_nullable
as List<IngredientDto>,steps: null == steps ? _self._steps : steps // ignore: cast_nullable_to_non_nullable
as List<String>,likes: null == likes ? _self.likes : likes // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,house: null == house ? _self.house : house // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$RecipeCardDto {

 String get id; String get title; String get summary; String get chef; String get emoji; int get minutes; List<String> get tags; int get likes; DateTime get createdAt; bool get house;
/// Create a copy of RecipeCardDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecipeCardDtoCopyWith<RecipeCardDto> get copyWith => _$RecipeCardDtoCopyWithImpl<RecipeCardDto>(this as RecipeCardDto, _$identity);

  /// Serializes this RecipeCardDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RecipeCardDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecipeCardDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.summary, _this.summary) || other.summary == _this.summary)&&(identical(other.chef, _this.chef) || other.chef == _this.chef)&&(identical(other.emoji, _this.emoji) || other.emoji == _this.emoji)&&(identical(other.minutes, _this.minutes) || other.minutes == _this.minutes)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&(identical(other.likes, _this.likes) || other.likes == _this.likes)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.house, _this.house) || other.house == _this.house));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RecipeCardDto;
  return Object.hash(runtimeType,_this.id,_this.title,_this.summary,_this.chef,_this.emoji,_this.minutes,const DeepCollectionEquality().hash(_this.tags),_this.likes,_this.createdAt,_this.house);
}

@override
String toString() {
  final _this = this as RecipeCardDto;
  return 'RecipeCardDto(id: ${_this.id}, title: ${_this.title}, summary: ${_this.summary}, chef: ${_this.chef}, emoji: ${_this.emoji}, minutes: ${_this.minutes}, tags: ${_this.tags}, likes: ${_this.likes}, createdAt: ${_this.createdAt}, house: ${_this.house})';
}


}

/// @nodoc
abstract mixin class $RecipeCardDtoCopyWith<$Res>  {
  factory $RecipeCardDtoCopyWith(RecipeCardDto value, $Res Function(RecipeCardDto) _then) = _$RecipeCardDtoCopyWithImpl;
@useResult
$Res call({
 String id, String title, String summary, String chef, String emoji, int minutes, List<String> tags, int likes, DateTime createdAt, bool house
});




}
/// @nodoc
class _$RecipeCardDtoCopyWithImpl<$Res>
    implements $RecipeCardDtoCopyWith<$Res> {
  _$RecipeCardDtoCopyWithImpl(this._self, this._then);

  final RecipeCardDto _self;
  final $Res Function(RecipeCardDto) _then;

/// Create a copy of RecipeCardDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? summary = null,Object? chef = null,Object? emoji = null,Object? minutes = null,Object? tags = null,Object? likes = null,Object? createdAt = null,Object? house = null,}) {
  return _then(RecipeCardDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,chef: null == chef ? _self.chef : chef // ignore: cast_nullable_to_non_nullable
as String,emoji: null == emoji ? _self.emoji : emoji // ignore: cast_nullable_to_non_nullable
as String,minutes: null == minutes ? _self.minutes : minutes // ignore: cast_nullable_to_non_nullable
as int,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,likes: null == likes ? _self.likes : likes // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,house: null == house ? _self.house : house // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [RecipeCardDto].
extension RecipeCardDtoPatterns on RecipeCardDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecipeCardDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecipeCardDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecipeCardDto value)  $default,){
final _that = this;
switch (_that) {
case _RecipeCardDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecipeCardDto value)?  $default,){
final _that = this;
switch (_that) {
case _RecipeCardDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String summary,  String chef,  String emoji,  int minutes,  List<String> tags,  int likes,  DateTime createdAt,  bool house)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecipeCardDto() when $default != null:
return $default(_that.id,_that.title,_that.summary,_that.chef,_that.emoji,_that.minutes,_that.tags,_that.likes,_that.createdAt,_that.house);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String summary,  String chef,  String emoji,  int minutes,  List<String> tags,  int likes,  DateTime createdAt,  bool house)  $default,) {final _that = this;
switch (_that) {
case _RecipeCardDto():
return $default(_that.id,_that.title,_that.summary,_that.chef,_that.emoji,_that.minutes,_that.tags,_that.likes,_that.createdAt,_that.house);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String summary,  String chef,  String emoji,  int minutes,  List<String> tags,  int likes,  DateTime createdAt,  bool house)?  $default,) {final _that = this;
switch (_that) {
case _RecipeCardDto() when $default != null:
return $default(_that.id,_that.title,_that.summary,_that.chef,_that.emoji,_that.minutes,_that.tags,_that.likes,_that.createdAt,_that.house);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RecipeCardDto implements RecipeCardDto {
  const _RecipeCardDto({required this.id, required this.title, required this.summary, required this.chef, required this.emoji, required this.minutes, required  List<String> tags, required this.likes, required this.createdAt, required this.house}): _tags = tags;
  factory _RecipeCardDto.fromJson(Map<String, dynamic> json) => _$RecipeCardDtoFromJson(json);

@override final  String id;
@override final  String title;
@override final  String summary;
@override final  String chef;
@override final  String emoji;
@override final  int minutes;
 final  List<String> _tags;
@override List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

@override final  int likes;
@override final  DateTime createdAt;
@override final  bool house;

/// Create a copy of RecipeCardDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecipeCardDtoCopyWith<_RecipeCardDto> get copyWith => __$RecipeCardDtoCopyWithImpl<_RecipeCardDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecipeCardDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecipeCardDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.chef, chef) || other.chef == chef)&&(identical(other.emoji, emoji) || other.emoji == emoji)&&(identical(other.minutes, minutes) || other.minutes == minutes)&&const DeepCollectionEquality().equals(other.tags, _tags)&&(identical(other.likes, likes) || other.likes == likes)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.house, house) || other.house == house));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,summary,chef,emoji,minutes,const DeepCollectionEquality().hash(_tags),likes,createdAt,house);
}

@override
String toString() {
    return 'RecipeCardDto(id: $id, title: $title, summary: $summary, chef: $chef, emoji: $emoji, minutes: $minutes, tags: $tags, likes: $likes, createdAt: $createdAt, house: $house)';
}


}

/// @nodoc
abstract mixin class _$RecipeCardDtoCopyWith<$Res> implements $RecipeCardDtoCopyWith<$Res> {
  factory _$RecipeCardDtoCopyWith(_RecipeCardDto value, $Res Function(_RecipeCardDto) _then) = __$RecipeCardDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String summary, String chef, String emoji, int minutes, List<String> tags, int likes, DateTime createdAt, bool house
});




}
/// @nodoc
class __$RecipeCardDtoCopyWithImpl<$Res>
    implements _$RecipeCardDtoCopyWith<$Res> {
  __$RecipeCardDtoCopyWithImpl(this._self, this._then);

  final _RecipeCardDto _self;
  final $Res Function(_RecipeCardDto) _then;

/// Create a copy of RecipeCardDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? summary = null,Object? chef = null,Object? emoji = null,Object? minutes = null,Object? tags = null,Object? likes = null,Object? createdAt = null,Object? house = null,}) {
  return _then(_RecipeCardDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,chef: null == chef ? _self.chef : chef // ignore: cast_nullable_to_non_nullable
as String,emoji: null == emoji ? _self.emoji : emoji // ignore: cast_nullable_to_non_nullable
as String,minutes: null == minutes ? _self.minutes : minutes // ignore: cast_nullable_to_non_nullable
as int,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,likes: null == likes ? _self.likes : likes // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,house: null == house ? _self.house : house // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$TagCountDto {

 String get tag; int get count;
/// Create a copy of TagCountDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TagCountDtoCopyWith<TagCountDto> get copyWith => _$TagCountDtoCopyWithImpl<TagCountDto>(this as TagCountDto, _$identity);

  /// Serializes this TagCountDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TagCountDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TagCountDto&&(identical(other.tag, _this.tag) || other.tag == _this.tag)&&(identical(other.count, _this.count) || other.count == _this.count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TagCountDto;
  return Object.hash(runtimeType,_this.tag,_this.count);
}

@override
String toString() {
  final _this = this as TagCountDto;
  return 'TagCountDto(tag: ${_this.tag}, count: ${_this.count})';
}


}

/// @nodoc
abstract mixin class $TagCountDtoCopyWith<$Res>  {
  factory $TagCountDtoCopyWith(TagCountDto value, $Res Function(TagCountDto) _then) = _$TagCountDtoCopyWithImpl;
@useResult
$Res call({
 String tag, int count
});




}
/// @nodoc
class _$TagCountDtoCopyWithImpl<$Res>
    implements $TagCountDtoCopyWith<$Res> {
  _$TagCountDtoCopyWithImpl(this._self, this._then);

  final TagCountDto _self;
  final $Res Function(TagCountDto) _then;

/// Create a copy of TagCountDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tag = null,Object? count = null,}) {
  return _then(TagCountDto(
tag: null == tag ? _self.tag : tag // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [TagCountDto].
extension TagCountDtoPatterns on TagCountDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TagCountDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TagCountDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TagCountDto value)  $default,){
final _that = this;
switch (_that) {
case _TagCountDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TagCountDto value)?  $default,){
final _that = this;
switch (_that) {
case _TagCountDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String tag,  int count)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TagCountDto() when $default != null:
return $default(_that.tag,_that.count);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String tag,  int count)  $default,) {final _that = this;
switch (_that) {
case _TagCountDto():
return $default(_that.tag,_that.count);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String tag,  int count)?  $default,) {final _that = this;
switch (_that) {
case _TagCountDto() when $default != null:
return $default(_that.tag,_that.count);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TagCountDto implements TagCountDto {
  const _TagCountDto({required this.tag, required this.count});
  factory _TagCountDto.fromJson(Map<String, dynamic> json) => _$TagCountDtoFromJson(json);

@override final  String tag;
@override final  int count;

/// Create a copy of TagCountDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TagCountDtoCopyWith<_TagCountDto> get copyWith => __$TagCountDtoCopyWithImpl<_TagCountDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TagCountDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TagCountDto&&(identical(other.tag, tag) || other.tag == tag)&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,tag,count);
}

@override
String toString() {
    return 'TagCountDto(tag: $tag, count: $count)';
}


}

/// @nodoc
abstract mixin class _$TagCountDtoCopyWith<$Res> implements $TagCountDtoCopyWith<$Res> {
  factory _$TagCountDtoCopyWith(_TagCountDto value, $Res Function(_TagCountDto) _then) = __$TagCountDtoCopyWithImpl;
@override @useResult
$Res call({
 String tag, int count
});




}
/// @nodoc
class __$TagCountDtoCopyWithImpl<$Res>
    implements _$TagCountDtoCopyWith<$Res> {
  __$TagCountDtoCopyWithImpl(this._self, this._then);

  final _TagCountDto _self;
  final $Res Function(_TagCountDto) _then;

/// Create a copy of TagCountDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tag = null,Object? count = null,}) {
  return _then(_TagCountDto(
tag: null == tag ? _self.tag : tag // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ListRecipesDto {

/// Words to find in a recipe's title, summary, chef or ingredients.
@FromQuery()@HasMax(80) String? get q;/// Only recipes with this tag.
@FromQuery()@HasMax(24) String? get tag;/// A [RecipeSort] name: newest, popular or quickest. (Query parameters
/// are strings, numbers or booleans.)
@FromQuery() String get sort;
/// Create a copy of ListRecipesDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListRecipesDtoCopyWith<ListRecipesDto> get copyWith => _$ListRecipesDtoCopyWithImpl<ListRecipesDto>(this as ListRecipesDto, _$identity);

  /// Serializes this ListRecipesDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ListRecipesDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListRecipesDto&&(identical(other.q, _this.q) || other.q == _this.q)&&(identical(other.tag, _this.tag) || other.tag == _this.tag)&&(identical(other.sort, _this.sort) || other.sort == _this.sort));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ListRecipesDto;
  return Object.hash(runtimeType,_this.q,_this.tag,_this.sort);
}

@override
String toString() {
  final _this = this as ListRecipesDto;
  return 'ListRecipesDto(q: ${_this.q}, tag: ${_this.tag}, sort: ${_this.sort})';
}


}

/// @nodoc
abstract mixin class $ListRecipesDtoCopyWith<$Res>  {
  factory $ListRecipesDtoCopyWith(ListRecipesDto value, $Res Function(ListRecipesDto) _then) = _$ListRecipesDtoCopyWithImpl;
@useResult
$Res call({
@FromQuery()@HasMax(80) String? q,@FromQuery()@HasMax(24) String? tag,@FromQuery() String sort
});




}
/// @nodoc
class _$ListRecipesDtoCopyWithImpl<$Res>
    implements $ListRecipesDtoCopyWith<$Res> {
  _$ListRecipesDtoCopyWithImpl(this._self, this._then);

  final ListRecipesDto _self;
  final $Res Function(ListRecipesDto) _then;

/// Create a copy of ListRecipesDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? q = freezed,Object? tag = freezed,Object? sort = null,}) {
  return _then(ListRecipesDto(
q: freezed == q ? _self.q : q // ignore: cast_nullable_to_non_nullable
as String?,tag: freezed == tag ? _self.tag : tag // ignore: cast_nullable_to_non_nullable
as String?,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ListRecipesDto].
extension ListRecipesDtoPatterns on ListRecipesDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListRecipesDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListRecipesDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListRecipesDto value)  $default,){
final _that = this;
switch (_that) {
case _ListRecipesDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListRecipesDto value)?  $default,){
final _that = this;
switch (_that) {
case _ListRecipesDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@FromQuery()@HasMax(80)  String? q, @FromQuery()@HasMax(24)  String? tag, @FromQuery()  String sort)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListRecipesDto() when $default != null:
return $default(_that.q,_that.tag,_that.sort);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@FromQuery()@HasMax(80)  String? q, @FromQuery()@HasMax(24)  String? tag, @FromQuery()  String sort)  $default,) {final _that = this;
switch (_that) {
case _ListRecipesDto():
return $default(_that.q,_that.tag,_that.sort);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@FromQuery()@HasMax(80)  String? q, @FromQuery()@HasMax(24)  String? tag, @FromQuery()  String sort)?  $default,) {final _that = this;
switch (_that) {
case _ListRecipesDto() when $default != null:
return $default(_that.q,_that.tag,_that.sort);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ListRecipesDto implements ListRecipesDto {
  const _ListRecipesDto({@FromQuery()@HasMax(80) this.q, @FromQuery()@HasMax(24) this.tag, @FromQuery() this.sort = 'newest'});
  factory _ListRecipesDto.fromJson(Map<String, dynamic> json) => _$ListRecipesDtoFromJson(json);

/// Words to find in a recipe's title, summary, chef or ingredients.
@override@FromQuery()@HasMax(80) final  String? q;
/// Only recipes with this tag.
@override@FromQuery()@HasMax(24) final  String? tag;
/// A [RecipeSort] name: newest, popular or quickest. (Query parameters
/// are strings, numbers or booleans.)
@override@JsonKey()@FromQuery() final  String sort;

/// Create a copy of ListRecipesDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListRecipesDtoCopyWith<_ListRecipesDto> get copyWith => __$ListRecipesDtoCopyWithImpl<_ListRecipesDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ListRecipesDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListRecipesDto&&(identical(other.q, q) || other.q == q)&&(identical(other.tag, tag) || other.tag == tag)&&(identical(other.sort, sort) || other.sort == sort));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,q,tag,sort);
}

@override
String toString() {
    return 'ListRecipesDto(q: $q, tag: $tag, sort: $sort)';
}


}

/// @nodoc
abstract mixin class _$ListRecipesDtoCopyWith<$Res> implements $ListRecipesDtoCopyWith<$Res> {
  factory _$ListRecipesDtoCopyWith(_ListRecipesDto value, $Res Function(_ListRecipesDto) _then) = __$ListRecipesDtoCopyWithImpl;
@override @useResult
$Res call({
@FromQuery()@HasMax(80) String? q,@FromQuery()@HasMax(24) String? tag,@FromQuery() String sort
});




}
/// @nodoc
class __$ListRecipesDtoCopyWithImpl<$Res>
    implements _$ListRecipesDtoCopyWith<$Res> {
  __$ListRecipesDtoCopyWithImpl(this._self, this._then);

  final _ListRecipesDto _self;
  final $Res Function(_ListRecipesDto) _then;

/// Create a copy of ListRecipesDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? q = freezed,Object? tag = freezed,Object? sort = null,}) {
  return _then(_ListRecipesDto(
q: freezed == q ? _self.q : q // ignore: cast_nullable_to_non_nullable
as String?,tag: freezed == tag ? _self.tag : tag // ignore: cast_nullable_to_non_nullable
as String?,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$RecipeListDto {

 List<RecipeCardDto> get items;/// Every tag in the kitchen with its number of recipes, most used first,
/// whatever the filter.
 List<TagCountDto> get tags;/// Recipes in the kitchen, whatever the filter.
 int get total;
/// Create a copy of RecipeListDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecipeListDtoCopyWith<RecipeListDto> get copyWith => _$RecipeListDtoCopyWithImpl<RecipeListDto>(this as RecipeListDto, _$identity);

  /// Serializes this RecipeListDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RecipeListDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecipeListDto&&const DeepCollectionEquality().equals(other.items, _this.items)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&(identical(other.total, _this.total) || other.total == _this.total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RecipeListDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),const DeepCollectionEquality().hash(_this.tags),_this.total);
}

@override
String toString() {
  final _this = this as RecipeListDto;
  return 'RecipeListDto(items: ${_this.items}, tags: ${_this.tags}, total: ${_this.total})';
}


}

/// @nodoc
abstract mixin class $RecipeListDtoCopyWith<$Res>  {
  factory $RecipeListDtoCopyWith(RecipeListDto value, $Res Function(RecipeListDto) _then) = _$RecipeListDtoCopyWithImpl;
@useResult
$Res call({
 List<RecipeCardDto> items, List<TagCountDto> tags, int total
});




}
/// @nodoc
class _$RecipeListDtoCopyWithImpl<$Res>
    implements $RecipeListDtoCopyWith<$Res> {
  _$RecipeListDtoCopyWithImpl(this._self, this._then);

  final RecipeListDto _self;
  final $Res Function(RecipeListDto) _then;

/// Create a copy of RecipeListDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? tags = null,Object? total = null,}) {
  return _then(RecipeListDto(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<RecipeCardDto>,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<TagCountDto>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [RecipeListDto].
extension RecipeListDtoPatterns on RecipeListDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecipeListDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecipeListDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecipeListDto value)  $default,){
final _that = this;
switch (_that) {
case _RecipeListDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecipeListDto value)?  $default,){
final _that = this;
switch (_that) {
case _RecipeListDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<RecipeCardDto> items,  List<TagCountDto> tags,  int total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecipeListDto() when $default != null:
return $default(_that.items,_that.tags,_that.total);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<RecipeCardDto> items,  List<TagCountDto> tags,  int total)  $default,) {final _that = this;
switch (_that) {
case _RecipeListDto():
return $default(_that.items,_that.tags,_that.total);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<RecipeCardDto> items,  List<TagCountDto> tags,  int total)?  $default,) {final _that = this;
switch (_that) {
case _RecipeListDto() when $default != null:
return $default(_that.items,_that.tags,_that.total);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RecipeListDto implements RecipeListDto {
  const _RecipeListDto({required  List<RecipeCardDto> items, required  List<TagCountDto> tags, required this.total}): _items = items,_tags = tags;
  factory _RecipeListDto.fromJson(Map<String, dynamic> json) => _$RecipeListDtoFromJson(json);

 final  List<RecipeCardDto> _items;
@override List<RecipeCardDto> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

/// Every tag in the kitchen with its number of recipes, most used first,
/// whatever the filter.
 final  List<TagCountDto> _tags;
/// Every tag in the kitchen with its number of recipes, most used first,
/// whatever the filter.
@override List<TagCountDto> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

/// Recipes in the kitchen, whatever the filter.
@override final  int total;

/// Create a copy of RecipeListDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecipeListDtoCopyWith<_RecipeListDto> get copyWith => __$RecipeListDtoCopyWithImpl<_RecipeListDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecipeListDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecipeListDto&&const DeepCollectionEquality().equals(other.items, _items)&&const DeepCollectionEquality().equals(other.tags, _tags)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),const DeepCollectionEquality().hash(_tags),total);
}

@override
String toString() {
    return 'RecipeListDto(items: $items, tags: $tags, total: $total)';
}


}

/// @nodoc
abstract mixin class _$RecipeListDtoCopyWith<$Res> implements $RecipeListDtoCopyWith<$Res> {
  factory _$RecipeListDtoCopyWith(_RecipeListDto value, $Res Function(_RecipeListDto) _then) = __$RecipeListDtoCopyWithImpl;
@override @useResult
$Res call({
 List<RecipeCardDto> items, List<TagCountDto> tags, int total
});




}
/// @nodoc
class __$RecipeListDtoCopyWithImpl<$Res>
    implements _$RecipeListDtoCopyWith<$Res> {
  __$RecipeListDtoCopyWithImpl(this._self, this._then);

  final _RecipeListDto _self;
  final $Res Function(_RecipeListDto) _then;

/// Create a copy of RecipeListDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? tags = null,Object? total = null,}) {
  return _then(_RecipeListDto(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<RecipeCardDto>,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<TagCountDto>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$RecipeIdDto {

@FromPath()@HasMin(1)@HasMax(40) String get id;
/// Create a copy of RecipeIdDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecipeIdDtoCopyWith<RecipeIdDto> get copyWith => _$RecipeIdDtoCopyWithImpl<RecipeIdDto>(this as RecipeIdDto, _$identity);

  /// Serializes this RecipeIdDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RecipeIdDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecipeIdDto&&(identical(other.id, _this.id) || other.id == _this.id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RecipeIdDto;
  return Object.hash(runtimeType,_this.id);
}

@override
String toString() {
  final _this = this as RecipeIdDto;
  return 'RecipeIdDto(id: ${_this.id})';
}


}

/// @nodoc
abstract mixin class $RecipeIdDtoCopyWith<$Res>  {
  factory $RecipeIdDtoCopyWith(RecipeIdDto value, $Res Function(RecipeIdDto) _then) = _$RecipeIdDtoCopyWithImpl;
@useResult
$Res call({
@FromPath()@HasMin(1)@HasMax(40) String id
});




}
/// @nodoc
class _$RecipeIdDtoCopyWithImpl<$Res>
    implements $RecipeIdDtoCopyWith<$Res> {
  _$RecipeIdDtoCopyWithImpl(this._self, this._then);

  final RecipeIdDto _self;
  final $Res Function(RecipeIdDto) _then;

/// Create a copy of RecipeIdDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,}) {
  return _then(RecipeIdDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [RecipeIdDto].
extension RecipeIdDtoPatterns on RecipeIdDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecipeIdDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecipeIdDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecipeIdDto value)  $default,){
final _that = this;
switch (_that) {
case _RecipeIdDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecipeIdDto value)?  $default,){
final _that = this;
switch (_that) {
case _RecipeIdDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@FromPath()@HasMin(1)@HasMax(40)  String id)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecipeIdDto() when $default != null:
return $default(_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@FromPath()@HasMin(1)@HasMax(40)  String id)  $default,) {final _that = this;
switch (_that) {
case _RecipeIdDto():
return $default(_that.id);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@FromPath()@HasMin(1)@HasMax(40)  String id)?  $default,) {final _that = this;
switch (_that) {
case _RecipeIdDto() when $default != null:
return $default(_that.id);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RecipeIdDto implements RecipeIdDto {
  const _RecipeIdDto({@FromPath()@HasMin(1)@HasMax(40) required this.id});
  factory _RecipeIdDto.fromJson(Map<String, dynamic> json) => _$RecipeIdDtoFromJson(json);

@override@FromPath()@HasMin(1)@HasMax(40) final  String id;

/// Create a copy of RecipeIdDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecipeIdDtoCopyWith<_RecipeIdDto> get copyWith => __$RecipeIdDtoCopyWithImpl<_RecipeIdDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecipeIdDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecipeIdDto&&(identical(other.id, id) || other.id == id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'RecipeIdDto(id: $id)';
}


}

/// @nodoc
abstract mixin class _$RecipeIdDtoCopyWith<$Res> implements $RecipeIdDtoCopyWith<$Res> {
  factory _$RecipeIdDtoCopyWith(_RecipeIdDto value, $Res Function(_RecipeIdDto) _then) = __$RecipeIdDtoCopyWithImpl;
@override @useResult
$Res call({
@FromPath()@HasMin(1)@HasMax(40) String id
});




}
/// @nodoc
class __$RecipeIdDtoCopyWithImpl<$Res>
    implements _$RecipeIdDtoCopyWith<$Res> {
  __$RecipeIdDtoCopyWithImpl(this._self, this._then);

  final _RecipeIdDto _self;
  final $Res Function(_RecipeIdDto) _then;

/// Create a copy of RecipeIdDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_RecipeIdDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$CreateRecipeDto {

@HasMin(3)@HasMax(80) String get title;@HasMax(200) String get summary;@HasMin(2)@HasMax(40) String get chef;@HasMin(1)@HasMax(16) String get emoji;@HasMin(1)@HasMax(600) int get minutes;@HasMin(1)@HasMax(24) int get servings; List<String> get tags; List<IngredientDto> get ingredients; List<String> get steps;
/// Create a copy of CreateRecipeDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateRecipeDtoCopyWith<CreateRecipeDto> get copyWith => _$CreateRecipeDtoCopyWithImpl<CreateRecipeDto>(this as CreateRecipeDto, _$identity);

  /// Serializes this CreateRecipeDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CreateRecipeDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateRecipeDto&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.summary, _this.summary) || other.summary == _this.summary)&&(identical(other.chef, _this.chef) || other.chef == _this.chef)&&(identical(other.emoji, _this.emoji) || other.emoji == _this.emoji)&&(identical(other.minutes, _this.minutes) || other.minutes == _this.minutes)&&(identical(other.servings, _this.servings) || other.servings == _this.servings)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&const DeepCollectionEquality().equals(other.ingredients, _this.ingredients)&&const DeepCollectionEquality().equals(other.steps, _this.steps));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CreateRecipeDto;
  return Object.hash(runtimeType,_this.title,_this.summary,_this.chef,_this.emoji,_this.minutes,_this.servings,const DeepCollectionEquality().hash(_this.tags),const DeepCollectionEquality().hash(_this.ingredients),const DeepCollectionEquality().hash(_this.steps));
}

@override
String toString() {
  final _this = this as CreateRecipeDto;
  return 'CreateRecipeDto(title: ${_this.title}, summary: ${_this.summary}, chef: ${_this.chef}, emoji: ${_this.emoji}, minutes: ${_this.minutes}, servings: ${_this.servings}, tags: ${_this.tags}, ingredients: ${_this.ingredients}, steps: ${_this.steps})';
}


}

/// @nodoc
abstract mixin class $CreateRecipeDtoCopyWith<$Res>  {
  factory $CreateRecipeDtoCopyWith(CreateRecipeDto value, $Res Function(CreateRecipeDto) _then) = _$CreateRecipeDtoCopyWithImpl;
@useResult
$Res call({
@HasMin(3)@HasMax(80) String title,@HasMax(200) String summary,@HasMin(2)@HasMax(40) String chef,@HasMin(1)@HasMax(16) String emoji,@HasMin(1)@HasMax(600) int minutes,@HasMin(1)@HasMax(24) int servings, List<String> tags, List<IngredientDto> ingredients, List<String> steps
});




}
/// @nodoc
class _$CreateRecipeDtoCopyWithImpl<$Res>
    implements $CreateRecipeDtoCopyWith<$Res> {
  _$CreateRecipeDtoCopyWithImpl(this._self, this._then);

  final CreateRecipeDto _self;
  final $Res Function(CreateRecipeDto) _then;

/// Create a copy of CreateRecipeDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? summary = null,Object? chef = null,Object? emoji = null,Object? minutes = null,Object? servings = null,Object? tags = null,Object? ingredients = null,Object? steps = null,}) {
  return _then(CreateRecipeDto(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,chef: null == chef ? _self.chef : chef // ignore: cast_nullable_to_non_nullable
as String,emoji: null == emoji ? _self.emoji : emoji // ignore: cast_nullable_to_non_nullable
as String,minutes: null == minutes ? _self.minutes : minutes // ignore: cast_nullable_to_non_nullable
as int,servings: null == servings ? _self.servings : servings // ignore: cast_nullable_to_non_nullable
as int,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,ingredients: null == ingredients ? _self.ingredients : ingredients // ignore: cast_nullable_to_non_nullable
as List<IngredientDto>,steps: null == steps ? _self.steps : steps // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateRecipeDto].
extension CreateRecipeDtoPatterns on CreateRecipeDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateRecipeDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateRecipeDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateRecipeDto value)  $default,){
final _that = this;
switch (_that) {
case _CreateRecipeDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateRecipeDto value)?  $default,){
final _that = this;
switch (_that) {
case _CreateRecipeDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@HasMin(3)@HasMax(80)  String title, @HasMax(200)  String summary, @HasMin(2)@HasMax(40)  String chef, @HasMin(1)@HasMax(16)  String emoji, @HasMin(1)@HasMax(600)  int minutes, @HasMin(1)@HasMax(24)  int servings,  List<String> tags,  List<IngredientDto> ingredients,  List<String> steps)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateRecipeDto() when $default != null:
return $default(_that.title,_that.summary,_that.chef,_that.emoji,_that.minutes,_that.servings,_that.tags,_that.ingredients,_that.steps);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@HasMin(3)@HasMax(80)  String title, @HasMax(200)  String summary, @HasMin(2)@HasMax(40)  String chef, @HasMin(1)@HasMax(16)  String emoji, @HasMin(1)@HasMax(600)  int minutes, @HasMin(1)@HasMax(24)  int servings,  List<String> tags,  List<IngredientDto> ingredients,  List<String> steps)  $default,) {final _that = this;
switch (_that) {
case _CreateRecipeDto():
return $default(_that.title,_that.summary,_that.chef,_that.emoji,_that.minutes,_that.servings,_that.tags,_that.ingredients,_that.steps);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@HasMin(3)@HasMax(80)  String title, @HasMax(200)  String summary, @HasMin(2)@HasMax(40)  String chef, @HasMin(1)@HasMax(16)  String emoji, @HasMin(1)@HasMax(600)  int minutes, @HasMin(1)@HasMax(24)  int servings,  List<String> tags,  List<IngredientDto> ingredients,  List<String> steps)?  $default,) {final _that = this;
switch (_that) {
case _CreateRecipeDto() when $default != null:
return $default(_that.title,_that.summary,_that.chef,_that.emoji,_that.minutes,_that.servings,_that.tags,_that.ingredients,_that.steps);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateRecipeDto implements CreateRecipeDto {
  const _CreateRecipeDto({@HasMin(3)@HasMax(80) required this.title, @HasMax(200) this.summary = '', @HasMin(2)@HasMax(40) required this.chef, @HasMin(1)@HasMax(16) required this.emoji, @HasMin(1)@HasMax(600) required this.minutes, @HasMin(1)@HasMax(24) required this.servings,  List<String> tags = const <String>[], required  List<IngredientDto> ingredients, required  List<String> steps}): _tags = tags,_ingredients = ingredients,_steps = steps;
  factory _CreateRecipeDto.fromJson(Map<String, dynamic> json) => _$CreateRecipeDtoFromJson(json);

@override@HasMin(3)@HasMax(80) final  String title;
@override@JsonKey()@HasMax(200) final  String summary;
@override@HasMin(2)@HasMax(40) final  String chef;
@override@HasMin(1)@HasMax(16) final  String emoji;
@override@HasMin(1)@HasMax(600) final  int minutes;
@override@HasMin(1)@HasMax(24) final  int servings;
 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

 final  List<IngredientDto> _ingredients;
@override List<IngredientDto> get ingredients {
  if (_ingredients is EqualUnmodifiableListView) return _ingredients;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ingredients);
}

 final  List<String> _steps;
@override List<String> get steps {
  if (_steps is EqualUnmodifiableListView) return _steps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_steps);
}


/// Create a copy of CreateRecipeDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateRecipeDtoCopyWith<_CreateRecipeDto> get copyWith => __$CreateRecipeDtoCopyWithImpl<_CreateRecipeDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateRecipeDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateRecipeDto&&(identical(other.title, title) || other.title == title)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.chef, chef) || other.chef == chef)&&(identical(other.emoji, emoji) || other.emoji == emoji)&&(identical(other.minutes, minutes) || other.minutes == minutes)&&(identical(other.servings, servings) || other.servings == servings)&&const DeepCollectionEquality().equals(other.tags, _tags)&&const DeepCollectionEquality().equals(other.ingredients, _ingredients)&&const DeepCollectionEquality().equals(other.steps, _steps));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,title,summary,chef,emoji,minutes,servings,const DeepCollectionEquality().hash(_tags),const DeepCollectionEquality().hash(_ingredients),const DeepCollectionEquality().hash(_steps));
}

@override
String toString() {
    return 'CreateRecipeDto(title: $title, summary: $summary, chef: $chef, emoji: $emoji, minutes: $minutes, servings: $servings, tags: $tags, ingredients: $ingredients, steps: $steps)';
}


}

/// @nodoc
abstract mixin class _$CreateRecipeDtoCopyWith<$Res> implements $CreateRecipeDtoCopyWith<$Res> {
  factory _$CreateRecipeDtoCopyWith(_CreateRecipeDto value, $Res Function(_CreateRecipeDto) _then) = __$CreateRecipeDtoCopyWithImpl;
@override @useResult
$Res call({
@HasMin(3)@HasMax(80) String title,@HasMax(200) String summary,@HasMin(2)@HasMax(40) String chef,@HasMin(1)@HasMax(16) String emoji,@HasMin(1)@HasMax(600) int minutes,@HasMin(1)@HasMax(24) int servings, List<String> tags, List<IngredientDto> ingredients, List<String> steps
});




}
/// @nodoc
class __$CreateRecipeDtoCopyWithImpl<$Res>
    implements _$CreateRecipeDtoCopyWith<$Res> {
  __$CreateRecipeDtoCopyWithImpl(this._self, this._then);

  final _CreateRecipeDto _self;
  final $Res Function(_CreateRecipeDto) _then;

/// Create a copy of CreateRecipeDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? summary = null,Object? chef = null,Object? emoji = null,Object? minutes = null,Object? servings = null,Object? tags = null,Object? ingredients = null,Object? steps = null,}) {
  return _then(_CreateRecipeDto(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,chef: null == chef ? _self.chef : chef // ignore: cast_nullable_to_non_nullable
as String,emoji: null == emoji ? _self.emoji : emoji // ignore: cast_nullable_to_non_nullable
as String,minutes: null == minutes ? _self.minutes : minutes // ignore: cast_nullable_to_non_nullable
as int,servings: null == servings ? _self.servings : servings // ignore: cast_nullable_to_non_nullable
as int,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,ingredients: null == ingredients ? _self._ingredients : ingredients // ignore: cast_nullable_to_non_nullable
as List<IngredientDto>,steps: null == steps ? _self._steps : steps // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$LikeResultDto {

 String get id; int get likes;
/// Create a copy of LikeResultDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LikeResultDtoCopyWith<LikeResultDto> get copyWith => _$LikeResultDtoCopyWithImpl<LikeResultDto>(this as LikeResultDto, _$identity);

  /// Serializes this LikeResultDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LikeResultDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LikeResultDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.likes, _this.likes) || other.likes == _this.likes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LikeResultDto;
  return Object.hash(runtimeType,_this.id,_this.likes);
}

@override
String toString() {
  final _this = this as LikeResultDto;
  return 'LikeResultDto(id: ${_this.id}, likes: ${_this.likes})';
}


}

/// @nodoc
abstract mixin class $LikeResultDtoCopyWith<$Res>  {
  factory $LikeResultDtoCopyWith(LikeResultDto value, $Res Function(LikeResultDto) _then) = _$LikeResultDtoCopyWithImpl;
@useResult
$Res call({
 String id, int likes
});




}
/// @nodoc
class _$LikeResultDtoCopyWithImpl<$Res>
    implements $LikeResultDtoCopyWith<$Res> {
  _$LikeResultDtoCopyWithImpl(this._self, this._then);

  final LikeResultDto _self;
  final $Res Function(LikeResultDto) _then;

/// Create a copy of LikeResultDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? likes = null,}) {
  return _then(LikeResultDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,likes: null == likes ? _self.likes : likes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [LikeResultDto].
extension LikeResultDtoPatterns on LikeResultDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LikeResultDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LikeResultDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LikeResultDto value)  $default,){
final _that = this;
switch (_that) {
case _LikeResultDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LikeResultDto value)?  $default,){
final _that = this;
switch (_that) {
case _LikeResultDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  int likes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LikeResultDto() when $default != null:
return $default(_that.id,_that.likes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  int likes)  $default,) {final _that = this;
switch (_that) {
case _LikeResultDto():
return $default(_that.id,_that.likes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  int likes)?  $default,) {final _that = this;
switch (_that) {
case _LikeResultDto() when $default != null:
return $default(_that.id,_that.likes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LikeResultDto implements LikeResultDto {
  const _LikeResultDto({required this.id, required this.likes});
  factory _LikeResultDto.fromJson(Map<String, dynamic> json) => _$LikeResultDtoFromJson(json);

@override final  String id;
@override final  int likes;

/// Create a copy of LikeResultDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LikeResultDtoCopyWith<_LikeResultDto> get copyWith => __$LikeResultDtoCopyWithImpl<_LikeResultDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LikeResultDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LikeResultDto&&(identical(other.id, id) || other.id == id)&&(identical(other.likes, likes) || other.likes == likes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,likes);
}

@override
String toString() {
    return 'LikeResultDto(id: $id, likes: $likes)';
}


}

/// @nodoc
abstract mixin class _$LikeResultDtoCopyWith<$Res> implements $LikeResultDtoCopyWith<$Res> {
  factory _$LikeResultDtoCopyWith(_LikeResultDto value, $Res Function(_LikeResultDto) _then) = __$LikeResultDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, int likes
});




}
/// @nodoc
class __$LikeResultDtoCopyWithImpl<$Res>
    implements _$LikeResultDtoCopyWith<$Res> {
  __$LikeResultDtoCopyWithImpl(this._self, this._then);

  final _LikeResultDto _self;
  final $Res Function(_LikeResultDto) _then;

/// Create a copy of LikeResultDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? likes = null,}) {
  return _then(_LikeResultDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,likes: null == likes ? _self.likes : likes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
