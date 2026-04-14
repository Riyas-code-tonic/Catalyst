// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'team.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Team {

 String get id; String get name; String? get description; String get joinCode; String get leaderId; String? get hackathonId; String get status;// 'active', 'completed', 'disbanded'
 List<String> get roleSlots;// e.g. ['frontend dev', 'designer']
 int get maxSize;@TimestampConverter() DateTime? get createdAt;
/// Create a copy of Team
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TeamCopyWith<Team> get copyWith => _$TeamCopyWithImpl<Team>(this as Team, _$identity);

  /// Serializes this Team to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Team&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.joinCode, joinCode) || other.joinCode == joinCode)&&(identical(other.leaderId, leaderId) || other.leaderId == leaderId)&&(identical(other.hackathonId, hackathonId) || other.hackathonId == hackathonId)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.roleSlots, roleSlots)&&(identical(other.maxSize, maxSize) || other.maxSize == maxSize)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,description,joinCode,leaderId,hackathonId,status,const DeepCollectionEquality().hash(roleSlots),maxSize,createdAt);

@override
String toString() {
  return 'Team(id: $id, name: $name, description: $description, joinCode: $joinCode, leaderId: $leaderId, hackathonId: $hackathonId, status: $status, roleSlots: $roleSlots, maxSize: $maxSize, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $TeamCopyWith<$Res>  {
  factory $TeamCopyWith(Team value, $Res Function(Team) _then) = _$TeamCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? description, String joinCode, String leaderId, String? hackathonId, String status, List<String> roleSlots, int maxSize,@TimestampConverter() DateTime? createdAt
});




}
/// @nodoc
class _$TeamCopyWithImpl<$Res>
    implements $TeamCopyWith<$Res> {
  _$TeamCopyWithImpl(this._self, this._then);

  final Team _self;
  final $Res Function(Team) _then;

/// Create a copy of Team
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? joinCode = null,Object? leaderId = null,Object? hackathonId = freezed,Object? status = null,Object? roleSlots = null,Object? maxSize = null,Object? createdAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,joinCode: null == joinCode ? _self.joinCode : joinCode // ignore: cast_nullable_to_non_nullable
as String,leaderId: null == leaderId ? _self.leaderId : leaderId // ignore: cast_nullable_to_non_nullable
as String,hackathonId: freezed == hackathonId ? _self.hackathonId : hackathonId // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,roleSlots: null == roleSlots ? _self.roleSlots : roleSlots // ignore: cast_nullable_to_non_nullable
as List<String>,maxSize: null == maxSize ? _self.maxSize : maxSize // ignore: cast_nullable_to_non_nullable
as int,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [Team].
extension TeamPatterns on Team {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Team value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Team() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Team value)  $default,){
final _that = this;
switch (_that) {
case _Team():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Team value)?  $default,){
final _that = this;
switch (_that) {
case _Team() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? description,  String joinCode,  String leaderId,  String? hackathonId,  String status,  List<String> roleSlots,  int maxSize, @TimestampConverter()  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Team() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.joinCode,_that.leaderId,_that.hackathonId,_that.status,_that.roleSlots,_that.maxSize,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? description,  String joinCode,  String leaderId,  String? hackathonId,  String status,  List<String> roleSlots,  int maxSize, @TimestampConverter()  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _Team():
return $default(_that.id,_that.name,_that.description,_that.joinCode,_that.leaderId,_that.hackathonId,_that.status,_that.roleSlots,_that.maxSize,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? description,  String joinCode,  String leaderId,  String? hackathonId,  String status,  List<String> roleSlots,  int maxSize, @TimestampConverter()  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _Team() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.joinCode,_that.leaderId,_that.hackathonId,_that.status,_that.roleSlots,_that.maxSize,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Team implements Team {
  const _Team({required this.id, required this.name, this.description, required this.joinCode, required this.leaderId, this.hackathonId, this.status = 'active', final  List<String> roleSlots = const [], this.maxSize = 5, @TimestampConverter() this.createdAt}): _roleSlots = roleSlots;
  factory _Team.fromJson(Map<String, dynamic> json) => _$TeamFromJson(json);

@override final  String id;
@override final  String name;
@override final  String? description;
@override final  String joinCode;
@override final  String leaderId;
@override final  String? hackathonId;
@override@JsonKey() final  String status;
// 'active', 'completed', 'disbanded'
 final  List<String> _roleSlots;
// 'active', 'completed', 'disbanded'
@override@JsonKey() List<String> get roleSlots {
  if (_roleSlots is EqualUnmodifiableListView) return _roleSlots;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_roleSlots);
}

// e.g. ['frontend dev', 'designer']
@override@JsonKey() final  int maxSize;
@override@TimestampConverter() final  DateTime? createdAt;

/// Create a copy of Team
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TeamCopyWith<_Team> get copyWith => __$TeamCopyWithImpl<_Team>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TeamToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Team&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.joinCode, joinCode) || other.joinCode == joinCode)&&(identical(other.leaderId, leaderId) || other.leaderId == leaderId)&&(identical(other.hackathonId, hackathonId) || other.hackathonId == hackathonId)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._roleSlots, _roleSlots)&&(identical(other.maxSize, maxSize) || other.maxSize == maxSize)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,description,joinCode,leaderId,hackathonId,status,const DeepCollectionEquality().hash(_roleSlots),maxSize,createdAt);

@override
String toString() {
  return 'Team(id: $id, name: $name, description: $description, joinCode: $joinCode, leaderId: $leaderId, hackathonId: $hackathonId, status: $status, roleSlots: $roleSlots, maxSize: $maxSize, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$TeamCopyWith<$Res> implements $TeamCopyWith<$Res> {
  factory _$TeamCopyWith(_Team value, $Res Function(_Team) _then) = __$TeamCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? description, String joinCode, String leaderId, String? hackathonId, String status, List<String> roleSlots, int maxSize,@TimestampConverter() DateTime? createdAt
});




}
/// @nodoc
class __$TeamCopyWithImpl<$Res>
    implements _$TeamCopyWith<$Res> {
  __$TeamCopyWithImpl(this._self, this._then);

  final _Team _self;
  final $Res Function(_Team) _then;

/// Create a copy of Team
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? joinCode = null,Object? leaderId = null,Object? hackathonId = freezed,Object? status = null,Object? roleSlots = null,Object? maxSize = null,Object? createdAt = freezed,}) {
  return _then(_Team(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,joinCode: null == joinCode ? _self.joinCode : joinCode // ignore: cast_nullable_to_non_nullable
as String,leaderId: null == leaderId ? _self.leaderId : leaderId // ignore: cast_nullable_to_non_nullable
as String,hackathonId: freezed == hackathonId ? _self.hackathonId : hackathonId // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,roleSlots: null == roleSlots ? _self._roleSlots : roleSlots // ignore: cast_nullable_to_non_nullable
as List<String>,maxSize: null == maxSize ? _self.maxSize : maxSize // ignore: cast_nullable_to_non_nullable
as int,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
