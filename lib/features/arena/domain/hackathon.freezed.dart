// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'hackathon.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Hackathon {

 String get id; String get title; String? get description; String get status;// 'upcoming', 'active', 'past'
 String get createdBy;// admin userId
// Basic Info
 String? get organizerName; String get mode;// Timeline
@TimestampConverter() DateTime? get registrationStartDate;@TimestampConverter() DateTime? get registrationEndDate;@TimestampConverter() DateTime? get startDate;@TimestampConverter() DateTime? get endDate;// Team Rules
 int get minTeamSize; int get maxTeamSize; List<String> get allowedRoles;// Details & Metadata
 String? get location; String? get prizePool; String? get difficulty; List<String> get tags;// Links & Resources
 String? get registrationLink; String? get websiteLink; String? get discordLink;// Media
 String? get bannerUrl; String? get logoUrl; List<String> get registeredTeamIds; String? get results;@TimestampConverter() DateTime? get createdAt;
/// Create a copy of Hackathon
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HackathonCopyWith<Hackathon> get copyWith => _$HackathonCopyWithImpl<Hackathon>(this as Hackathon, _$identity);

  /// Serializes this Hackathon to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Hackathon&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.organizerName, organizerName) || other.organizerName == organizerName)&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.registrationStartDate, registrationStartDate) || other.registrationStartDate == registrationStartDate)&&(identical(other.registrationEndDate, registrationEndDate) || other.registrationEndDate == registrationEndDate)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.minTeamSize, minTeamSize) || other.minTeamSize == minTeamSize)&&(identical(other.maxTeamSize, maxTeamSize) || other.maxTeamSize == maxTeamSize)&&const DeepCollectionEquality().equals(other.allowedRoles, allowedRoles)&&(identical(other.location, location) || other.location == location)&&(identical(other.prizePool, prizePool) || other.prizePool == prizePool)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&const DeepCollectionEquality().equals(other.tags, tags)&&(identical(other.registrationLink, registrationLink) || other.registrationLink == registrationLink)&&(identical(other.websiteLink, websiteLink) || other.websiteLink == websiteLink)&&(identical(other.discordLink, discordLink) || other.discordLink == discordLink)&&(identical(other.bannerUrl, bannerUrl) || other.bannerUrl == bannerUrl)&&(identical(other.logoUrl, logoUrl) || other.logoUrl == logoUrl)&&const DeepCollectionEquality().equals(other.registeredTeamIds, registeredTeamIds)&&(identical(other.results, results) || other.results == results)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,title,description,status,createdBy,organizerName,mode,registrationStartDate,registrationEndDate,startDate,endDate,minTeamSize,maxTeamSize,const DeepCollectionEquality().hash(allowedRoles),location,prizePool,difficulty,const DeepCollectionEquality().hash(tags),registrationLink,websiteLink,discordLink,bannerUrl,logoUrl,const DeepCollectionEquality().hash(registeredTeamIds),results,createdAt]);

@override
String toString() {
  return 'Hackathon(id: $id, title: $title, description: $description, status: $status, createdBy: $createdBy, organizerName: $organizerName, mode: $mode, registrationStartDate: $registrationStartDate, registrationEndDate: $registrationEndDate, startDate: $startDate, endDate: $endDate, minTeamSize: $minTeamSize, maxTeamSize: $maxTeamSize, allowedRoles: $allowedRoles, location: $location, prizePool: $prizePool, difficulty: $difficulty, tags: $tags, registrationLink: $registrationLink, websiteLink: $websiteLink, discordLink: $discordLink, bannerUrl: $bannerUrl, logoUrl: $logoUrl, registeredTeamIds: $registeredTeamIds, results: $results, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $HackathonCopyWith<$Res>  {
  factory $HackathonCopyWith(Hackathon value, $Res Function(Hackathon) _then) = _$HackathonCopyWithImpl;
@useResult
$Res call({
 String id, String title, String? description, String status, String createdBy, String? organizerName, String mode,@TimestampConverter() DateTime? registrationStartDate,@TimestampConverter() DateTime? registrationEndDate,@TimestampConverter() DateTime? startDate,@TimestampConverter() DateTime? endDate, int minTeamSize, int maxTeamSize, List<String> allowedRoles, String? location, String? prizePool, String? difficulty, List<String> tags, String? registrationLink, String? websiteLink, String? discordLink, String? bannerUrl, String? logoUrl, List<String> registeredTeamIds, String? results,@TimestampConverter() DateTime? createdAt
});




}
/// @nodoc
class _$HackathonCopyWithImpl<$Res>
    implements $HackathonCopyWith<$Res> {
  _$HackathonCopyWithImpl(this._self, this._then);

  final Hackathon _self;
  final $Res Function(Hackathon) _then;

/// Create a copy of Hackathon
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? description = freezed,Object? status = null,Object? createdBy = null,Object? organizerName = freezed,Object? mode = null,Object? registrationStartDate = freezed,Object? registrationEndDate = freezed,Object? startDate = freezed,Object? endDate = freezed,Object? minTeamSize = null,Object? maxTeamSize = null,Object? allowedRoles = null,Object? location = freezed,Object? prizePool = freezed,Object? difficulty = freezed,Object? tags = null,Object? registrationLink = freezed,Object? websiteLink = freezed,Object? discordLink = freezed,Object? bannerUrl = freezed,Object? logoUrl = freezed,Object? registeredTeamIds = null,Object? results = freezed,Object? createdAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,createdBy: null == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String,organizerName: freezed == organizerName ? _self.organizerName : organizerName // ignore: cast_nullable_to_non_nullable
as String?,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as String,registrationStartDate: freezed == registrationStartDate ? _self.registrationStartDate : registrationStartDate // ignore: cast_nullable_to_non_nullable
as DateTime?,registrationEndDate: freezed == registrationEndDate ? _self.registrationEndDate : registrationEndDate // ignore: cast_nullable_to_non_nullable
as DateTime?,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime?,minTeamSize: null == minTeamSize ? _self.minTeamSize : minTeamSize // ignore: cast_nullable_to_non_nullable
as int,maxTeamSize: null == maxTeamSize ? _self.maxTeamSize : maxTeamSize // ignore: cast_nullable_to_non_nullable
as int,allowedRoles: null == allowedRoles ? _self.allowedRoles : allowedRoles // ignore: cast_nullable_to_non_nullable
as List<String>,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String?,prizePool: freezed == prizePool ? _self.prizePool : prizePool // ignore: cast_nullable_to_non_nullable
as String?,difficulty: freezed == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as String?,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,registrationLink: freezed == registrationLink ? _self.registrationLink : registrationLink // ignore: cast_nullable_to_non_nullable
as String?,websiteLink: freezed == websiteLink ? _self.websiteLink : websiteLink // ignore: cast_nullable_to_non_nullable
as String?,discordLink: freezed == discordLink ? _self.discordLink : discordLink // ignore: cast_nullable_to_non_nullable
as String?,bannerUrl: freezed == bannerUrl ? _self.bannerUrl : bannerUrl // ignore: cast_nullable_to_non_nullable
as String?,logoUrl: freezed == logoUrl ? _self.logoUrl : logoUrl // ignore: cast_nullable_to_non_nullable
as String?,registeredTeamIds: null == registeredTeamIds ? _self.registeredTeamIds : registeredTeamIds // ignore: cast_nullable_to_non_nullable
as List<String>,results: freezed == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [Hackathon].
extension HackathonPatterns on Hackathon {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Hackathon value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Hackathon() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Hackathon value)  $default,){
final _that = this;
switch (_that) {
case _Hackathon():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Hackathon value)?  $default,){
final _that = this;
switch (_that) {
case _Hackathon() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String? description,  String status,  String createdBy,  String? organizerName,  String mode, @TimestampConverter()  DateTime? registrationStartDate, @TimestampConverter()  DateTime? registrationEndDate, @TimestampConverter()  DateTime? startDate, @TimestampConverter()  DateTime? endDate,  int minTeamSize,  int maxTeamSize,  List<String> allowedRoles,  String? location,  String? prizePool,  String? difficulty,  List<String> tags,  String? registrationLink,  String? websiteLink,  String? discordLink,  String? bannerUrl,  String? logoUrl,  List<String> registeredTeamIds,  String? results, @TimestampConverter()  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Hackathon() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.status,_that.createdBy,_that.organizerName,_that.mode,_that.registrationStartDate,_that.registrationEndDate,_that.startDate,_that.endDate,_that.minTeamSize,_that.maxTeamSize,_that.allowedRoles,_that.location,_that.prizePool,_that.difficulty,_that.tags,_that.registrationLink,_that.websiteLink,_that.discordLink,_that.bannerUrl,_that.logoUrl,_that.registeredTeamIds,_that.results,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String? description,  String status,  String createdBy,  String? organizerName,  String mode, @TimestampConverter()  DateTime? registrationStartDate, @TimestampConverter()  DateTime? registrationEndDate, @TimestampConverter()  DateTime? startDate, @TimestampConverter()  DateTime? endDate,  int minTeamSize,  int maxTeamSize,  List<String> allowedRoles,  String? location,  String? prizePool,  String? difficulty,  List<String> tags,  String? registrationLink,  String? websiteLink,  String? discordLink,  String? bannerUrl,  String? logoUrl,  List<String> registeredTeamIds,  String? results, @TimestampConverter()  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _Hackathon():
return $default(_that.id,_that.title,_that.description,_that.status,_that.createdBy,_that.organizerName,_that.mode,_that.registrationStartDate,_that.registrationEndDate,_that.startDate,_that.endDate,_that.minTeamSize,_that.maxTeamSize,_that.allowedRoles,_that.location,_that.prizePool,_that.difficulty,_that.tags,_that.registrationLink,_that.websiteLink,_that.discordLink,_that.bannerUrl,_that.logoUrl,_that.registeredTeamIds,_that.results,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String? description,  String status,  String createdBy,  String? organizerName,  String mode, @TimestampConverter()  DateTime? registrationStartDate, @TimestampConverter()  DateTime? registrationEndDate, @TimestampConverter()  DateTime? startDate, @TimestampConverter()  DateTime? endDate,  int minTeamSize,  int maxTeamSize,  List<String> allowedRoles,  String? location,  String? prizePool,  String? difficulty,  List<String> tags,  String? registrationLink,  String? websiteLink,  String? discordLink,  String? bannerUrl,  String? logoUrl,  List<String> registeredTeamIds,  String? results, @TimestampConverter()  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _Hackathon() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.status,_that.createdBy,_that.organizerName,_that.mode,_that.registrationStartDate,_that.registrationEndDate,_that.startDate,_that.endDate,_that.minTeamSize,_that.maxTeamSize,_that.allowedRoles,_that.location,_that.prizePool,_that.difficulty,_that.tags,_that.registrationLink,_that.websiteLink,_that.discordLink,_that.bannerUrl,_that.logoUrl,_that.registeredTeamIds,_that.results,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Hackathon implements Hackathon {
  const _Hackathon({required this.id, required this.title, this.description, this.status = 'upcoming', this.createdBy = 'admin', this.organizerName, this.mode = 'Online', @TimestampConverter() this.registrationStartDate, @TimestampConverter() this.registrationEndDate, @TimestampConverter() this.startDate, @TimestampConverter() this.endDate, this.minTeamSize = 1, this.maxTeamSize = 5, final  List<String> allowedRoles = const [], this.location, this.prizePool, this.difficulty, final  List<String> tags = const [], this.registrationLink, this.websiteLink, this.discordLink, this.bannerUrl, this.logoUrl, final  List<String> registeredTeamIds = const [], this.results, @TimestampConverter() this.createdAt}): _allowedRoles = allowedRoles,_tags = tags,_registeredTeamIds = registeredTeamIds;
  factory _Hackathon.fromJson(Map<String, dynamic> json) => _$HackathonFromJson(json);

@override final  String id;
@override final  String title;
@override final  String? description;
@override@JsonKey() final  String status;
// 'upcoming', 'active', 'past'
@override@JsonKey() final  String createdBy;
// admin userId
// Basic Info
@override final  String? organizerName;
@override@JsonKey() final  String mode;
// Timeline
@override@TimestampConverter() final  DateTime? registrationStartDate;
@override@TimestampConverter() final  DateTime? registrationEndDate;
@override@TimestampConverter() final  DateTime? startDate;
@override@TimestampConverter() final  DateTime? endDate;
// Team Rules
@override@JsonKey() final  int minTeamSize;
@override@JsonKey() final  int maxTeamSize;
 final  List<String> _allowedRoles;
@override@JsonKey() List<String> get allowedRoles {
  if (_allowedRoles is EqualUnmodifiableListView) return _allowedRoles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_allowedRoles);
}

// Details & Metadata
@override final  String? location;
@override final  String? prizePool;
@override final  String? difficulty;
 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

// Links & Resources
@override final  String? registrationLink;
@override final  String? websiteLink;
@override final  String? discordLink;
// Media
@override final  String? bannerUrl;
@override final  String? logoUrl;
 final  List<String> _registeredTeamIds;
@override@JsonKey() List<String> get registeredTeamIds {
  if (_registeredTeamIds is EqualUnmodifiableListView) return _registeredTeamIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_registeredTeamIds);
}

@override final  String? results;
@override@TimestampConverter() final  DateTime? createdAt;

/// Create a copy of Hackathon
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HackathonCopyWith<_Hackathon> get copyWith => __$HackathonCopyWithImpl<_Hackathon>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HackathonToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Hackathon&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.organizerName, organizerName) || other.organizerName == organizerName)&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.registrationStartDate, registrationStartDate) || other.registrationStartDate == registrationStartDate)&&(identical(other.registrationEndDate, registrationEndDate) || other.registrationEndDate == registrationEndDate)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.minTeamSize, minTeamSize) || other.minTeamSize == minTeamSize)&&(identical(other.maxTeamSize, maxTeamSize) || other.maxTeamSize == maxTeamSize)&&const DeepCollectionEquality().equals(other._allowedRoles, _allowedRoles)&&(identical(other.location, location) || other.location == location)&&(identical(other.prizePool, prizePool) || other.prizePool == prizePool)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&const DeepCollectionEquality().equals(other._tags, _tags)&&(identical(other.registrationLink, registrationLink) || other.registrationLink == registrationLink)&&(identical(other.websiteLink, websiteLink) || other.websiteLink == websiteLink)&&(identical(other.discordLink, discordLink) || other.discordLink == discordLink)&&(identical(other.bannerUrl, bannerUrl) || other.bannerUrl == bannerUrl)&&(identical(other.logoUrl, logoUrl) || other.logoUrl == logoUrl)&&const DeepCollectionEquality().equals(other._registeredTeamIds, _registeredTeamIds)&&(identical(other.results, results) || other.results == results)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,title,description,status,createdBy,organizerName,mode,registrationStartDate,registrationEndDate,startDate,endDate,minTeamSize,maxTeamSize,const DeepCollectionEquality().hash(_allowedRoles),location,prizePool,difficulty,const DeepCollectionEquality().hash(_tags),registrationLink,websiteLink,discordLink,bannerUrl,logoUrl,const DeepCollectionEquality().hash(_registeredTeamIds),results,createdAt]);

@override
String toString() {
  return 'Hackathon(id: $id, title: $title, description: $description, status: $status, createdBy: $createdBy, organizerName: $organizerName, mode: $mode, registrationStartDate: $registrationStartDate, registrationEndDate: $registrationEndDate, startDate: $startDate, endDate: $endDate, minTeamSize: $minTeamSize, maxTeamSize: $maxTeamSize, allowedRoles: $allowedRoles, location: $location, prizePool: $prizePool, difficulty: $difficulty, tags: $tags, registrationLink: $registrationLink, websiteLink: $websiteLink, discordLink: $discordLink, bannerUrl: $bannerUrl, logoUrl: $logoUrl, registeredTeamIds: $registeredTeamIds, results: $results, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$HackathonCopyWith<$Res> implements $HackathonCopyWith<$Res> {
  factory _$HackathonCopyWith(_Hackathon value, $Res Function(_Hackathon) _then) = __$HackathonCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String? description, String status, String createdBy, String? organizerName, String mode,@TimestampConverter() DateTime? registrationStartDate,@TimestampConverter() DateTime? registrationEndDate,@TimestampConverter() DateTime? startDate,@TimestampConverter() DateTime? endDate, int minTeamSize, int maxTeamSize, List<String> allowedRoles, String? location, String? prizePool, String? difficulty, List<String> tags, String? registrationLink, String? websiteLink, String? discordLink, String? bannerUrl, String? logoUrl, List<String> registeredTeamIds, String? results,@TimestampConverter() DateTime? createdAt
});




}
/// @nodoc
class __$HackathonCopyWithImpl<$Res>
    implements _$HackathonCopyWith<$Res> {
  __$HackathonCopyWithImpl(this._self, this._then);

  final _Hackathon _self;
  final $Res Function(_Hackathon) _then;

/// Create a copy of Hackathon
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? description = freezed,Object? status = null,Object? createdBy = null,Object? organizerName = freezed,Object? mode = null,Object? registrationStartDate = freezed,Object? registrationEndDate = freezed,Object? startDate = freezed,Object? endDate = freezed,Object? minTeamSize = null,Object? maxTeamSize = null,Object? allowedRoles = null,Object? location = freezed,Object? prizePool = freezed,Object? difficulty = freezed,Object? tags = null,Object? registrationLink = freezed,Object? websiteLink = freezed,Object? discordLink = freezed,Object? bannerUrl = freezed,Object? logoUrl = freezed,Object? registeredTeamIds = null,Object? results = freezed,Object? createdAt = freezed,}) {
  return _then(_Hackathon(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,createdBy: null == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String,organizerName: freezed == organizerName ? _self.organizerName : organizerName // ignore: cast_nullable_to_non_nullable
as String?,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as String,registrationStartDate: freezed == registrationStartDate ? _self.registrationStartDate : registrationStartDate // ignore: cast_nullable_to_non_nullable
as DateTime?,registrationEndDate: freezed == registrationEndDate ? _self.registrationEndDate : registrationEndDate // ignore: cast_nullable_to_non_nullable
as DateTime?,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime?,minTeamSize: null == minTeamSize ? _self.minTeamSize : minTeamSize // ignore: cast_nullable_to_non_nullable
as int,maxTeamSize: null == maxTeamSize ? _self.maxTeamSize : maxTeamSize // ignore: cast_nullable_to_non_nullable
as int,allowedRoles: null == allowedRoles ? _self._allowedRoles : allowedRoles // ignore: cast_nullable_to_non_nullable
as List<String>,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String?,prizePool: freezed == prizePool ? _self.prizePool : prizePool // ignore: cast_nullable_to_non_nullable
as String?,difficulty: freezed == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as String?,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,registrationLink: freezed == registrationLink ? _self.registrationLink : registrationLink // ignore: cast_nullable_to_non_nullable
as String?,websiteLink: freezed == websiteLink ? _self.websiteLink : websiteLink // ignore: cast_nullable_to_non_nullable
as String?,discordLink: freezed == discordLink ? _self.discordLink : discordLink // ignore: cast_nullable_to_non_nullable
as String?,bannerUrl: freezed == bannerUrl ? _self.bannerUrl : bannerUrl // ignore: cast_nullable_to_non_nullable
as String?,logoUrl: freezed == logoUrl ? _self.logoUrl : logoUrl // ignore: cast_nullable_to_non_nullable
as String?,registeredTeamIds: null == registeredTeamIds ? _self._registeredTeamIds : registeredTeamIds // ignore: cast_nullable_to_non_nullable
as List<String>,results: freezed == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
