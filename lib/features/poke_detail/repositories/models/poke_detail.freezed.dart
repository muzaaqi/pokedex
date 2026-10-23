// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'poke_detail.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PokeStat {

 String get name; int get value;
/// Create a copy of PokeStat
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PokeStatCopyWith<PokeStat> get copyWith => _$PokeStatCopyWithImpl<PokeStat>(this as PokeStat, _$identity);

  /// Serializes this PokeStat to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PokeStat;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PokeStat&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.value, _this.value) || other.value == _this.value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PokeStat;
  return Object.hash(runtimeType,_this.name,_this.value);
}

@override
String toString() {
  final _this = this as PokeStat;
  return 'PokeStat(name: ${_this.name}, value: ${_this.value})';
}


}

/// @nodoc
abstract mixin class $PokeStatCopyWith<$Res>  {
  factory $PokeStatCopyWith(PokeStat value, $Res Function(PokeStat) _then) = _$PokeStatCopyWithImpl;
@useResult
$Res call({
 String name, int value
});




}
/// @nodoc
class _$PokeStatCopyWithImpl<$Res>
    implements $PokeStatCopyWith<$Res> {
  _$PokeStatCopyWithImpl(this._self, this._then);

  final PokeStat _self;
  final $Res Function(PokeStat) _then;

/// Create a copy of PokeStat
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? value = null,}) {
  return _then(PokeStat(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PokeStat].
extension PokeStatPatterns on PokeStat {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PokeStat value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PokeStat() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PokeStat value)  $default,){
final _that = this;
switch (_that) {
case _PokeStat():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PokeStat value)?  $default,){
final _that = this;
switch (_that) {
case _PokeStat() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  int value)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PokeStat() when $default != null:
return $default(_that.name,_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  int value)  $default,) {final _that = this;
switch (_that) {
case _PokeStat():
return $default(_that.name,_that.value);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  int value)?  $default,) {final _that = this;
switch (_that) {
case _PokeStat() when $default != null:
return $default(_that.name,_that.value);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PokeStat implements PokeStat {
  const _PokeStat({required this.name, required this.value});
  factory _PokeStat.fromJson(Map<String, dynamic> json) => _$PokeStatFromJson(json);

@override final  String name;
@override final  int value;

/// Create a copy of PokeStat
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PokeStatCopyWith<_PokeStat> get copyWith => __$PokeStatCopyWithImpl<_PokeStat>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PokeStatToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PokeStat&&(identical(other.name, name) || other.name == name)&&(identical(other.value, value) || other.value == value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,value);
}

@override
String toString() {
    return 'PokeStat(name: $name, value: $value)';
}


}

/// @nodoc
abstract mixin class _$PokeStatCopyWith<$Res> implements $PokeStatCopyWith<$Res> {
  factory _$PokeStatCopyWith(_PokeStat value, $Res Function(_PokeStat) _then) = __$PokeStatCopyWithImpl;
@override @useResult
$Res call({
 String name, int value
});




}
/// @nodoc
class __$PokeStatCopyWithImpl<$Res>
    implements _$PokeStatCopyWith<$Res> {
  __$PokeStatCopyWithImpl(this._self, this._then);

  final _PokeStat _self;
  final $Res Function(_PokeStat) _then;

/// Create a copy of PokeStat
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? value = null,}) {
  return _then(_PokeStat(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$PokeEvoMember {

 int get id; String get name;
/// Create a copy of PokeEvoMember
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PokeEvoMemberCopyWith<PokeEvoMember> get copyWith => _$PokeEvoMemberCopyWithImpl<PokeEvoMember>(this as PokeEvoMember, _$identity);

  /// Serializes this PokeEvoMember to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PokeEvoMember;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PokeEvoMember&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PokeEvoMember;
  return Object.hash(runtimeType,_this.id,_this.name);
}

@override
String toString() {
  final _this = this as PokeEvoMember;
  return 'PokeEvoMember(id: ${_this.id}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $PokeEvoMemberCopyWith<$Res>  {
  factory $PokeEvoMemberCopyWith(PokeEvoMember value, $Res Function(PokeEvoMember) _then) = _$PokeEvoMemberCopyWithImpl;
@useResult
$Res call({
 int id, String name
});




}
/// @nodoc
class _$PokeEvoMemberCopyWithImpl<$Res>
    implements $PokeEvoMemberCopyWith<$Res> {
  _$PokeEvoMemberCopyWithImpl(this._self, this._then);

  final PokeEvoMember _self;
  final $Res Function(PokeEvoMember) _then;

/// Create a copy of PokeEvoMember
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,}) {
  return _then(PokeEvoMember(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PokeEvoMember].
extension PokeEvoMemberPatterns on PokeEvoMember {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PokeEvoMember value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PokeEvoMember() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PokeEvoMember value)  $default,){
final _that = this;
switch (_that) {
case _PokeEvoMember():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PokeEvoMember value)?  $default,){
final _that = this;
switch (_that) {
case _PokeEvoMember() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PokeEvoMember() when $default != null:
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name)  $default,) {final _that = this;
switch (_that) {
case _PokeEvoMember():
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name)?  $default,) {final _that = this;
switch (_that) {
case _PokeEvoMember() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PokeEvoMember implements PokeEvoMember {
  const _PokeEvoMember({required this.id, required this.name});
  factory _PokeEvoMember.fromJson(Map<String, dynamic> json) => _$PokeEvoMemberFromJson(json);

@override final  int id;
@override final  String name;

/// Create a copy of PokeEvoMember
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PokeEvoMemberCopyWith<_PokeEvoMember> get copyWith => __$PokeEvoMemberCopyWithImpl<_PokeEvoMember>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PokeEvoMemberToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PokeEvoMember&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name);
}

@override
String toString() {
    return 'PokeEvoMember(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$PokeEvoMemberCopyWith<$Res> implements $PokeEvoMemberCopyWith<$Res> {
  factory _$PokeEvoMemberCopyWith(_PokeEvoMember value, $Res Function(_PokeEvoMember) _then) = __$PokeEvoMemberCopyWithImpl;
@override @useResult
$Res call({
 int id, String name
});




}
/// @nodoc
class __$PokeEvoMemberCopyWithImpl<$Res>
    implements _$PokeEvoMemberCopyWith<$Res> {
  __$PokeEvoMemberCopyWithImpl(this._self, this._then);

  final _PokeEvoMember _self;
  final $Res Function(_PokeEvoMember) _then;

/// Create a copy of PokeEvoMember
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,}) {
  return _then(_PokeEvoMember(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$PokeDetail {

 int get id; String get name; List<String> get types; double get heightM; double get weightKg; List<String> get abilities; List<PokeStat> get stats; String get colorName; String? get genus; String? get description; String? get evolutionChainUrl;
/// Create a copy of PokeDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PokeDetailCopyWith<PokeDetail> get copyWith => _$PokeDetailCopyWithImpl<PokeDetail>(this as PokeDetail, _$identity);

  /// Serializes this PokeDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PokeDetail;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PokeDetail&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&const DeepCollectionEquality().equals(other.types, _this.types)&&(identical(other.heightM, _this.heightM) || other.heightM == _this.heightM)&&(identical(other.weightKg, _this.weightKg) || other.weightKg == _this.weightKg)&&const DeepCollectionEquality().equals(other.abilities, _this.abilities)&&const DeepCollectionEquality().equals(other.stats, _this.stats)&&(identical(other.colorName, _this.colorName) || other.colorName == _this.colorName)&&(identical(other.genus, _this.genus) || other.genus == _this.genus)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.evolutionChainUrl, _this.evolutionChainUrl) || other.evolutionChainUrl == _this.evolutionChainUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PokeDetail;
  return Object.hash(runtimeType,_this.id,_this.name,const DeepCollectionEquality().hash(_this.types),_this.heightM,_this.weightKg,const DeepCollectionEquality().hash(_this.abilities),const DeepCollectionEquality().hash(_this.stats),_this.colorName,_this.genus,_this.description,_this.evolutionChainUrl);
}

@override
String toString() {
  final _this = this as PokeDetail;
  return 'PokeDetail(id: ${_this.id}, name: ${_this.name}, types: ${_this.types}, heightM: ${_this.heightM}, weightKg: ${_this.weightKg}, abilities: ${_this.abilities}, stats: ${_this.stats}, colorName: ${_this.colorName}, genus: ${_this.genus}, description: ${_this.description}, evolutionChainUrl: ${_this.evolutionChainUrl})';
}


}

/// @nodoc
abstract mixin class $PokeDetailCopyWith<$Res>  {
  factory $PokeDetailCopyWith(PokeDetail value, $Res Function(PokeDetail) _then) = _$PokeDetailCopyWithImpl;
@useResult
$Res call({
 int id, String name, List<String> types, double heightM, double weightKg, List<String> abilities, List<PokeStat> stats, String colorName, String? genus, String? description, String? evolutionChainUrl
});




}
/// @nodoc
class _$PokeDetailCopyWithImpl<$Res>
    implements $PokeDetailCopyWith<$Res> {
  _$PokeDetailCopyWithImpl(this._self, this._then);

  final PokeDetail _self;
  final $Res Function(PokeDetail) _then;

/// Create a copy of PokeDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? types = null,Object? heightM = null,Object? weightKg = null,Object? abilities = null,Object? stats = null,Object? colorName = null,Object? genus = freezed,Object? description = freezed,Object? evolutionChainUrl = freezed,}) {
  return _then(PokeDetail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,types: null == types ? _self.types : types // ignore: cast_nullable_to_non_nullable
as List<String>,heightM: null == heightM ? _self.heightM : heightM // ignore: cast_nullable_to_non_nullable
as double,weightKg: null == weightKg ? _self.weightKg : weightKg // ignore: cast_nullable_to_non_nullable
as double,abilities: null == abilities ? _self.abilities : abilities // ignore: cast_nullable_to_non_nullable
as List<String>,stats: null == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as List<PokeStat>,colorName: null == colorName ? _self.colorName : colorName // ignore: cast_nullable_to_non_nullable
as String,genus: freezed == genus ? _self.genus : genus // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,evolutionChainUrl: freezed == evolutionChainUrl ? _self.evolutionChainUrl : evolutionChainUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PokeDetail].
extension PokeDetailPatterns on PokeDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PokeDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PokeDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PokeDetail value)  $default,){
final _that = this;
switch (_that) {
case _PokeDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PokeDetail value)?  $default,){
final _that = this;
switch (_that) {
case _PokeDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  List<String> types,  double heightM,  double weightKg,  List<String> abilities,  List<PokeStat> stats,  String colorName,  String? genus,  String? description,  String? evolutionChainUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PokeDetail() when $default != null:
return $default(_that.id,_that.name,_that.types,_that.heightM,_that.weightKg,_that.abilities,_that.stats,_that.colorName,_that.genus,_that.description,_that.evolutionChainUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  List<String> types,  double heightM,  double weightKg,  List<String> abilities,  List<PokeStat> stats,  String colorName,  String? genus,  String? description,  String? evolutionChainUrl)  $default,) {final _that = this;
switch (_that) {
case _PokeDetail():
return $default(_that.id,_that.name,_that.types,_that.heightM,_that.weightKg,_that.abilities,_that.stats,_that.colorName,_that.genus,_that.description,_that.evolutionChainUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  List<String> types,  double heightM,  double weightKg,  List<String> abilities,  List<PokeStat> stats,  String colorName,  String? genus,  String? description,  String? evolutionChainUrl)?  $default,) {final _that = this;
switch (_that) {
case _PokeDetail() when $default != null:
return $default(_that.id,_that.name,_that.types,_that.heightM,_that.weightKg,_that.abilities,_that.stats,_that.colorName,_that.genus,_that.description,_that.evolutionChainUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PokeDetail extends PokeDetail {
  const _PokeDetail({required this.id, required this.name, required  List<String> types, required this.heightM, required this.weightKg, required  List<String> abilities, required  List<PokeStat> stats, required this.colorName, this.genus, this.description, this.evolutionChainUrl}): _types = types,_abilities = abilities,_stats = stats,super._();
  factory _PokeDetail.fromJson(Map<String, dynamic> json) => _$PokeDetailFromJson(json);

@override final  int id;
@override final  String name;
 final  List<String> _types;
@override List<String> get types {
  if (_types is EqualUnmodifiableListView) return _types;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_types);
}

@override final  double heightM;
@override final  double weightKg;
 final  List<String> _abilities;
@override List<String> get abilities {
  if (_abilities is EqualUnmodifiableListView) return _abilities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_abilities);
}

 final  List<PokeStat> _stats;
@override List<PokeStat> get stats {
  if (_stats is EqualUnmodifiableListView) return _stats;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_stats);
}

@override final  String colorName;
@override final  String? genus;
@override final  String? description;
@override final  String? evolutionChainUrl;

/// Create a copy of PokeDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PokeDetailCopyWith<_PokeDetail> get copyWith => __$PokeDetailCopyWithImpl<_PokeDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PokeDetailToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PokeDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.types, _types)&&(identical(other.heightM, heightM) || other.heightM == heightM)&&(identical(other.weightKg, weightKg) || other.weightKg == weightKg)&&const DeepCollectionEquality().equals(other.abilities, _abilities)&&const DeepCollectionEquality().equals(other.stats, _stats)&&(identical(other.colorName, colorName) || other.colorName == colorName)&&(identical(other.genus, genus) || other.genus == genus)&&(identical(other.description, description) || other.description == description)&&(identical(other.evolutionChainUrl, evolutionChainUrl) || other.evolutionChainUrl == evolutionChainUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,const DeepCollectionEquality().hash(_types),heightM,weightKg,const DeepCollectionEquality().hash(_abilities),const DeepCollectionEquality().hash(_stats),colorName,genus,description,evolutionChainUrl);
}

@override
String toString() {
    return 'PokeDetail(id: $id, name: $name, types: $types, heightM: $heightM, weightKg: $weightKg, abilities: $abilities, stats: $stats, colorName: $colorName, genus: $genus, description: $description, evolutionChainUrl: $evolutionChainUrl)';
}


}

/// @nodoc
abstract mixin class _$PokeDetailCopyWith<$Res> implements $PokeDetailCopyWith<$Res> {
  factory _$PokeDetailCopyWith(_PokeDetail value, $Res Function(_PokeDetail) _then) = __$PokeDetailCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, List<String> types, double heightM, double weightKg, List<String> abilities, List<PokeStat> stats, String colorName, String? genus, String? description, String? evolutionChainUrl
});




}
/// @nodoc
class __$PokeDetailCopyWithImpl<$Res>
    implements _$PokeDetailCopyWith<$Res> {
  __$PokeDetailCopyWithImpl(this._self, this._then);

  final _PokeDetail _self;
  final $Res Function(_PokeDetail) _then;

/// Create a copy of PokeDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? types = null,Object? heightM = null,Object? weightKg = null,Object? abilities = null,Object? stats = null,Object? colorName = null,Object? genus = freezed,Object? description = freezed,Object? evolutionChainUrl = freezed,}) {
  return _then(_PokeDetail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,types: null == types ? _self._types : types // ignore: cast_nullable_to_non_nullable
as List<String>,heightM: null == heightM ? _self.heightM : heightM // ignore: cast_nullable_to_non_nullable
as double,weightKg: null == weightKg ? _self.weightKg : weightKg // ignore: cast_nullable_to_non_nullable
as double,abilities: null == abilities ? _self._abilities : abilities // ignore: cast_nullable_to_non_nullable
as List<String>,stats: null == stats ? _self._stats : stats // ignore: cast_nullable_to_non_nullable
as List<PokeStat>,colorName: null == colorName ? _self.colorName : colorName // ignore: cast_nullable_to_non_nullable
as String,genus: freezed == genus ? _self.genus : genus // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,evolutionChainUrl: freezed == evolutionChainUrl ? _self.evolutionChainUrl : evolutionChainUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
