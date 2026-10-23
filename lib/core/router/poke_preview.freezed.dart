// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'poke_preview.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PokePreview {

 String get name;@_ColorConverter() Color get color;
/// Create a copy of PokePreview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PokePreviewCopyWith<PokePreview> get copyWith => _$PokePreviewCopyWithImpl<PokePreview>(this as PokePreview, _$identity);

  /// Serializes this PokePreview to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PokePreview;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PokePreview&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.color, _this.color) || other.color == _this.color));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PokePreview;
  return Object.hash(runtimeType,_this.name,_this.color);
}

@override
String toString() {
  final _this = this as PokePreview;
  return 'PokePreview(name: ${_this.name}, color: ${_this.color})';
}


}

/// @nodoc
abstract mixin class $PokePreviewCopyWith<$Res>  {
  factory $PokePreviewCopyWith(PokePreview value, $Res Function(PokePreview) _then) = _$PokePreviewCopyWithImpl;
@useResult
$Res call({
 String name,@_ColorConverter() Color color
});




}
/// @nodoc
class _$PokePreviewCopyWithImpl<$Res>
    implements $PokePreviewCopyWith<$Res> {
  _$PokePreviewCopyWithImpl(this._self, this._then);

  final PokePreview _self;
  final $Res Function(PokePreview) _then;

/// Create a copy of PokePreview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? color = null,}) {
  return _then(PokePreview(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as Color,
  ));
}

}


/// Adds pattern-matching-related methods to [PokePreview].
extension PokePreviewPatterns on PokePreview {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PokePreview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PokePreview() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PokePreview value)  $default,){
final _that = this;
switch (_that) {
case _PokePreview():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PokePreview value)?  $default,){
final _that = this;
switch (_that) {
case _PokePreview() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name, @_ColorConverter()  Color color)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PokePreview() when $default != null:
return $default(_that.name,_that.color);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name, @_ColorConverter()  Color color)  $default,) {final _that = this;
switch (_that) {
case _PokePreview():
return $default(_that.name,_that.color);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name, @_ColorConverter()  Color color)?  $default,) {final _that = this;
switch (_that) {
case _PokePreview() when $default != null:
return $default(_that.name,_that.color);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PokePreview implements PokePreview {
  const _PokePreview({required this.name, @_ColorConverter() required this.color});
  factory _PokePreview.fromJson(Map<String, dynamic> json) => _$PokePreviewFromJson(json);

@override final  String name;
@override@_ColorConverter() final  Color color;

/// Create a copy of PokePreview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PokePreviewCopyWith<_PokePreview> get copyWith => __$PokePreviewCopyWithImpl<_PokePreview>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PokePreviewToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PokePreview&&(identical(other.name, name) || other.name == name)&&(identical(other.color, color) || other.color == color));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,color);
}

@override
String toString() {
    return 'PokePreview(name: $name, color: $color)';
}


}

/// @nodoc
abstract mixin class _$PokePreviewCopyWith<$Res> implements $PokePreviewCopyWith<$Res> {
  factory _$PokePreviewCopyWith(_PokePreview value, $Res Function(_PokePreview) _then) = __$PokePreviewCopyWithImpl;
@override @useResult
$Res call({
 String name,@_ColorConverter() Color color
});




}
/// @nodoc
class __$PokePreviewCopyWithImpl<$Res>
    implements _$PokePreviewCopyWith<$Res> {
  __$PokePreviewCopyWithImpl(this._self, this._then);

  final _PokePreview _self;
  final $Res Function(_PokePreview) _then;

/// Create a copy of PokePreview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? color = null,}) {
  return _then(_PokePreview(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as Color,
  ));
}


}

// dart format on
