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
 DateTime? get startDate; DateTime? get endDate; String? get prizePool;
/// Create a copy of Hackathon
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HackathonCopyWith<Hackathon> get copyWith => _$HackathonCopyWithImpl<Hackathon>(this as Hackathon, _$identity);

  /// Serializes this Hackathon to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Hackathon&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.prizePool, prizePool) || other.prizePool == prizePool));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,description,status,createdBy,startDate,endDate,prizePool);

@override
String toString() {
  return 'Hackathon(id: $id, title: $title, description: $description, status: $status, createdBy: $createdBy, startDate: $startDate, endDate: $endDate, prizePool: $prizePool)';
}


}

/// @nodoc
abstract mixin class $HackathonCopyWith<$Res>  {
  factory $HackathonCopyWith(Hackathon value, $Res Function(Hackathon) _then) = _$HackathonCopyWithImpl;
@useResult
$Res call({
 String id, String title, String? description, String status, String createdBy, DateTime? startDate, DateTime? endDate, String? prizePool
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
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? description = freezed,Object? status = null,Object? createdBy = null,Object? startDate = freezed,Object? endDate = freezed,Object? prizePool = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,createdBy: null == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime?,prizePool: freezed == prizePool ? _self.prizePool : prizePool // ignore: cast_nullable_to_non_nullable
as String?,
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String? description,  String status,  String createdBy,  DateTime? startDate,  DateTime? endDate,  String? prizePool)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Hackathon() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.status,_that.createdBy,_that.startDate,_that.endDate,_that.prizePool);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String? description,  String status,  String createdBy,  DateTime? startDate,  DateTime? endDate,  String? prizePool)  $default,) {final _that = this;
switch (_that) {
case _Hackathon():
return $default(_that.id,_that.title,_that.description,_that.status,_that.createdBy,_that.startDate,_that.endDate,_that.prizePool);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String? description,  String status,  String createdBy,  DateTime? startDate,  DateTime? endDate,  String? prizePool)?  $default,) {final _that = this;
switch (_that) {
case _Hackathon() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.status,_that.createdBy,_that.startDate,_that.endDate,_that.prizePool);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Hackathon implements Hackathon {
  const _Hackathon({required this.id, required this.title, this.description, this.status = 'upcoming', required this.createdBy, this.startDate, this.endDate, this.prizePool});
  factory _Hackathon.fromJson(Map<String, dynamic> json) => _$HackathonFromJson(json);

@override final  String id;
@override final  String title;
@override final  String? description;
@override@JsonKey() final  String status;
// 'upcoming', 'active', 'past'
@override final  String createdBy;
// admin userId
@override final  DateTime? startDate;
@override final  DateTime? endDate;
@override final  String? prizePool;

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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Hackathon&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.prizePool, prizePool) || other.prizePool == prizePool));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,description,status,createdBy,startDate,endDate,prizePool);

@override
String toString() {
  return 'Hackathon(id: $id, title: $title, description: $description, status: $status, createdBy: $createdBy, startDate: $startDate, endDate: $endDate, prizePool: $prizePool)';
}


}

/// @nodoc
abstract mixin class _$HackathonCopyWith<$Res> implements $HackathonCopyWith<$Res> {
  factory _$HackathonCopyWith(_Hackathon value, $Res Function(_Hackathon) _then) = __$HackathonCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String? description, String status, String createdBy, DateTime? startDate, DateTime? endDate, String? prizePool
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
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? description = freezed,Object? status = null,Object? createdBy = null,Object? startDate = freezed,Object? endDate = freezed,Object? prizePool = freezed,}) {
  return _then(_Hackathon(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,createdBy: null == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime?,prizePool: freezed == prizePool ? _self.prizePool : prizePool // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
