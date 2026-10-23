// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'poke_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PokeSummary {

 int get id; List<String> get types; double get heightM; double get weightKg; String get colorName;
/// Create a copy of PokeSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PokeSummaryCopyWith<PokeSummary> get copyWith => _$PokeSummaryCopyWithImpl<PokeSummary>(this as PokeSummary, _$identity);

  /// Serializes this PokeSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PokeSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PokeSummary&&(identical(other.id, _this.id) || other.id == _this.id)&&const DeepCollectionEquality().equals(other.types, _this.types)&&(identical(other.heightM, _this.heightM) || other.heightM == _this.heightM)&&(identical(other.weightKg, _this.weightKg) || other.weightKg == _this.weightKg)&&(identical(other.colorName, _this.colorName) || other.colorName == _this.colorName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PokeSummary;
  return Object.hash(runtimeType,_this.id,const DeepCollectionEquality().hash(_this.types),_this.heightM,_this.weightKg,_this.colorName);
}

@override
String toString() {
  final _this = this as PokeSummary;
  return 'PokeSummary(id: ${_this.id}, types: ${_this.types}, heightM: ${_this.heightM}, weightKg: ${_this.weightKg}, colorName: ${_this.colorName})';
}


}

/// @nodoc
abstract mixin class $PokeSummaryCopyWith<$Res>  {
  factory $PokeSummaryCopyWith(PokeSummary value, $Res Function(PokeSummary) _then) = _$PokeSummaryCopyWithImpl;
@useResult
$Res call({
 int id, List<String> types, double heightM, double weightKg, String colorName
});




}
/// @nodoc
class _$PokeSummaryCopyWithImpl<$Res>
    implements $PokeSummaryCopyWith<$Res> {
  _$PokeSummaryCopyWithImpl(this._self, this._then);

  final PokeSummary _self;
  final $Res Function(PokeSummary) _then;

/// Create a copy of PokeSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? types = null,Object? heightM = null,Object? weightKg = null,Object? colorName = null,}) {
  return _then(PokeSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,types: null == types ? _self.types : types // ignore: cast_nullable_to_non_nullable
as List<String>,heightM: null == heightM ? _self.heightM : heightM // ignore: cast_nullable_to_non_nullable
as double,weightKg: null == weightKg ? _self.weightKg : weightKg // ignore: cast_nullable_to_non_nullable
as double,colorName: null == colorName ? _self.colorName : colorName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PokeSummary].
extension PokeSummaryPatterns on PokeSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PokeSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PokeSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PokeSummary value)  $default,){
final _that = this;
switch (_that) {
case _PokeSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PokeSummary value)?  $default,){
final _that = this;
switch (_that) {
case _PokeSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  List<String> types,  double heightM,  double weightKg,  String colorName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PokeSummary() when $default != null:
return $default(_that.id,_that.types,_that.heightM,_that.weightKg,_that.colorName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  List<String> types,  double heightM,  double weightKg,  String colorName)  $default,) {final _that = this;
switch (_that) {
case _PokeSummary():
return $default(_that.id,_that.types,_that.heightM,_that.weightKg,_that.colorName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  List<String> types,  double heightM,  double weightKg,  String colorName)?  $default,) {final _that = this;
switch (_that) {
case _PokeSummary() when $default != null:
return $default(_that.id,_that.types,_that.heightM,_that.weightKg,_that.colorName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PokeSummary extends PokeSummary {
  const _PokeSummary({required this.id, required  List<String> types, required this.heightM, required this.weightKg, required this.colorName}): _types = types,super._();
  factory _PokeSummary.fromJson(Map<String, dynamic> json) => _$PokeSummaryFromJson(json);

@override final  int id;
 final  List<String> _types;
@override List<String> get types {
  if (_types is EqualUnmodifiableListView) return _types;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_types);
}

@override final  double heightM;
@override final  double weightKg;
@override final  String colorName;

/// Create a copy of PokeSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PokeSummaryCopyWith<_PokeSummary> get copyWith => __$PokeSummaryCopyWithImpl<_PokeSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PokeSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PokeSummary&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.types, _types)&&(identical(other.heightM, heightM) || other.heightM == heightM)&&(identical(other.weightKg, weightKg) || other.weightKg == weightKg)&&(identical(other.colorName, colorName) || other.colorName == colorName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,const DeepCollectionEquality().hash(_types),heightM,weightKg,colorName);
}

@override
String toString() {
    return 'PokeSummary(id: $id, types: $types, heightM: $heightM, weightKg: $weightKg, colorName: $colorName)';
}


}

/// @nodoc
abstract mixin class _$PokeSummaryCopyWith<$Res> implements $PokeSummaryCopyWith<$Res> {
  factory _$PokeSummaryCopyWith(_PokeSummary value, $Res Function(_PokeSummary) _then) = __$PokeSummaryCopyWithImpl;
@override @useResult
$Res call({
 int id, List<String> types, double heightM, double weightKg, String colorName
});




}
/// @nodoc
class __$PokeSummaryCopyWithImpl<$Res>
    implements _$PokeSummaryCopyWith<$Res> {
  __$PokeSummaryCopyWithImpl(this._self, this._then);

  final _PokeSummary _self;
  final $Res Function(_PokeSummary) _then;

/// Create a copy of PokeSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? types = null,Object? heightM = null,Object? weightKg = null,Object? colorName = null,}) {
  return _then(_PokeSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,types: null == types ? _self._types : types // ignore: cast_nullable_to_non_nullable
as List<String>,heightM: null == heightM ? _self.heightM : heightM // ignore: cast_nullable_to_non_nullable
as double,weightKg: null == weightKg ? _self.weightKg : weightKg // ignore: cast_nullable_to_non_nullable
as double,colorName: null == colorName ? _self.colorName : colorName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
