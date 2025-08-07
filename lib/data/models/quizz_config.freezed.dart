// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quizz_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$QuizzConfig {

 List<String> get chaptersId; bool get isExamMode; bool get isRandomOrder; bool get isRandomAnswers; int? get questionCount;
/// Create a copy of QuizzConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuizzConfigCopyWith<QuizzConfig> get copyWith => _$QuizzConfigCopyWithImpl<QuizzConfig>(this as QuizzConfig, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuizzConfig&&const DeepCollectionEquality().equals(other.chaptersId, chaptersId)&&(identical(other.isExamMode, isExamMode) || other.isExamMode == isExamMode)&&(identical(other.isRandomOrder, isRandomOrder) || other.isRandomOrder == isRandomOrder)&&(identical(other.isRandomAnswers, isRandomAnswers) || other.isRandomAnswers == isRandomAnswers)&&(identical(other.questionCount, questionCount) || other.questionCount == questionCount));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(chaptersId),isExamMode,isRandomOrder,isRandomAnswers,questionCount);

@override
String toString() {
  return 'QuizzConfig(chaptersId: $chaptersId, isExamMode: $isExamMode, isRandomOrder: $isRandomOrder, isRandomAnswers: $isRandomAnswers, questionCount: $questionCount)';
}


}

/// @nodoc
abstract mixin class $QuizzConfigCopyWith<$Res>  {
  factory $QuizzConfigCopyWith(QuizzConfig value, $Res Function(QuizzConfig) _then) = _$QuizzConfigCopyWithImpl;
@useResult
$Res call({
 List<String> chaptersId, bool isExamMode, bool isRandomOrder, bool isRandomAnswers, int? questionCount
});




}
/// @nodoc
class _$QuizzConfigCopyWithImpl<$Res>
    implements $QuizzConfigCopyWith<$Res> {
  _$QuizzConfigCopyWithImpl(this._self, this._then);

  final QuizzConfig _self;
  final $Res Function(QuizzConfig) _then;

/// Create a copy of QuizzConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? chaptersId = null,Object? isExamMode = null,Object? isRandomOrder = null,Object? isRandomAnswers = null,Object? questionCount = freezed,}) {
  return _then(_self.copyWith(
chaptersId: null == chaptersId ? _self.chaptersId : chaptersId // ignore: cast_nullable_to_non_nullable
as List<String>,isExamMode: null == isExamMode ? _self.isExamMode : isExamMode // ignore: cast_nullable_to_non_nullable
as bool,isRandomOrder: null == isRandomOrder ? _self.isRandomOrder : isRandomOrder // ignore: cast_nullable_to_non_nullable
as bool,isRandomAnswers: null == isRandomAnswers ? _self.isRandomAnswers : isRandomAnswers // ignore: cast_nullable_to_non_nullable
as bool,questionCount: freezed == questionCount ? _self.questionCount : questionCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [QuizzConfig].
extension QuizzConfigPatterns on QuizzConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuizzConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuizzConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuizzConfig value)  $default,){
final _that = this;
switch (_that) {
case _QuizzConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuizzConfig value)?  $default,){
final _that = this;
switch (_that) {
case _QuizzConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> chaptersId,  bool isExamMode,  bool isRandomOrder,  bool isRandomAnswers,  int? questionCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuizzConfig() when $default != null:
return $default(_that.chaptersId,_that.isExamMode,_that.isRandomOrder,_that.isRandomAnswers,_that.questionCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> chaptersId,  bool isExamMode,  bool isRandomOrder,  bool isRandomAnswers,  int? questionCount)  $default,) {final _that = this;
switch (_that) {
case _QuizzConfig():
return $default(_that.chaptersId,_that.isExamMode,_that.isRandomOrder,_that.isRandomAnswers,_that.questionCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> chaptersId,  bool isExamMode,  bool isRandomOrder,  bool isRandomAnswers,  int? questionCount)?  $default,) {final _that = this;
switch (_that) {
case _QuizzConfig() when $default != null:
return $default(_that.chaptersId,_that.isExamMode,_that.isRandomOrder,_that.isRandomAnswers,_that.questionCount);case _:
  return null;

}
}

}

/// @nodoc


class _QuizzConfig implements QuizzConfig {
  const _QuizzConfig({required final  List<String> chaptersId, required this.isExamMode, required this.isRandomOrder, required this.isRandomAnswers, this.questionCount = null}): _chaptersId = chaptersId;
  

 final  List<String> _chaptersId;
@override List<String> get chaptersId {
  if (_chaptersId is EqualUnmodifiableListView) return _chaptersId;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_chaptersId);
}

@override final  bool isExamMode;
@override final  bool isRandomOrder;
@override final  bool isRandomAnswers;
@override@JsonKey() final  int? questionCount;

/// Create a copy of QuizzConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuizzConfigCopyWith<_QuizzConfig> get copyWith => __$QuizzConfigCopyWithImpl<_QuizzConfig>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuizzConfig&&const DeepCollectionEquality().equals(other._chaptersId, _chaptersId)&&(identical(other.isExamMode, isExamMode) || other.isExamMode == isExamMode)&&(identical(other.isRandomOrder, isRandomOrder) || other.isRandomOrder == isRandomOrder)&&(identical(other.isRandomAnswers, isRandomAnswers) || other.isRandomAnswers == isRandomAnswers)&&(identical(other.questionCount, questionCount) || other.questionCount == questionCount));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_chaptersId),isExamMode,isRandomOrder,isRandomAnswers,questionCount);

@override
String toString() {
  return 'QuizzConfig(chaptersId: $chaptersId, isExamMode: $isExamMode, isRandomOrder: $isRandomOrder, isRandomAnswers: $isRandomAnswers, questionCount: $questionCount)';
}


}

/// @nodoc
abstract mixin class _$QuizzConfigCopyWith<$Res> implements $QuizzConfigCopyWith<$Res> {
  factory _$QuizzConfigCopyWith(_QuizzConfig value, $Res Function(_QuizzConfig) _then) = __$QuizzConfigCopyWithImpl;
@override @useResult
$Res call({
 List<String> chaptersId, bool isExamMode, bool isRandomOrder, bool isRandomAnswers, int? questionCount
});




}
/// @nodoc
class __$QuizzConfigCopyWithImpl<$Res>
    implements _$QuizzConfigCopyWith<$Res> {
  __$QuizzConfigCopyWithImpl(this._self, this._then);

  final _QuizzConfig _self;
  final $Res Function(_QuizzConfig) _then;

/// Create a copy of QuizzConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? chaptersId = null,Object? isExamMode = null,Object? isRandomOrder = null,Object? isRandomAnswers = null,Object? questionCount = freezed,}) {
  return _then(_QuizzConfig(
chaptersId: null == chaptersId ? _self._chaptersId : chaptersId // ignore: cast_nullable_to_non_nullable
as List<String>,isExamMode: null == isExamMode ? _self.isExamMode : isExamMode // ignore: cast_nullable_to_non_nullable
as bool,isRandomOrder: null == isRandomOrder ? _self.isRandomOrder : isRandomOrder // ignore: cast_nullable_to_non_nullable
as bool,isRandomAnswers: null == isRandomAnswers ? _self.isRandomAnswers : isRandomAnswers // ignore: cast_nullable_to_non_nullable
as bool,questionCount: freezed == questionCount ? _self.questionCount : questionCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
