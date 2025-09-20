// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'list_my_ticket_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ListMyTicketState implements DiagnosticableTreeMixin {

 bool get isLoading; List<Ticket> get data; String? get msg;
/// Create a copy of ListMyTicketState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListMyTicketStateCopyWith<ListMyTicketState> get copyWith => _$ListMyTicketStateCopyWithImpl<ListMyTicketState>(this as ListMyTicketState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ListMyTicketState'))
    ..add(DiagnosticsProperty('isLoading', isLoading))..add(DiagnosticsProperty('data', data))..add(DiagnosticsProperty('msg', msg));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListMyTicketState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other.data, data)&&(identical(other.msg, msg) || other.msg == msg));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(data),msg);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ListMyTicketState(isLoading: $isLoading, data: $data, msg: $msg)';
}


}

/// @nodoc
abstract mixin class $ListMyTicketStateCopyWith<$Res>  {
  factory $ListMyTicketStateCopyWith(ListMyTicketState value, $Res Function(ListMyTicketState) _then) = _$ListMyTicketStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, List<Ticket> data, String? msg
});




}
/// @nodoc
class _$ListMyTicketStateCopyWithImpl<$Res>
    implements $ListMyTicketStateCopyWith<$Res> {
  _$ListMyTicketStateCopyWithImpl(this._self, this._then);

  final ListMyTicketState _self;
  final $Res Function(ListMyTicketState) _then;

/// Create a copy of ListMyTicketState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? data = null,Object? msg = freezed,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<Ticket>,msg: freezed == msg ? _self.msg : msg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ListMyTicketState].
extension ListMyTicketStatePatterns on ListMyTicketState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListMyTicketState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListMyTicketState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListMyTicketState value)  $default,){
final _that = this;
switch (_that) {
case _ListMyTicketState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListMyTicketState value)?  $default,){
final _that = this;
switch (_that) {
case _ListMyTicketState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  List<Ticket> data,  String? msg)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListMyTicketState() when $default != null:
return $default(_that.isLoading,_that.data,_that.msg);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  List<Ticket> data,  String? msg)  $default,) {final _that = this;
switch (_that) {
case _ListMyTicketState():
return $default(_that.isLoading,_that.data,_that.msg);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  List<Ticket> data,  String? msg)?  $default,) {final _that = this;
switch (_that) {
case _ListMyTicketState() when $default != null:
return $default(_that.isLoading,_that.data,_that.msg);case _:
  return null;

}
}

}

/// @nodoc


class _ListMyTicketState with DiagnosticableTreeMixin implements ListMyTicketState {
  const _ListMyTicketState({this.isLoading = true, final  List<Ticket> data = const [], this.msg}): _data = data;
  

@override@JsonKey() final  bool isLoading;
 final  List<Ticket> _data;
@override@JsonKey() List<Ticket> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}

@override final  String? msg;

/// Create a copy of ListMyTicketState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListMyTicketStateCopyWith<_ListMyTicketState> get copyWith => __$ListMyTicketStateCopyWithImpl<_ListMyTicketState>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ListMyTicketState'))
    ..add(DiagnosticsProperty('isLoading', isLoading))..add(DiagnosticsProperty('data', data))..add(DiagnosticsProperty('msg', msg));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListMyTicketState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other._data, _data)&&(identical(other.msg, msg) || other.msg == msg));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(_data),msg);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ListMyTicketState(isLoading: $isLoading, data: $data, msg: $msg)';
}


}

/// @nodoc
abstract mixin class _$ListMyTicketStateCopyWith<$Res> implements $ListMyTicketStateCopyWith<$Res> {
  factory _$ListMyTicketStateCopyWith(_ListMyTicketState value, $Res Function(_ListMyTicketState) _then) = __$ListMyTicketStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, List<Ticket> data, String? msg
});




}
/// @nodoc
class __$ListMyTicketStateCopyWithImpl<$Res>
    implements _$ListMyTicketStateCopyWith<$Res> {
  __$ListMyTicketStateCopyWithImpl(this._self, this._then);

  final _ListMyTicketState _self;
  final $Res Function(_ListMyTicketState) _then;

/// Create a copy of ListMyTicketState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? data = null,Object? msg = freezed,}) {
  return _then(_ListMyTicketState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<Ticket>,msg: freezed == msg ? _self.msg : msg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
