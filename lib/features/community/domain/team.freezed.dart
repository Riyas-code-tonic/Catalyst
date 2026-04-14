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

 String get id; String get name; String? get description; String? get teamIdea; String get joinCode; String get leaderId; String get createdBy; String? get hackathonId; String get status;// 'active', 'completed', 'disbanded'
// Requirements (Key: Role name, Value: Count needed)
 Map<String, int> get roleRequirements;// Target strength for each role (Key: Role, Value: Target total strength 0-10)
 Map<String, int> get idealTeamComposition;// Priority for each role (Key: Role, Value: priority 1-5)
 Map<String, int> get rolePriorities;// Current counts (e.g. {"frontend": 1, "backend": 0})
 Map<String, int> get currentComposition;// Preferences
 String get commitment;// low, moderate, hardcore
 String get timePreference;// morning, day, night
 String get experiencePreference;// beginner, intermediate, advanced
@TimestampConverter() DateTime? get createdAt;
/// Create a copy of Team
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TeamCopyWith<Team> get copyWith => _$TeamCopyWithImpl<Team>(this as Team, _$identity);

  /// Serializes this Team to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Team&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.teamIdea, teamIdea) || other.teamIdea == teamIdea)&&(identical(other.joinCode, joinCode) || other.joinCode == joinCode)&&(identical(other.leaderId, leaderId) || other.leaderId == leaderId)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.hackathonId, hackathonId) || other.hackathonId == hackathonId)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.roleRequirements, roleRequirements)&&const DeepCollectionEquality().equals(other.idealTeamComposition, idealTeamComposition)&&const DeepCollectionEquality().equals(other.rolePriorities, rolePriorities)&&const DeepCollectionEquality().equals(other.currentComposition, currentComposition)&&(identical(other.commitment, commitment) || other.commitment == commitment)&&(identical(other.timePreference, timePreference) || other.timePreference == timePreference)&&(identical(other.experiencePreference, experiencePreference) || other.experiencePreference == experiencePreference)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,description,teamIdea,joinCode,leaderId,createdBy,hackathonId,status,const DeepCollectionEquality().hash(roleRequirements),const DeepCollectionEquality().hash(idealTeamComposition),const DeepCollectionEquality().hash(rolePriorities),const DeepCollectionEquality().hash(currentComposition),commitment,timePreference,experiencePreference,createdAt);

@override
String toString() {
  return 'Team(id: $id, name: $name, description: $description, teamIdea: $teamIdea, joinCode: $joinCode, leaderId: $leaderId, createdBy: $createdBy, hackathonId: $hackathonId, status: $status, roleRequirements: $roleRequirements, idealTeamComposition: $idealTeamComposition, rolePriorities: $rolePriorities, currentComposition: $currentComposition, commitment: $commitment, timePreference: $timePreference, experiencePreference: $experiencePreference, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $TeamCopyWith<$Res>  {
  factory $TeamCopyWith(Team value, $Res Function(Team) _then) = _$TeamCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? description, String? teamIdea, String joinCode, String leaderId, String createdBy, String? hackathonId, String status, Map<String, int> roleRequirements, Map<String, int> idealTeamComposition, Map<String, int> rolePriorities, Map<String, int> currentComposition, String commitment, String timePreference, String experiencePreference,@TimestampConverter() DateTime? createdAt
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
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? teamIdea = freezed,Object? joinCode = null,Object? leaderId = null,Object? createdBy = null,Object? hackathonId = freezed,Object? status = null,Object? roleRequirements = null,Object? idealTeamComposition = null,Object? rolePriorities = null,Object? currentComposition = null,Object? commitment = null,Object? timePreference = null,Object? experiencePreference = null,Object? createdAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,teamIdea: freezed == teamIdea ? _self.teamIdea : teamIdea // ignore: cast_nullable_to_non_nullable
as String?,joinCode: null == joinCode ? _self.joinCode : joinCode // ignore: cast_nullable_to_non_nullable
as String,leaderId: null == leaderId ? _self.leaderId : leaderId // ignore: cast_nullable_to_non_nullable
as String,createdBy: null == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String,hackathonId: freezed == hackathonId ? _self.hackathonId : hackathonId // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,roleRequirements: null == roleRequirements ? _self.roleRequirements : roleRequirements // ignore: cast_nullable_to_non_nullable
as Map<String, int>,idealTeamComposition: null == idealTeamComposition ? _self.idealTeamComposition : idealTeamComposition // ignore: cast_nullable_to_non_nullable
as Map<String, int>,rolePriorities: null == rolePriorities ? _self.rolePriorities : rolePriorities // ignore: cast_nullable_to_non_nullable
as Map<String, int>,currentComposition: null == currentComposition ? _self.currentComposition : currentComposition // ignore: cast_nullable_to_non_nullable
as Map<String, int>,commitment: null == commitment ? _self.commitment : commitment // ignore: cast_nullable_to_non_nullable
as String,timePreference: null == timePreference ? _self.timePreference : timePreference // ignore: cast_nullable_to_non_nullable
as String,experiencePreference: null == experiencePreference ? _self.experiencePreference : experiencePreference // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? description,  String? teamIdea,  String joinCode,  String leaderId,  String createdBy,  String? hackathonId,  String status,  Map<String, int> roleRequirements,  Map<String, int> idealTeamComposition,  Map<String, int> rolePriorities,  Map<String, int> currentComposition,  String commitment,  String timePreference,  String experiencePreference, @TimestampConverter()  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Team() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.teamIdea,_that.joinCode,_that.leaderId,_that.createdBy,_that.hackathonId,_that.status,_that.roleRequirements,_that.idealTeamComposition,_that.rolePriorities,_that.currentComposition,_that.commitment,_that.timePreference,_that.experiencePreference,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? description,  String? teamIdea,  String joinCode,  String leaderId,  String createdBy,  String? hackathonId,  String status,  Map<String, int> roleRequirements,  Map<String, int> idealTeamComposition,  Map<String, int> rolePriorities,  Map<String, int> currentComposition,  String commitment,  String timePreference,  String experiencePreference, @TimestampConverter()  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _Team():
return $default(_that.id,_that.name,_that.description,_that.teamIdea,_that.joinCode,_that.leaderId,_that.createdBy,_that.hackathonId,_that.status,_that.roleRequirements,_that.idealTeamComposition,_that.rolePriorities,_that.currentComposition,_that.commitment,_that.timePreference,_that.experiencePreference,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? description,  String? teamIdea,  String joinCode,  String leaderId,  String createdBy,  String? hackathonId,  String status,  Map<String, int> roleRequirements,  Map<String, int> idealTeamComposition,  Map<String, int> rolePriorities,  Map<String, int> currentComposition,  String commitment,  String timePreference,  String experiencePreference, @TimestampConverter()  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _Team() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.teamIdea,_that.joinCode,_that.leaderId,_that.createdBy,_that.hackathonId,_that.status,_that.roleRequirements,_that.idealTeamComposition,_that.rolePriorities,_that.currentComposition,_that.commitment,_that.timePreference,_that.experiencePreference,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Team implements Team {
  const _Team({required this.id, required this.name, this.description, this.teamIdea, required this.joinCode, required this.leaderId, required this.createdBy, this.hackathonId, this.status = 'active', final  Map<String, int> roleRequirements = const {}, final  Map<String, int> idealTeamComposition = const {}, final  Map<String, int> rolePriorities = const {}, final  Map<String, int> currentComposition = const {}, this.commitment = 'moderate', this.timePreference = 'day', this.experiencePreference = 'intermediate', @TimestampConverter() this.createdAt}): _roleRequirements = roleRequirements,_idealTeamComposition = idealTeamComposition,_rolePriorities = rolePriorities,_currentComposition = currentComposition;
  factory _Team.fromJson(Map<String, dynamic> json) => _$TeamFromJson(json);

@override final  String id;
@override final  String name;
@override final  String? description;
@override final  String? teamIdea;
@override final  String joinCode;
@override final  String leaderId;
@override final  String createdBy;
@override final  String? hackathonId;
@override@JsonKey() final  String status;
// 'active', 'completed', 'disbanded'
// Requirements (Key: Role name, Value: Count needed)
 final  Map<String, int> _roleRequirements;
// 'active', 'completed', 'disbanded'
// Requirements (Key: Role name, Value: Count needed)
@override@JsonKey() Map<String, int> get roleRequirements {
  if (_roleRequirements is EqualUnmodifiableMapView) return _roleRequirements;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_roleRequirements);
}

// Target strength for each role (Key: Role, Value: Target total strength 0-10)
 final  Map<String, int> _idealTeamComposition;
// Target strength for each role (Key: Role, Value: Target total strength 0-10)
@override@JsonKey() Map<String, int> get idealTeamComposition {
  if (_idealTeamComposition is EqualUnmodifiableMapView) return _idealTeamComposition;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_idealTeamComposition);
}

// Priority for each role (Key: Role, Value: priority 1-5)
 final  Map<String, int> _rolePriorities;
// Priority for each role (Key: Role, Value: priority 1-5)
@override@JsonKey() Map<String, int> get rolePriorities {
  if (_rolePriorities is EqualUnmodifiableMapView) return _rolePriorities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_rolePriorities);
}

// Current counts (e.g. {"frontend": 1, "backend": 0})
 final  Map<String, int> _currentComposition;
// Current counts (e.g. {"frontend": 1, "backend": 0})
@override@JsonKey() Map<String, int> get currentComposition {
  if (_currentComposition is EqualUnmodifiableMapView) return _currentComposition;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_currentComposition);
}

// Preferences
@override@JsonKey() final  String commitment;
// low, moderate, hardcore
@override@JsonKey() final  String timePreference;
// morning, day, night
@override@JsonKey() final  String experiencePreference;
// beginner, intermediate, advanced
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Team&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.teamIdea, teamIdea) || other.teamIdea == teamIdea)&&(identical(other.joinCode, joinCode) || other.joinCode == joinCode)&&(identical(other.leaderId, leaderId) || other.leaderId == leaderId)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.hackathonId, hackathonId) || other.hackathonId == hackathonId)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._roleRequirements, _roleRequirements)&&const DeepCollectionEquality().equals(other._idealTeamComposition, _idealTeamComposition)&&const DeepCollectionEquality().equals(other._rolePriorities, _rolePriorities)&&const DeepCollectionEquality().equals(other._currentComposition, _currentComposition)&&(identical(other.commitment, commitment) || other.commitment == commitment)&&(identical(other.timePreference, timePreference) || other.timePreference == timePreference)&&(identical(other.experiencePreference, experiencePreference) || other.experiencePreference == experiencePreference)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,description,teamIdea,joinCode,leaderId,createdBy,hackathonId,status,const DeepCollectionEquality().hash(_roleRequirements),const DeepCollectionEquality().hash(_idealTeamComposition),const DeepCollectionEquality().hash(_rolePriorities),const DeepCollectionEquality().hash(_currentComposition),commitment,timePreference,experiencePreference,createdAt);

@override
String toString() {
  return 'Team(id: $id, name: $name, description: $description, teamIdea: $teamIdea, joinCode: $joinCode, leaderId: $leaderId, createdBy: $createdBy, hackathonId: $hackathonId, status: $status, roleRequirements: $roleRequirements, idealTeamComposition: $idealTeamComposition, rolePriorities: $rolePriorities, currentComposition: $currentComposition, commitment: $commitment, timePreference: $timePreference, experiencePreference: $experiencePreference, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$TeamCopyWith<$Res> implements $TeamCopyWith<$Res> {
  factory _$TeamCopyWith(_Team value, $Res Function(_Team) _then) = __$TeamCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? description, String? teamIdea, String joinCode, String leaderId, String createdBy, String? hackathonId, String status, Map<String, int> roleRequirements, Map<String, int> idealTeamComposition, Map<String, int> rolePriorities, Map<String, int> currentComposition, String commitment, String timePreference, String experiencePreference,@TimestampConverter() DateTime? createdAt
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
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? teamIdea = freezed,Object? joinCode = null,Object? leaderId = null,Object? createdBy = null,Object? hackathonId = freezed,Object? status = null,Object? roleRequirements = null,Object? idealTeamComposition = null,Object? rolePriorities = null,Object? currentComposition = null,Object? commitment = null,Object? timePreference = null,Object? experiencePreference = null,Object? createdAt = freezed,}) {
  return _then(_Team(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,teamIdea: freezed == teamIdea ? _self.teamIdea : teamIdea // ignore: cast_nullable_to_non_nullable
as String?,joinCode: null == joinCode ? _self.joinCode : joinCode // ignore: cast_nullable_to_non_nullable
as String,leaderId: null == leaderId ? _self.leaderId : leaderId // ignore: cast_nullable_to_non_nullable
as String,createdBy: null == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String,hackathonId: freezed == hackathonId ? _self.hackathonId : hackathonId // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,roleRequirements: null == roleRequirements ? _self._roleRequirements : roleRequirements // ignore: cast_nullable_to_non_nullable
as Map<String, int>,idealTeamComposition: null == idealTeamComposition ? _self._idealTeamComposition : idealTeamComposition // ignore: cast_nullable_to_non_nullable
as Map<String, int>,rolePriorities: null == rolePriorities ? _self._rolePriorities : rolePriorities // ignore: cast_nullable_to_non_nullable
as Map<String, int>,currentComposition: null == currentComposition ? _self._currentComposition : currentComposition // ignore: cast_nullable_to_non_nullable
as Map<String, int>,commitment: null == commitment ? _self.commitment : commitment // ignore: cast_nullable_to_non_nullable
as String,timePreference: null == timePreference ? _self.timePreference : timePreference // ignore: cast_nullable_to_non_nullable
as String,experiencePreference: null == experiencePreference ? _self.experiencePreference : experiencePreference // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
