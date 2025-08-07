// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quizz_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$QuizzState {

 List<String> get questionsId; List<List<int>> get answers; List<List<int>> get selectedAnswers; double get score; int get currentQuestionIndex; bool get isFinished;
/// Create a copy of QuizzState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuizzStateCopyWith<QuizzState> get copyWith => _$QuizzStateCopyWithImpl<QuizzState>(this as QuizzState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuizzState&&const DeepCollectionEquality().equals(other.questionsId, questionsId)&&const DeepCollectionEquality().equals(other.answers, answers)&&const DeepCollectionEquality().equals(other.selectedAnswers, selectedAnswers)&&(identical(other.score, score) || other.score == score)&&(identical(other.currentQuestionIndex, currentQuestionIndex) || other.currentQuestionIndex == currentQuestionIndex)&&(identical(other.isFinished, isFinished) || other.isFinished == isFinished));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(questionsId),const DeepCollectionEquality().hash(answers),const DeepCollectionEquality().hash(selectedAnswers),score,currentQuestionIndex,isFinished);

@override
String toString() {
  return 'QuizzState(questionsId: $questionsId, answers: $answers, selectedAnswers: $selectedAnswers, score: $score, currentQuestionIndex: $currentQuestionIndex, isFinished: $isFinished)';
}


}

/// @nodoc
abstract mixin class $QuizzStateCopyWith<$Res>  {
  factory $QuizzStateCopyWith(QuizzState value, $Res Function(QuizzState) _then) = _$QuizzStateCopyWithImpl;
@useResult
$Res call({
 List<String> questionsId, List<List<int>> answers, List<List<int>> selectedAnswers, double score, int currentQuestionIndex, bool isFinished
});




}
/// @nodoc
class _$QuizzStateCopyWithImpl<$Res>
    implements $QuizzStateCopyWith<$Res> {
  _$QuizzStateCopyWithImpl(this._self, this._then);

  final QuizzState _self;
  final $Res Function(QuizzState) _then;

/// Create a copy of QuizzState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? questionsId = null,Object? answers = null,Object? selectedAnswers = null,Object? score = null,Object? currentQuestionIndex = null,Object? isFinished = null,}) {
  return _then(_self.copyWith(
questionsId: null == questionsId ? _self.questionsId : questionsId // ignore: cast_nullable_to_non_nullable
as List<String>,answers: null == answers ? _self.answers : answers // ignore: cast_nullable_to_non_nullable
as List<List<int>>,selectedAnswers: null == selectedAnswers ? _self.selectedAnswers : selectedAnswers // ignore: cast_nullable_to_non_nullable
as List<List<int>>,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double,currentQuestionIndex: null == currentQuestionIndex ? _self.currentQuestionIndex : currentQuestionIndex // ignore: cast_nullable_to_non_nullable
as int,isFinished: null == isFinished ? _self.isFinished : isFinished // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [QuizzState].
extension QuizzStatePatterns on QuizzState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuizzState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuizzState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuizzState value)  $default,){
final _that = this;
switch (_that) {
case _QuizzState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuizzState value)?  $default,){
final _that = this;
switch (_that) {
case _QuizzState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> questionsId,  List<List<int>> answers,  List<List<int>> selectedAnswers,  double score,  int currentQuestionIndex,  bool isFinished)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuizzState() when $default != null:
return $default(_that.questionsId,_that.answers,_that.selectedAnswers,_that.score,_that.currentQuestionIndex,_that.isFinished);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> questionsId,  List<List<int>> answers,  List<List<int>> selectedAnswers,  double score,  int currentQuestionIndex,  bool isFinished)  $default,) {final _that = this;
switch (_that) {
case _QuizzState():
return $default(_that.questionsId,_that.answers,_that.selectedAnswers,_that.score,_that.currentQuestionIndex,_that.isFinished);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> questionsId,  List<List<int>> answers,  List<List<int>> selectedAnswers,  double score,  int currentQuestionIndex,  bool isFinished)?  $default,) {final _that = this;
switch (_that) {
case _QuizzState() when $default != null:
return $default(_that.questionsId,_that.answers,_that.selectedAnswers,_that.score,_that.currentQuestionIndex,_that.isFinished);case _:
  return null;

}
}

}

/// @nodoc


class _QuizzState implements QuizzState {
  const _QuizzState({required final  List<String> questionsId, required final  List<List<int>> answers, required final  List<List<int>> selectedAnswers, this.score = 0, this.currentQuestionIndex = 0, this.isFinished = false}): _questionsId = questionsId,_answers = answers,_selectedAnswers = selectedAnswers;
  

 final  List<String> _questionsId;
@override List<String> get questionsId {
  if (_questionsId is EqualUnmodifiableListView) return _questionsId;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_questionsId);
}

 final  List<List<int>> _answers;
@override List<List<int>> get answers {
  if (_answers is EqualUnmodifiableListView) return _answers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_answers);
}

 final  List<List<int>> _selectedAnswers;
@override List<List<int>> get selectedAnswers {
  if (_selectedAnswers is EqualUnmodifiableListView) return _selectedAnswers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_selectedAnswers);
}

@override@JsonKey() final  double score;
@override@JsonKey() final  int currentQuestionIndex;
@override@JsonKey() final  bool isFinished;

/// Create a copy of QuizzState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuizzStateCopyWith<_QuizzState> get copyWith => __$QuizzStateCopyWithImpl<_QuizzState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuizzState&&const DeepCollectionEquality().equals(other._questionsId, _questionsId)&&const DeepCollectionEquality().equals(other._answers, _answers)&&const DeepCollectionEquality().equals(other._selectedAnswers, _selectedAnswers)&&(identical(other.score, score) || other.score == score)&&(identical(other.currentQuestionIndex, currentQuestionIndex) || other.currentQuestionIndex == currentQuestionIndex)&&(identical(other.isFinished, isFinished) || other.isFinished == isFinished));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_questionsId),const DeepCollectionEquality().hash(_answers),const DeepCollectionEquality().hash(_selectedAnswers),score,currentQuestionIndex,isFinished);

@override
String toString() {
  return 'QuizzState(questionsId: $questionsId, answers: $answers, selectedAnswers: $selectedAnswers, score: $score, currentQuestionIndex: $currentQuestionIndex, isFinished: $isFinished)';
}


}

/// @nodoc
abstract mixin class _$QuizzStateCopyWith<$Res> implements $QuizzStateCopyWith<$Res> {
  factory _$QuizzStateCopyWith(_QuizzState value, $Res Function(_QuizzState) _then) = __$QuizzStateCopyWithImpl;
@override @useResult
$Res call({
 List<String> questionsId, List<List<int>> answers, List<List<int>> selectedAnswers, double score, int currentQuestionIndex, bool isFinished
});




}
/// @nodoc
class __$QuizzStateCopyWithImpl<$Res>
    implements _$QuizzStateCopyWith<$Res> {
  __$QuizzStateCopyWithImpl(this._self, this._then);

  final _QuizzState _self;
  final $Res Function(_QuizzState) _then;

/// Create a copy of QuizzState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? questionsId = null,Object? answers = null,Object? selectedAnswers = null,Object? score = null,Object? currentQuestionIndex = null,Object? isFinished = null,}) {
  return _then(_QuizzState(
questionsId: null == questionsId ? _self._questionsId : questionsId // ignore: cast_nullable_to_non_nullable
as List<String>,answers: null == answers ? _self._answers : answers // ignore: cast_nullable_to_non_nullable
as List<List<int>>,selectedAnswers: null == selectedAnswers ? _self._selectedAnswers : selectedAnswers // ignore: cast_nullable_to_non_nullable
as List<List<int>>,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double,currentQuestionIndex: null == currentQuestionIndex ? _self.currentQuestionIndex : currentQuestionIndex // ignore: cast_nullable_to_non_nullable
as int,isFinished: null == isFinished ? _self.isFinished : isFinished // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
