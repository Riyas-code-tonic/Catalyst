// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quests_progress.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QuestProgress {

 String get id; String get userId; String get questId; String get status;// 'not_started', 'in_progress', 'completed'
 int get xpEarned; DateTime? get completedAt;
/// Create a copy of QuestProgress
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuestProgressCopyWith<QuestProgress> get copyWith => _$QuestProgressCopyWithImpl<QuestProgress>(this as QuestProgress, _$identity);

  /// Serializes this QuestProgress to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuestProgress&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.questId, questId) || other.questId == questId)&&(identical(other.status, status) || other.status == status)&&(identical(other.xpEarned, xpEarned) || other.xpEarned == xpEarned)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,questId,status,xpEarned,completedAt);

@override
String toString() {
  return 'QuestProgress(id: $id, userId: $userId, questId: $questId, status: $status, xpEarned: $xpEarned, completedAt: $completedAt)';
}


}

/// @nodoc
abstract mixin class $QuestProgressCopyWith<$Res>  {
  factory $QuestProgressCopyWith(QuestProgress value, $Res Function(QuestProgress) _then) = _$QuestProgressCopyWithImpl;
@useResult
$Res call({
 String id, String userId, String questId, String status, int xpEarned, DateTime? completedAt
});




}
/// @nodoc
class _$QuestProgressCopyWithImpl<$Res>
    implements $QuestProgressCopyWith<$Res> {
  _$QuestProgressCopyWithImpl(this._self, this._then);

  final QuestProgress _self;
  final $Res Function(QuestProgress) _then;

/// Create a copy of QuestProgress
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? questId = null,Object? status = null,Object? xpEarned = null,Object? completedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,questId: null == questId ? _self.questId : questId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,xpEarned: null == xpEarned ? _self.xpEarned : xpEarned // ignore: cast_nullable_to_non_nullable
as int,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [QuestProgress].
extension QuestProgressPatterns on QuestProgress {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuestProgress value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuestProgress() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuestProgress value)  $default,){
final _that = this;
switch (_that) {
case _QuestProgress():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuestProgress value)?  $default,){
final _that = this;
switch (_that) {
case _QuestProgress() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String userId,  String questId,  String status,  int xpEarned,  DateTime? completedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuestProgress() when $default != null:
return $default(_that.id,_that.userId,_that.questId,_that.status,_that.xpEarned,_that.completedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String userId,  String questId,  String status,  int xpEarned,  DateTime? completedAt)  $default,) {final _that = this;
switch (_that) {
case _QuestProgress():
return $default(_that.id,_that.userId,_that.questId,_that.status,_that.xpEarned,_that.completedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String userId,  String questId,  String status,  int xpEarned,  DateTime? completedAt)?  $default,) {final _that = this;
switch (_that) {
case _QuestProgress() when $default != null:
return $default(_that.id,_that.userId,_that.questId,_that.status,_that.xpEarned,_that.completedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _QuestProgress implements QuestProgress {
  const _QuestProgress({required this.id, required this.userId, required this.questId, this.status = 'not_started', this.xpEarned = 0, this.completedAt});
  factory _QuestProgress.fromJson(Map<String, dynamic> json) => _$QuestProgressFromJson(json);

@override final  String id;
@override final  String userId;
@override final  String questId;
@override@JsonKey() final  String status;
// 'not_started', 'in_progress', 'completed'
@override@JsonKey() final  int xpEarned;
@override final  DateTime? completedAt;

/// Create a copy of QuestProgress
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuestProgressCopyWith<_QuestProgress> get copyWith => __$QuestProgressCopyWithImpl<_QuestProgress>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuestProgressToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuestProgress&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.questId, questId) || other.questId == questId)&&(identical(other.status, status) || other.status == status)&&(identical(other.xpEarned, xpEarned) || other.xpEarned == xpEarned)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,questId,status,xpEarned,completedAt);

@override
String toString() {
  return 'QuestProgress(id: $id, userId: $userId, questId: $questId, status: $status, xpEarned: $xpEarned, completedAt: $completedAt)';
}


}

/// @nodoc
abstract mixin class _$QuestProgressCopyWith<$Res> implements $QuestProgressCopyWith<$Res> {
  factory _$QuestProgressCopyWith(_QuestProgress value, $Res Function(_QuestProgress) _then) = __$QuestProgressCopyWithImpl;
@override @useResult
$Res call({
 String id, String userId, String questId, String status, int xpEarned, DateTime? completedAt
});




}
/// @nodoc
class __$QuestProgressCopyWithImpl<$Res>
    implements _$QuestProgressCopyWith<$Res> {
  __$QuestProgressCopyWithImpl(this._self, this._then);

  final _QuestProgress _self;
  final $Res Function(_QuestProgress) _then;

/// Create a copy of QuestProgress
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? questId = null,Object? status = null,Object? xpEarned = null,Object? completedAt = freezed,}) {
  return _then(_QuestProgress(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,questId: null == questId ? _self.questId : questId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,xpEarned: null == xpEarned ? _self.xpEarned : xpEarned // ignore: cast_nullable_to_non_nullable
as int,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
