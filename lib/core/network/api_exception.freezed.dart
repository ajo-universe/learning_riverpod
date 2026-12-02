// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'api_exception.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ApiException {

 String get message;
/// Create a copy of ApiException
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApiExceptionCopyWith<ApiException> get copyWith => _$ApiExceptionCopyWithImpl<ApiException>(this as ApiException, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApiException&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ApiException(message: $message)';
}


}

/// @nodoc
abstract mixin class $ApiExceptionCopyWith<$Res>  {
  factory $ApiExceptionCopyWith(ApiException value, $Res Function(ApiException) _then) = _$ApiExceptionCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ApiExceptionCopyWithImpl<$Res>
    implements $ApiExceptionCopyWith<$Res> {
  _$ApiExceptionCopyWithImpl(this._self, this._then);

  final ApiException _self;
  final $Res Function(ApiException) _then;

/// Create a copy of ApiException
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = null,}) {
  return _then(_self.copyWith(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ApiException].
extension ApiExceptionPatterns on ApiException {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( NetworkApiException value)?  network,TResult Function( TimeoutApiException value)?  timeout,TResult Function( ServerApiException value)?  server,TResult Function( ParsingApiException value)?  parsing,TResult Function( UnknownApiException value)?  unknown,required TResult orElse(),}){
final _that = this;
switch (_that) {
case NetworkApiException() when network != null:
return network(_that);case TimeoutApiException() when timeout != null:
return timeout(_that);case ServerApiException() when server != null:
return server(_that);case ParsingApiException() when parsing != null:
return parsing(_that);case UnknownApiException() when unknown != null:
return unknown(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( NetworkApiException value)  network,required TResult Function( TimeoutApiException value)  timeout,required TResult Function( ServerApiException value)  server,required TResult Function( ParsingApiException value)  parsing,required TResult Function( UnknownApiException value)  unknown,}){
final _that = this;
switch (_that) {
case NetworkApiException():
return network(_that);case TimeoutApiException():
return timeout(_that);case ServerApiException():
return server(_that);case ParsingApiException():
return parsing(_that);case UnknownApiException():
return unknown(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( NetworkApiException value)?  network,TResult? Function( TimeoutApiException value)?  timeout,TResult? Function( ServerApiException value)?  server,TResult? Function( ParsingApiException value)?  parsing,TResult? Function( UnknownApiException value)?  unknown,}){
final _that = this;
switch (_that) {
case NetworkApiException() when network != null:
return network(_that);case TimeoutApiException() when timeout != null:
return timeout(_that);case ServerApiException() when server != null:
return server(_that);case ParsingApiException() when parsing != null:
return parsing(_that);case UnknownApiException() when unknown != null:
return unknown(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String message)?  network,TResult Function( String message)?  timeout,TResult Function( int statusCode,  String message)?  server,TResult Function( String message)?  parsing,TResult Function( String message)?  unknown,required TResult orElse(),}) {final _that = this;
switch (_that) {
case NetworkApiException() when network != null:
return network(_that.message);case TimeoutApiException() when timeout != null:
return timeout(_that.message);case ServerApiException() when server != null:
return server(_that.statusCode,_that.message);case ParsingApiException() when parsing != null:
return parsing(_that.message);case UnknownApiException() when unknown != null:
return unknown(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String message)  network,required TResult Function( String message)  timeout,required TResult Function( int statusCode,  String message)  server,required TResult Function( String message)  parsing,required TResult Function( String message)  unknown,}) {final _that = this;
switch (_that) {
case NetworkApiException():
return network(_that.message);case TimeoutApiException():
return timeout(_that.message);case ServerApiException():
return server(_that.statusCode,_that.message);case ParsingApiException():
return parsing(_that.message);case UnknownApiException():
return unknown(_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String message)?  network,TResult? Function( String message)?  timeout,TResult? Function( int statusCode,  String message)?  server,TResult? Function( String message)?  parsing,TResult? Function( String message)?  unknown,}) {final _that = this;
switch (_that) {
case NetworkApiException() when network != null:
return network(_that.message);case TimeoutApiException() when timeout != null:
return timeout(_that.message);case ServerApiException() when server != null:
return server(_that.statusCode,_that.message);case ParsingApiException() when parsing != null:
return parsing(_that.message);case UnknownApiException() when unknown != null:
return unknown(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class NetworkApiException extends ApiException {
  const NetworkApiException({required this.message}): super._();
  

@override final  String message;

/// Create a copy of ApiException
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NetworkApiExceptionCopyWith<NetworkApiException> get copyWith => _$NetworkApiExceptionCopyWithImpl<NetworkApiException>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NetworkApiException&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ApiException.network(message: $message)';
}


}

/// @nodoc
abstract mixin class $NetworkApiExceptionCopyWith<$Res> implements $ApiExceptionCopyWith<$Res> {
  factory $NetworkApiExceptionCopyWith(NetworkApiException value, $Res Function(NetworkApiException) _then) = _$NetworkApiExceptionCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class _$NetworkApiExceptionCopyWithImpl<$Res>
    implements $NetworkApiExceptionCopyWith<$Res> {
  _$NetworkApiExceptionCopyWithImpl(this._self, this._then);

  final NetworkApiException _self;
  final $Res Function(NetworkApiException) _then;

/// Create a copy of ApiException
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(NetworkApiException(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class TimeoutApiException extends ApiException {
  const TimeoutApiException({required this.message}): super._();
  

@override final  String message;

/// Create a copy of ApiException
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimeoutApiExceptionCopyWith<TimeoutApiException> get copyWith => _$TimeoutApiExceptionCopyWithImpl<TimeoutApiException>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimeoutApiException&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ApiException.timeout(message: $message)';
}


}

/// @nodoc
abstract mixin class $TimeoutApiExceptionCopyWith<$Res> implements $ApiExceptionCopyWith<$Res> {
  factory $TimeoutApiExceptionCopyWith(TimeoutApiException value, $Res Function(TimeoutApiException) _then) = _$TimeoutApiExceptionCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class _$TimeoutApiExceptionCopyWithImpl<$Res>
    implements $TimeoutApiExceptionCopyWith<$Res> {
  _$TimeoutApiExceptionCopyWithImpl(this._self, this._then);

  final TimeoutApiException _self;
  final $Res Function(TimeoutApiException) _then;

/// Create a copy of ApiException
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(TimeoutApiException(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ServerApiException extends ApiException {
  const ServerApiException({required this.statusCode, required this.message}): super._();
  

 final  int statusCode;
@override final  String message;

/// Create a copy of ApiException
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServerApiExceptionCopyWith<ServerApiException> get copyWith => _$ServerApiExceptionCopyWithImpl<ServerApiException>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServerApiException&&(identical(other.statusCode, statusCode) || other.statusCode == statusCode)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,statusCode,message);

@override
String toString() {
  return 'ApiException.server(statusCode: $statusCode, message: $message)';
}


}

/// @nodoc
abstract mixin class $ServerApiExceptionCopyWith<$Res> implements $ApiExceptionCopyWith<$Res> {
  factory $ServerApiExceptionCopyWith(ServerApiException value, $Res Function(ServerApiException) _then) = _$ServerApiExceptionCopyWithImpl;
@override @useResult
$Res call({
 int statusCode, String message
});




}
/// @nodoc
class _$ServerApiExceptionCopyWithImpl<$Res>
    implements $ServerApiExceptionCopyWith<$Res> {
  _$ServerApiExceptionCopyWithImpl(this._self, this._then);

  final ServerApiException _self;
  final $Res Function(ServerApiException) _then;

/// Create a copy of ApiException
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? statusCode = null,Object? message = null,}) {
  return _then(ServerApiException(
statusCode: null == statusCode ? _self.statusCode : statusCode // ignore: cast_nullable_to_non_nullable
as int,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ParsingApiException extends ApiException {
  const ParsingApiException({required this.message}): super._();
  

@override final  String message;

/// Create a copy of ApiException
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParsingApiExceptionCopyWith<ParsingApiException> get copyWith => _$ParsingApiExceptionCopyWithImpl<ParsingApiException>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ParsingApiException&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ApiException.parsing(message: $message)';
}


}

/// @nodoc
abstract mixin class $ParsingApiExceptionCopyWith<$Res> implements $ApiExceptionCopyWith<$Res> {
  factory $ParsingApiExceptionCopyWith(ParsingApiException value, $Res Function(ParsingApiException) _then) = _$ParsingApiExceptionCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ParsingApiExceptionCopyWithImpl<$Res>
    implements $ParsingApiExceptionCopyWith<$Res> {
  _$ParsingApiExceptionCopyWithImpl(this._self, this._then);

  final ParsingApiException _self;
  final $Res Function(ParsingApiException) _then;

/// Create a copy of ApiException
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ParsingApiException(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class UnknownApiException extends ApiException {
  const UnknownApiException({required this.message}): super._();
  

@override final  String message;

/// Create a copy of ApiException
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UnknownApiExceptionCopyWith<UnknownApiException> get copyWith => _$UnknownApiExceptionCopyWithImpl<UnknownApiException>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UnknownApiException&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ApiException.unknown(message: $message)';
}


}

/// @nodoc
abstract mixin class $UnknownApiExceptionCopyWith<$Res> implements $ApiExceptionCopyWith<$Res> {
  factory $UnknownApiExceptionCopyWith(UnknownApiException value, $Res Function(UnknownApiException) _then) = _$UnknownApiExceptionCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class _$UnknownApiExceptionCopyWithImpl<$Res>
    implements $UnknownApiExceptionCopyWith<$Res> {
  _$UnknownApiExceptionCopyWithImpl(this._self, this._then);

  final UnknownApiException _self;
  final $Res Function(UnknownApiException) _then;

/// Create a copy of ApiException
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(UnknownApiException(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
