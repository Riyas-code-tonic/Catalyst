// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'hackathon_registration.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HackathonRegistration {

 String get id; String get hackathonId; String get teamId; String get userId;@TimestampConverter() DateTime? get registeredAt;
/// Create a copy of HackathonRegistration
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HackathonRegistrationCopyWith<HackathonRegistration> get copyWith => _$HackathonRegistrationCopyWithImpl<HackathonRegistration>(this as HackathonRegistration, _$identity);

  /// Serializes this HackathonRegistration to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HackathonRegistration&&(identical(other.id, id) || other.id == id)&&(identical(other.hackathonId, hackathonId) || other.hackathonId == hackathonId)&&(identical(other.teamId, teamId) || other.teamId == teamId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.registeredAt, registeredAt) || other.registeredAt == registeredAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,hackathonId,teamId,userId,registeredAt);

@override
String toString() {
  return 'HackathonRegistration(id: $id, hackathonId: $hackathonId, teamId: $teamId, userId: $userId, registeredAt: $registeredAt)';
}


}

/// @nodoc
abstract mixin class $HackathonRegistrationCopyWith<$Res>  {
  factory $HackathonRegistrationCopyWith(HackathonRegistration value, $Res Function(HackathonRegistration) _then) = _$HackathonRegistrationCopyWithImpl;
@useResult
$Res call({
 String id, String hackathonId, String teamId, String userId,@TimestampConverter() DateTime? registeredAt
});




}
/// @nodoc
class _$HackathonRegistrationCopyWithImpl<$Res>
    implements $HackathonRegistrationCopyWith<$Res> {
  _$HackathonRegistrationCopyWithImpl(this._self, this._then);

  final HackathonRegistration _self;
  final $Res Function(HackathonRegistration) _then;

/// Create a copy of HackathonRegistration
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? hackathonId = null,Object? teamId = null,Object? userId = null,Object? registeredAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,hackathonId: null == hackathonId ? _self.hackathonId : hackathonId // ignore: cast_nullable_to_non_nullable
as String,teamId: null == teamId ? _self.teamId : teamId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,registeredAt: freezed == registeredAt ? _self.registeredAt : registeredAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [HackathonRegistration].
extension HackathonRegistrationPatterns on HackathonRegistration {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HackathonRegistration value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HackathonRegistration() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HackathonRegistration value)  $default,){
final _that = this;
switch (_that) {
case _HackathonRegistration():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HackathonRegistration value)?  $default,){
final _that = this;
switch (_that) {
case _HackathonRegistration() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String hackathonId,  String teamId,  String userId, @TimestampConverter()  DateTime? registeredAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HackathonRegistration() when $default != null:
return $default(_that.id,_that.hackathonId,_that.teamId,_that.userId,_that.registeredAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String hackathonId,  String teamId,  String userId, @TimestampConverter()  DateTime? registeredAt)  $default,) {final _that = this;
switch (_that) {
case _HackathonRegistration():
return $default(_that.id,_that.hackathonId,_that.teamId,_that.userId,_that.registeredAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String hackathonId,  String teamId,  String userId, @TimestampConverter()  DateTime? registeredAt)?  $default,) {final _that = this;
switch (_that) {
case _HackathonRegistration() when $default != null:
return $default(_that.id,_that.hackathonId,_that.teamId,_that.userId,_that.registeredAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HackathonRegistration implements HackathonRegistration {
  const _HackathonRegistration({required this.id, required this.hackathonId, required this.teamId, required this.userId, @TimestampConverter() this.registeredAt});
  factory _HackathonRegistration.fromJson(Map<String, dynamic> json) => _$HackathonRegistrationFromJson(json);

@override final  String id;
@override final  String hackathonId;
@override final  String teamId;
@override final  String userId;
@override@TimestampConverter() final  DateTime? registeredAt;

/// Create a copy of HackathonRegistration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HackathonRegistrationCopyWith<_HackathonRegistration> get copyWith => __$HackathonRegistrationCopyWithImpl<_HackathonRegistration>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HackathonRegistrationToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HackathonRegistration&&(identical(other.id, id) || other.id == id)&&(identical(other.hackathonId, hackathonId) || other.hackathonId == hackathonId)&&(identical(other.teamId, teamId) || other.teamId == teamId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.registeredAt, registeredAt) || other.registeredAt == registeredAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,hackathonId,teamId,userId,registeredAt);

@override
String toString() {
  return 'HackathonRegistration(id: $id, hackathonId: $hackathonId, teamId: $teamId, userId: $userId, registeredAt: $registeredAt)';
}


}

/// @nodoc
abstract mixin class _$HackathonRegistrationCopyWith<$Res> implements $HackathonRegistrationCopyWith<$Res> {
  factory _$HackathonRegistrationCopyWith(_HackathonRegistration value, $Res Function(_HackathonRegistration) _then) = __$HackathonRegistrationCopyWithImpl;
@override @useResult
$Res call({
 String id, String hackathonId, String teamId, String userId,@TimestampConverter() DateTime? registeredAt
});




}
/// @nodoc
class __$HackathonRegistrationCopyWithImpl<$Res>
    implements _$HackathonRegistrationCopyWith<$Res> {
  __$HackathonRegistrationCopyWithImpl(this._self, this._then);

  final _HackathonRegistration _self;
  final $Res Function(_HackathonRegistration) _then;

/// Create a copy of HackathonRegistration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? hackathonId = null,Object? teamId = null,Object? userId = null,Object? registeredAt = freezed,}) {
  return _then(_HackathonRegistration(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,hackathonId: null == hackathonId ? _self.hackathonId : hackathonId // ignore: cast_nullable_to_non_nullable
as String,teamId: null == teamId ? _self.teamId : teamId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,registeredAt: freezed == registeredAt ? _self.registeredAt : registeredAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
