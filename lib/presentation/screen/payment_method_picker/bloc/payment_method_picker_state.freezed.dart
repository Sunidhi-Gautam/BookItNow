// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment_method_picker_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PaymentMethodPickerState implements DiagnosticableTreeMixin {

 bool get isLoading; bool get isComplete; String? get msg;
/// Create a copy of PaymentMethodPickerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentMethodPickerStateCopyWith<PaymentMethodPickerState> get copyWith => _$PaymentMethodPickerStateCopyWithImpl<PaymentMethodPickerState>(this as PaymentMethodPickerState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'PaymentMethodPickerState'))
    ..add(DiagnosticsProperty('isLoading', isLoading))..add(DiagnosticsProperty('isComplete', isComplete))..add(DiagnosticsProperty('msg', msg));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentMethodPickerState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isComplete, isComplete) || other.isComplete == isComplete)&&(identical(other.msg, msg) || other.msg == msg));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,isComplete,msg);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'PaymentMethodPickerState(isLoading: $isLoading, isComplete: $isComplete, msg: $msg)';
}


}

/// @nodoc
abstract mixin class $PaymentMethodPickerStateCopyWith<$Res>  {
  factory $PaymentMethodPickerStateCopyWith(PaymentMethodPickerState value, $Res Function(PaymentMethodPickerState) _then) = _$PaymentMethodPickerStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, bool isComplete, String? msg
});




}
/// @nodoc
class _$PaymentMethodPickerStateCopyWithImpl<$Res>
    implements $PaymentMethodPickerStateCopyWith<$Res> {
  _$PaymentMethodPickerStateCopyWithImpl(this._self, this._then);

  final PaymentMethodPickerState _self;
  final $Res Function(PaymentMethodPickerState) _then;

/// Create a copy of PaymentMethodPickerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? isComplete = null,Object? msg = freezed,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isComplete: null == isComplete ? _self.isComplete : isComplete // ignore: cast_nullable_to_non_nullable
as bool,msg: freezed == msg ? _self.msg : msg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PaymentMethodPickerState].
extension PaymentMethodPickerStatePatterns on PaymentMethodPickerState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaymentMethodPickerState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaymentMethodPickerState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaymentMethodPickerState value)  $default,){
final _that = this;
switch (_that) {
case _PaymentMethodPickerState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaymentMethodPickerState value)?  $default,){
final _that = this;
switch (_that) {
case _PaymentMethodPickerState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  bool isComplete,  String? msg)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaymentMethodPickerState() when $default != null:
return $default(_that.isLoading,_that.isComplete,_that.msg);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  bool isComplete,  String? msg)  $default,) {final _that = this;
switch (_that) {
case _PaymentMethodPickerState():
return $default(_that.isLoading,_that.isComplete,_that.msg);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  bool isComplete,  String? msg)?  $default,) {final _that = this;
switch (_that) {
case _PaymentMethodPickerState() when $default != null:
return $default(_that.isLoading,_that.isComplete,_that.msg);case _:
  return null;

}
}

}

/// @nodoc


class _PaymentMethodPickerState with DiagnosticableTreeMixin implements PaymentMethodPickerState {
  const _PaymentMethodPickerState({this.isLoading = true, this.isComplete = false, this.msg});
  

@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isComplete;
@override final  String? msg;

/// Create a copy of PaymentMethodPickerState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentMethodPickerStateCopyWith<_PaymentMethodPickerState> get copyWith => __$PaymentMethodPickerStateCopyWithImpl<_PaymentMethodPickerState>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'PaymentMethodPickerState'))
    ..add(DiagnosticsProperty('isLoading', isLoading))..add(DiagnosticsProperty('isComplete', isComplete))..add(DiagnosticsProperty('msg', msg));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaymentMethodPickerState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isComplete, isComplete) || other.isComplete == isComplete)&&(identical(other.msg, msg) || other.msg == msg));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,isComplete,msg);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'PaymentMethodPickerState(isLoading: $isLoading, isComplete: $isComplete, msg: $msg)';
}


}

/// @nodoc
abstract mixin class _$PaymentMethodPickerStateCopyWith<$Res> implements $PaymentMethodPickerStateCopyWith<$Res> {
  factory _$PaymentMethodPickerStateCopyWith(_PaymentMethodPickerState value, $Res Function(_PaymentMethodPickerState) _then) = __$PaymentMethodPickerStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, bool isComplete, String? msg
});




}
/// @nodoc
class __$PaymentMethodPickerStateCopyWithImpl<$Res>
    implements _$PaymentMethodPickerStateCopyWith<$Res> {
  __$PaymentMethodPickerStateCopyWithImpl(this._self, this._then);

  final _PaymentMethodPickerState _self;
  final $Res Function(_PaymentMethodPickerState) _then;

/// Create a copy of PaymentMethodPickerState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? isComplete = null,Object? msg = freezed,}) {
  return _then(_PaymentMethodPickerState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isComplete: null == isComplete ? _self.isComplete : isComplete // ignore: cast_nullable_to_non_nullable
as bool,msg: freezed == msg ? _self.msg : msg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
