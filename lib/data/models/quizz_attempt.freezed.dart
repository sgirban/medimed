// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quizz_attempt.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QuizzAttempt {

 String get id; String get userId; String get quizId; String get startedAt; DateTime? get completedAt; List<String> get answers;
/// Create a copy of QuizzAttempt
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuizzAttemptCopyWith<QuizzAttempt> get copyWith => _$QuizzAttemptCopyWithImpl<QuizzAttempt>(this as QuizzAttempt, _$identity);

  /// Serializes this QuizzAttempt to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuizzAttempt&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.quizId, quizId) || other.quizId == quizId)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt)&&const DeepCollectionEquality().equals(other.answers, answers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,quizId,startedAt,completedAt,const DeepCollectionEquality().hash(answers));

@override
String toString() {
  return 'QuizzAttempt(id: $id, userId: $userId, quizId: $quizId, startedAt: $startedAt, completedAt: $completedAt, answers: $answers)';
}


}

/// @nodoc
abstract mixin class $QuizzAttemptCopyWith<$Res>  {
  factory $QuizzAttemptCopyWith(QuizzAttempt value, $Res Function(QuizzAttempt) _then) = _$QuizzAttemptCopyWithImpl;
@useResult
$Res call({
 String id, String userId, String quizId, String startedAt, DateTime? completedAt, List<String> answers
});




}
/// @nodoc
class _$QuizzAttemptCopyWithImpl<$Res>
    implements $QuizzAttemptCopyWith<$Res> {
  _$QuizzAttemptCopyWithImpl(this._self, this._then);

  final QuizzAttempt _self;
  final $Res Function(QuizzAttempt) _then;

/// Create a copy of QuizzAttempt
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? quizId = null,Object? startedAt = null,Object? completedAt = freezed,Object? answers = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,quizId: null == quizId ? _self.quizId : quizId // ignore: cast_nullable_to_non_nullable
as String,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as String,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,answers: null == answers ? _self.answers : answers // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [QuizzAttempt].
extension QuizzAttemptPatterns on QuizzAttempt {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuizzAttempt value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuizzAttempt() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuizzAttempt value)  $default,){
final _that = this;
switch (_that) {
case _QuizzAttempt():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuizzAttempt value)?  $default,){
final _that = this;
switch (_that) {
case _QuizzAttempt() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String userId,  String quizId,  String startedAt,  DateTime? completedAt,  List<String> answers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuizzAttempt() when $default != null:
return $default(_that.id,_that.userId,_that.quizId,_that.startedAt,_that.completedAt,_that.answers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String userId,  String quizId,  String startedAt,  DateTime? completedAt,  List<String> answers)  $default,) {final _that = this;
switch (_that) {
case _QuizzAttempt():
return $default(_that.id,_that.userId,_that.quizId,_that.startedAt,_that.completedAt,_that.answers);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String userId,  String quizId,  String startedAt,  DateTime? completedAt,  List<String> answers)?  $default,) {final _that = this;
switch (_that) {
case _QuizzAttempt() when $default != null:
return $default(_that.id,_that.userId,_that.quizId,_that.startedAt,_that.completedAt,_that.answers);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _QuizzAttempt implements QuizzAttempt {
  const _QuizzAttempt({required this.id, required this.userId, required this.quizId, required this.startedAt, required this.completedAt, required final  List<String> answers}): _answers = answers;
  factory _QuizzAttempt.fromJson(Map<String, dynamic> json) => _$QuizzAttemptFromJson(json);

@override final  String id;
@override final  String userId;
@override final  String quizId;
@override final  String startedAt;
@override final  DateTime? completedAt;
 final  List<String> _answers;
@override List<String> get answers {
  if (_answers is EqualUnmodifiableListView) return _answers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_answers);
}


/// Create a copy of QuizzAttempt
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuizzAttemptCopyWith<_QuizzAttempt> get copyWith => __$QuizzAttemptCopyWithImpl<_QuizzAttempt>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuizzAttemptToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuizzAttempt&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.quizId, quizId) || other.quizId == quizId)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt)&&const DeepCollectionEquality().equals(other._answers, _answers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,quizId,startedAt,completedAt,const DeepCollectionEquality().hash(_answers));

@override
String toString() {
  return 'QuizzAttempt(id: $id, userId: $userId, quizId: $quizId, startedAt: $startedAt, completedAt: $completedAt, answers: $answers)';
}


}

/// @nodoc
abstract mixin class _$QuizzAttemptCopyWith<$Res> implements $QuizzAttemptCopyWith<$Res> {
  factory _$QuizzAttemptCopyWith(_QuizzAttempt value, $Res Function(_QuizzAttempt) _then) = __$QuizzAttemptCopyWithImpl;
@override @useResult
$Res call({
 String id, String userId, String quizId, String startedAt, DateTime? completedAt, List<String> answers
});




}
/// @nodoc
class __$QuizzAttemptCopyWithImpl<$Res>
    implements _$QuizzAttemptCopyWith<$Res> {
  __$QuizzAttemptCopyWithImpl(this._self, this._then);

  final _QuizzAttempt _self;
  final $Res Function(_QuizzAttempt) _then;

/// Create a copy of QuizzAttempt
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? quizId = null,Object? startedAt = null,Object? completedAt = freezed,Object? answers = null,}) {
  return _then(_QuizzAttempt(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,quizId: null == quizId ? _self.quizId : quizId // ignore: cast_nullable_to_non_nullable
as String,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as String,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,answers: null == answers ? _self._answers : answers // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
