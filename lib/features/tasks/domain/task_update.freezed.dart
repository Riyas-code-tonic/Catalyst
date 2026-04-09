// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task_update.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TaskUpdate {

 String get id; String get taskId; String get userId; String get oldStatus; String get newStatus; DateTime? get updatedAt;
/// Create a copy of TaskUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TaskUpdateCopyWith<TaskUpdate> get copyWith => _$TaskUpdateCopyWithImpl<TaskUpdate>(this as TaskUpdate, _$identity);

  /// Serializes this TaskUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskUpdate&&(identical(other.id, id) || other.id == id)&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.oldStatus, oldStatus) || other.oldStatus == oldStatus)&&(identical(other.newStatus, newStatus) || other.newStatus == newStatus)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,taskId,userId,oldStatus,newStatus,updatedAt);

@override
String toString() {
  return 'TaskUpdate(id: $id, taskId: $taskId, userId: $userId, oldStatus: $oldStatus, newStatus: $newStatus, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $TaskUpdateCopyWith<$Res>  {
  factory $TaskUpdateCopyWith(TaskUpdate value, $Res Function(TaskUpdate) _then) = _$TaskUpdateCopyWithImpl;
@useResult
$Res call({
 String id, String taskId, String userId, String oldStatus, String newStatus, DateTime? updatedAt
});




}
/// @nodoc
class _$TaskUpdateCopyWithImpl<$Res>
    implements $TaskUpdateCopyWith<$Res> {
  _$TaskUpdateCopyWithImpl(this._self, this._then);

  final TaskUpdate _self;
  final $Res Function(TaskUpdate) _then;

/// Create a copy of TaskUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? taskId = null,Object? userId = null,Object? oldStatus = null,Object? newStatus = null,Object? updatedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,oldStatus: null == oldStatus ? _self.oldStatus : oldStatus // ignore: cast_nullable_to_non_nullable
as String,newStatus: null == newStatus ? _self.newStatus : newStatus // ignore: cast_nullable_to_non_nullable
as String,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [TaskUpdate].
extension TaskUpdatePatterns on TaskUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TaskUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TaskUpdate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TaskUpdate value)  $default,){
final _that = this;
switch (_that) {
case _TaskUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TaskUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _TaskUpdate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String taskId,  String userId,  String oldStatus,  String newStatus,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TaskUpdate() when $default != null:
return $default(_that.id,_that.taskId,_that.userId,_that.oldStatus,_that.newStatus,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String taskId,  String userId,  String oldStatus,  String newStatus,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _TaskUpdate():
return $default(_that.id,_that.taskId,_that.userId,_that.oldStatus,_that.newStatus,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String taskId,  String userId,  String oldStatus,  String newStatus,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _TaskUpdate() when $default != null:
return $default(_that.id,_that.taskId,_that.userId,_that.oldStatus,_that.newStatus,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TaskUpdate implements TaskUpdate {
  const _TaskUpdate({required this.id, required this.taskId, required this.userId, required this.oldStatus, required this.newStatus, this.updatedAt});
  factory _TaskUpdate.fromJson(Map<String, dynamic> json) => _$TaskUpdateFromJson(json);

@override final  String id;
@override final  String taskId;
@override final  String userId;
@override final  String oldStatus;
@override final  String newStatus;
@override final  DateTime? updatedAt;

/// Create a copy of TaskUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TaskUpdateCopyWith<_TaskUpdate> get copyWith => __$TaskUpdateCopyWithImpl<_TaskUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TaskUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TaskUpdate&&(identical(other.id, id) || other.id == id)&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.oldStatus, oldStatus) || other.oldStatus == oldStatus)&&(identical(other.newStatus, newStatus) || other.newStatus == newStatus)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,taskId,userId,oldStatus,newStatus,updatedAt);

@override
String toString() {
  return 'TaskUpdate(id: $id, taskId: $taskId, userId: $userId, oldStatus: $oldStatus, newStatus: $newStatus, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$TaskUpdateCopyWith<$Res> implements $TaskUpdateCopyWith<$Res> {
  factory _$TaskUpdateCopyWith(_TaskUpdate value, $Res Function(_TaskUpdate) _then) = __$TaskUpdateCopyWithImpl;
@override @useResult
$Res call({
 String id, String taskId, String userId, String oldStatus, String newStatus, DateTime? updatedAt
});




}
/// @nodoc
class __$TaskUpdateCopyWithImpl<$Res>
    implements _$TaskUpdateCopyWith<$Res> {
  __$TaskUpdateCopyWithImpl(this._self, this._then);

  final _TaskUpdate _self;
  final $Res Function(_TaskUpdate) _then;

/// Create a copy of TaskUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? taskId = null,Object? userId = null,Object? oldStatus = null,Object? newStatus = null,Object? updatedAt = freezed,}) {
  return _then(_TaskUpdate(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,oldStatus: null == oldStatus ? _self.oldStatus : oldStatus // ignore: cast_nullable_to_non_nullable
as String,newStatus: null == newStatus ? _self.newStatus : newStatus // ignore: cast_nullable_to_non_nullable
as String,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
