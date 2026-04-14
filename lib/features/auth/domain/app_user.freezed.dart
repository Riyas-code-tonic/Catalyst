// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_user.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AppUser {

 String get uid; String get email; String? get displayName; String? get photoUrl; bool get isOnboarded; bool get isAdmin; String? get bio; String? get college; String? get github; String? get rolePrimary;// e.g. 'Designer', 'Developer'
 List<String> get tags;// e.g. ['ML Enthusiast', 'Python']
 String? get gender; String? get status;// e.g. 'Active', 'Not Active'
 String? get experience;// e.g. 'beginner', 'intermediate', 'expert'
 String? get availability;// e.g. 'morning', 'day', 'night'
 String? get commitment;// e.g. 'low', 'moderate', 'hardcore'
 List<String> get activeQuests;@TimestampConverter() DateTime? get createdAt;
/// Create a copy of AppUser
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppUserCopyWith<AppUser> get copyWith => _$AppUserCopyWithImpl<AppUser>(this as AppUser, _$identity);

  /// Serializes this AppUser to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppUser&&(identical(other.uid, uid) || other.uid == uid)&&(identical(other.email, email) || other.email == email)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.photoUrl, photoUrl) || other.photoUrl == photoUrl)&&(identical(other.isOnboarded, isOnboarded) || other.isOnboarded == isOnboarded)&&(identical(other.isAdmin, isAdmin) || other.isAdmin == isAdmin)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.college, college) || other.college == college)&&(identical(other.github, github) || other.github == github)&&(identical(other.rolePrimary, rolePrimary) || other.rolePrimary == rolePrimary)&&const DeepCollectionEquality().equals(other.tags, tags)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.status, status) || other.status == status)&&(identical(other.experience, experience) || other.experience == experience)&&(identical(other.availability, availability) || other.availability == availability)&&(identical(other.commitment, commitment) || other.commitment == commitment)&&const DeepCollectionEquality().equals(other.activeQuests, activeQuests)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,uid,email,displayName,photoUrl,isOnboarded,isAdmin,bio,college,github,rolePrimary,const DeepCollectionEquality().hash(tags),gender,status,experience,availability,commitment,const DeepCollectionEquality().hash(activeQuests),createdAt);

@override
String toString() {
  return 'AppUser(uid: $uid, email: $email, displayName: $displayName, photoUrl: $photoUrl, isOnboarded: $isOnboarded, isAdmin: $isAdmin, bio: $bio, college: $college, github: $github, rolePrimary: $rolePrimary, tags: $tags, gender: $gender, status: $status, experience: $experience, availability: $availability, commitment: $commitment, activeQuests: $activeQuests, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $AppUserCopyWith<$Res>  {
  factory $AppUserCopyWith(AppUser value, $Res Function(AppUser) _then) = _$AppUserCopyWithImpl;
@useResult
$Res call({
 String uid, String email, String? displayName, String? photoUrl, bool isOnboarded, bool isAdmin, String? bio, String? college, String? github, String? rolePrimary, List<String> tags, String? gender, String? status, String? experience, String? availability, String? commitment, List<String> activeQuests,@TimestampConverter() DateTime? createdAt
});




}
/// @nodoc
class _$AppUserCopyWithImpl<$Res>
    implements $AppUserCopyWith<$Res> {
  _$AppUserCopyWithImpl(this._self, this._then);

  final AppUser _self;
  final $Res Function(AppUser) _then;

/// Create a copy of AppUser
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? uid = null,Object? email = null,Object? displayName = freezed,Object? photoUrl = freezed,Object? isOnboarded = null,Object? isAdmin = null,Object? bio = freezed,Object? college = freezed,Object? github = freezed,Object? rolePrimary = freezed,Object? tags = null,Object? gender = freezed,Object? status = freezed,Object? experience = freezed,Object? availability = freezed,Object? commitment = freezed,Object? activeQuests = null,Object? createdAt = freezed,}) {
  return _then(_self.copyWith(
uid: null == uid ? _self.uid : uid // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,displayName: freezed == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String?,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,isOnboarded: null == isOnboarded ? _self.isOnboarded : isOnboarded // ignore: cast_nullable_to_non_nullable
as bool,isAdmin: null == isAdmin ? _self.isAdmin : isAdmin // ignore: cast_nullable_to_non_nullable
as bool,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,college: freezed == college ? _self.college : college // ignore: cast_nullable_to_non_nullable
as String?,github: freezed == github ? _self.github : github // ignore: cast_nullable_to_non_nullable
as String?,rolePrimary: freezed == rolePrimary ? _self.rolePrimary : rolePrimary // ignore: cast_nullable_to_non_nullable
as String?,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,experience: freezed == experience ? _self.experience : experience // ignore: cast_nullable_to_non_nullable
as String?,availability: freezed == availability ? _self.availability : availability // ignore: cast_nullable_to_non_nullable
as String?,commitment: freezed == commitment ? _self.commitment : commitment // ignore: cast_nullable_to_non_nullable
as String?,activeQuests: null == activeQuests ? _self.activeQuests : activeQuests // ignore: cast_nullable_to_non_nullable
as List<String>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [AppUser].
extension AppUserPatterns on AppUser {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppUser value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppUser() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppUser value)  $default,){
final _that = this;
switch (_that) {
case _AppUser():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppUser value)?  $default,){
final _that = this;
switch (_that) {
case _AppUser() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String uid,  String email,  String? displayName,  String? photoUrl,  bool isOnboarded,  bool isAdmin,  String? bio,  String? college,  String? github,  String? rolePrimary,  List<String> tags,  String? gender,  String? status,  String? experience,  String? availability,  String? commitment,  List<String> activeQuests, @TimestampConverter()  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppUser() when $default != null:
return $default(_that.uid,_that.email,_that.displayName,_that.photoUrl,_that.isOnboarded,_that.isAdmin,_that.bio,_that.college,_that.github,_that.rolePrimary,_that.tags,_that.gender,_that.status,_that.experience,_that.availability,_that.commitment,_that.activeQuests,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String uid,  String email,  String? displayName,  String? photoUrl,  bool isOnboarded,  bool isAdmin,  String? bio,  String? college,  String? github,  String? rolePrimary,  List<String> tags,  String? gender,  String? status,  String? experience,  String? availability,  String? commitment,  List<String> activeQuests, @TimestampConverter()  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _AppUser():
return $default(_that.uid,_that.email,_that.displayName,_that.photoUrl,_that.isOnboarded,_that.isAdmin,_that.bio,_that.college,_that.github,_that.rolePrimary,_that.tags,_that.gender,_that.status,_that.experience,_that.availability,_that.commitment,_that.activeQuests,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String uid,  String email,  String? displayName,  String? photoUrl,  bool isOnboarded,  bool isAdmin,  String? bio,  String? college,  String? github,  String? rolePrimary,  List<String> tags,  String? gender,  String? status,  String? experience,  String? availability,  String? commitment,  List<String> activeQuests, @TimestampConverter()  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _AppUser() when $default != null:
return $default(_that.uid,_that.email,_that.displayName,_that.photoUrl,_that.isOnboarded,_that.isAdmin,_that.bio,_that.college,_that.github,_that.rolePrimary,_that.tags,_that.gender,_that.status,_that.experience,_that.availability,_that.commitment,_that.activeQuests,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppUser implements AppUser {
  const _AppUser({required this.uid, required this.email, this.displayName, this.photoUrl, this.isOnboarded = false, this.isAdmin = false, this.bio, this.college, this.github, this.rolePrimary, final  List<String> tags = const [], this.gender, this.status, this.experience, this.availability, this.commitment, final  List<String> activeQuests = const [], @TimestampConverter() this.createdAt}): _tags = tags,_activeQuests = activeQuests;
  factory _AppUser.fromJson(Map<String, dynamic> json) => _$AppUserFromJson(json);

@override final  String uid;
@override final  String email;
@override final  String? displayName;
@override final  String? photoUrl;
@override@JsonKey() final  bool isOnboarded;
@override@JsonKey() final  bool isAdmin;
@override final  String? bio;
@override final  String? college;
@override final  String? github;
@override final  String? rolePrimary;
// e.g. 'Designer', 'Developer'
 final  List<String> _tags;
// e.g. 'Designer', 'Developer'
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

// e.g. ['ML Enthusiast', 'Python']
@override final  String? gender;
@override final  String? status;
// e.g. 'Active', 'Not Active'
@override final  String? experience;
// e.g. 'beginner', 'intermediate', 'expert'
@override final  String? availability;
// e.g. 'morning', 'day', 'night'
@override final  String? commitment;
// e.g. 'low', 'moderate', 'hardcore'
 final  List<String> _activeQuests;
// e.g. 'low', 'moderate', 'hardcore'
@override@JsonKey() List<String> get activeQuests {
  if (_activeQuests is EqualUnmodifiableListView) return _activeQuests;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_activeQuests);
}

@override@TimestampConverter() final  DateTime? createdAt;

/// Create a copy of AppUser
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppUserCopyWith<_AppUser> get copyWith => __$AppUserCopyWithImpl<_AppUser>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppUserToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppUser&&(identical(other.uid, uid) || other.uid == uid)&&(identical(other.email, email) || other.email == email)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.photoUrl, photoUrl) || other.photoUrl == photoUrl)&&(identical(other.isOnboarded, isOnboarded) || other.isOnboarded == isOnboarded)&&(identical(other.isAdmin, isAdmin) || other.isAdmin == isAdmin)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.college, college) || other.college == college)&&(identical(other.github, github) || other.github == github)&&(identical(other.rolePrimary, rolePrimary) || other.rolePrimary == rolePrimary)&&const DeepCollectionEquality().equals(other._tags, _tags)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.status, status) || other.status == status)&&(identical(other.experience, experience) || other.experience == experience)&&(identical(other.availability, availability) || other.availability == availability)&&(identical(other.commitment, commitment) || other.commitment == commitment)&&const DeepCollectionEquality().equals(other._activeQuests, _activeQuests)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,uid,email,displayName,photoUrl,isOnboarded,isAdmin,bio,college,github,rolePrimary,const DeepCollectionEquality().hash(_tags),gender,status,experience,availability,commitment,const DeepCollectionEquality().hash(_activeQuests),createdAt);

@override
String toString() {
  return 'AppUser(uid: $uid, email: $email, displayName: $displayName, photoUrl: $photoUrl, isOnboarded: $isOnboarded, isAdmin: $isAdmin, bio: $bio, college: $college, github: $github, rolePrimary: $rolePrimary, tags: $tags, gender: $gender, status: $status, experience: $experience, availability: $availability, commitment: $commitment, activeQuests: $activeQuests, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$AppUserCopyWith<$Res> implements $AppUserCopyWith<$Res> {
  factory _$AppUserCopyWith(_AppUser value, $Res Function(_AppUser) _then) = __$AppUserCopyWithImpl;
@override @useResult
$Res call({
 String uid, String email, String? displayName, String? photoUrl, bool isOnboarded, bool isAdmin, String? bio, String? college, String? github, String? rolePrimary, List<String> tags, String? gender, String? status, String? experience, String? availability, String? commitment, List<String> activeQuests,@TimestampConverter() DateTime? createdAt
});




}
/// @nodoc
class __$AppUserCopyWithImpl<$Res>
    implements _$AppUserCopyWith<$Res> {
  __$AppUserCopyWithImpl(this._self, this._then);

  final _AppUser _self;
  final $Res Function(_AppUser) _then;

/// Create a copy of AppUser
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uid = null,Object? email = null,Object? displayName = freezed,Object? photoUrl = freezed,Object? isOnboarded = null,Object? isAdmin = null,Object? bio = freezed,Object? college = freezed,Object? github = freezed,Object? rolePrimary = freezed,Object? tags = null,Object? gender = freezed,Object? status = freezed,Object? experience = freezed,Object? availability = freezed,Object? commitment = freezed,Object? activeQuests = null,Object? createdAt = freezed,}) {
  return _then(_AppUser(
uid: null == uid ? _self.uid : uid // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,displayName: freezed == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String?,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,isOnboarded: null == isOnboarded ? _self.isOnboarded : isOnboarded // ignore: cast_nullable_to_non_nullable
as bool,isAdmin: null == isAdmin ? _self.isAdmin : isAdmin // ignore: cast_nullable_to_non_nullable
as bool,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,college: freezed == college ? _self.college : college // ignore: cast_nullable_to_non_nullable
as String?,github: freezed == github ? _self.github : github // ignore: cast_nullable_to_non_nullable
as String?,rolePrimary: freezed == rolePrimary ? _self.rolePrimary : rolePrimary // ignore: cast_nullable_to_non_nullable
as String?,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,experience: freezed == experience ? _self.experience : experience // ignore: cast_nullable_to_non_nullable
as String?,availability: freezed == availability ? _self.availability : availability // ignore: cast_nullable_to_non_nullable
as String?,commitment: freezed == commitment ? _self.commitment : commitment // ignore: cast_nullable_to_non_nullable
as String?,activeQuests: null == activeQuests ? _self._activeQuests : activeQuests // ignore: cast_nullable_to_non_nullable
as List<String>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
