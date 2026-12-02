// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'comment_query.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CommentQuery {

 int? get postId; CommentFetchMode get mode;
/// Create a copy of CommentQuery
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommentQueryCopyWith<CommentQuery> get copyWith => _$CommentQueryCopyWithImpl<CommentQuery>(this as CommentQuery, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommentQuery&&(identical(other.postId, postId) || other.postId == postId)&&(identical(other.mode, mode) || other.mode == mode));
}


@override
int get hashCode => Object.hash(runtimeType,postId,mode);

@override
String toString() {
  return 'CommentQuery(postId: $postId, mode: $mode)';
}


}

/// @nodoc
abstract mixin class $CommentQueryCopyWith<$Res>  {
  factory $CommentQueryCopyWith(CommentQuery value, $Res Function(CommentQuery) _then) = _$CommentQueryCopyWithImpl;
@useResult
$Res call({
 int? postId, CommentFetchMode mode
});




}
/// @nodoc
class _$CommentQueryCopyWithImpl<$Res>
    implements $CommentQueryCopyWith<$Res> {
  _$CommentQueryCopyWithImpl(this._self, this._then);

  final CommentQuery _self;
  final $Res Function(CommentQuery) _then;

/// Create a copy of CommentQuery
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? postId = freezed,Object? mode = null,}) {
  return _then(_self.copyWith(
postId: freezed == postId ? _self.postId : postId // ignore: cast_nullable_to_non_nullable
as int?,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as CommentFetchMode,
  ));
}

}


/// Adds pattern-matching-related methods to [CommentQuery].
extension CommentQueryPatterns on CommentQuery {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommentQuery value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommentQuery() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommentQuery value)  $default,){
final _that = this;
switch (_that) {
case _CommentQuery():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommentQuery value)?  $default,){
final _that = this;
switch (_that) {
case _CommentQuery() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? postId,  CommentFetchMode mode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommentQuery() when $default != null:
return $default(_that.postId,_that.mode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? postId,  CommentFetchMode mode)  $default,) {final _that = this;
switch (_that) {
case _CommentQuery():
return $default(_that.postId,_that.mode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? postId,  CommentFetchMode mode)?  $default,) {final _that = this;
switch (_that) {
case _CommentQuery() when $default != null:
return $default(_that.postId,_that.mode);case _:
  return null;

}
}

}

/// @nodoc


class _CommentQuery extends CommentQuery {
  const _CommentQuery({this.postId, this.mode = CommentFetchMode.nestedPath}): super._();
  

@override final  int? postId;
@override@JsonKey() final  CommentFetchMode mode;

/// Create a copy of CommentQuery
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommentQueryCopyWith<_CommentQuery> get copyWith => __$CommentQueryCopyWithImpl<_CommentQuery>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommentQuery&&(identical(other.postId, postId) || other.postId == postId)&&(identical(other.mode, mode) || other.mode == mode));
}


@override
int get hashCode => Object.hash(runtimeType,postId,mode);

@override
String toString() {
  return 'CommentQuery(postId: $postId, mode: $mode)';
}


}

/// @nodoc
abstract mixin class _$CommentQueryCopyWith<$Res> implements $CommentQueryCopyWith<$Res> {
  factory _$CommentQueryCopyWith(_CommentQuery value, $Res Function(_CommentQuery) _then) = __$CommentQueryCopyWithImpl;
@override @useResult
$Res call({
 int? postId, CommentFetchMode mode
});




}
/// @nodoc
class __$CommentQueryCopyWithImpl<$Res>
    implements _$CommentQueryCopyWith<$Res> {
  __$CommentQueryCopyWithImpl(this._self, this._then);

  final _CommentQuery _self;
  final $Res Function(_CommentQuery) _then;

/// Create a copy of CommentQuery
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? postId = freezed,Object? mode = null,}) {
  return _then(_CommentQuery(
postId: freezed == postId ? _self.postId : postId // ignore: cast_nullable_to_non_nullable
as int?,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as CommentFetchMode,
  ));
}


}

// dart format on
