// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'demo_bloc_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DemoBlocState implements DiagnosticableTreeMixin {

 bool get isLoading; List<String> get list; String? get msg;
/// Create a copy of DemoBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DemoBlocStateCopyWith<DemoBlocState> get copyWith => _$DemoBlocStateCopyWithImpl<DemoBlocState>(this as DemoBlocState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DemoBlocState'))
    ..add(DiagnosticsProperty('isLoading', isLoading))..add(DiagnosticsProperty('list', list))..add(DiagnosticsProperty('msg', msg));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DemoBlocState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other.list, list)&&(identical(other.msg, msg) || other.msg == msg));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(list),msg);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DemoBlocState(isLoading: $isLoading, list: $list, msg: $msg)';
}


}

/// @nodoc
abstract mixin class $DemoBlocStateCopyWith<$Res>  {
  factory $DemoBlocStateCopyWith(DemoBlocState value, $Res Function(DemoBlocState) _then) = _$DemoBlocStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, List<String> list, String? msg
});




}
/// @nodoc
class _$DemoBlocStateCopyWithImpl<$Res>
    implements $DemoBlocStateCopyWith<$Res> {
  _$DemoBlocStateCopyWithImpl(this._self, this._then);

  final DemoBlocState _self;
  final $Res Function(DemoBlocState) _then;

/// Create a copy of DemoBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? list = null,Object? msg = freezed,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,list: null == list ? _self.list : list // ignore: cast_nullable_to_non_nullable
as List<String>,msg: freezed == msg ? _self.msg : msg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DemoBlocState].
extension DemoBlocStatePatterns on DemoBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DemoBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DemoBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DemoBlocState value)  $default,){
final _that = this;
switch (_that) {
case _DemoBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DemoBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _DemoBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  List<String> list,  String? msg)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DemoBlocState() when $default != null:
return $default(_that.isLoading,_that.list,_that.msg);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  List<String> list,  String? msg)  $default,) {final _that = this;
switch (_that) {
case _DemoBlocState():
return $default(_that.isLoading,_that.list,_that.msg);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  List<String> list,  String? msg)?  $default,) {final _that = this;
switch (_that) {
case _DemoBlocState() when $default != null:
return $default(_that.isLoading,_that.list,_that.msg);case _:
  return null;

}
}

}

/// @nodoc


class _DemoBlocState with DiagnosticableTreeMixin implements DemoBlocState {
  const _DemoBlocState({this.isLoading = false, final  List<String> list = const [], this.msg}): _list = list;
  

@override@JsonKey() final  bool isLoading;
 final  List<String> _list;
@override@JsonKey() List<String> get list {
  if (_list is EqualUnmodifiableListView) return _list;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_list);
}

@override final  String? msg;

/// Create a copy of DemoBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DemoBlocStateCopyWith<_DemoBlocState> get copyWith => __$DemoBlocStateCopyWithImpl<_DemoBlocState>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DemoBlocState'))
    ..add(DiagnosticsProperty('isLoading', isLoading))..add(DiagnosticsProperty('list', list))..add(DiagnosticsProperty('msg', msg));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DemoBlocState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other._list, _list)&&(identical(other.msg, msg) || other.msg == msg));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(_list),msg);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DemoBlocState(isLoading: $isLoading, list: $list, msg: $msg)';
}


}

/// @nodoc
abstract mixin class _$DemoBlocStateCopyWith<$Res> implements $DemoBlocStateCopyWith<$Res> {
  factory _$DemoBlocStateCopyWith(_DemoBlocState value, $Res Function(_DemoBlocState) _then) = __$DemoBlocStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, List<String> list, String? msg
});




}
/// @nodoc
class __$DemoBlocStateCopyWithImpl<$Res>
    implements _$DemoBlocStateCopyWith<$Res> {
  __$DemoBlocStateCopyWithImpl(this._self, this._then);

  final _DemoBlocState _self;
  final $Res Function(_DemoBlocState) _then;

/// Create a copy of DemoBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? list = null,Object? msg = freezed,}) {
  return _then(_DemoBlocState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,list: null == list ? _self._list : list // ignore: cast_nullable_to_non_nullable
as List<String>,msg: freezed == msg ? _self.msg : msg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
