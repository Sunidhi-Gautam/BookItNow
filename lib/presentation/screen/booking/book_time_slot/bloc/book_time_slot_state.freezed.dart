// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'book_time_slot_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BookTimeSlotState implements DiagnosticableTreeMixin {

 bool get isLoading; List<BookTimeSlot> get list; String? get msg; bool get showSearchField; bool get isOpenBookSeatTypeScreen;
/// Create a copy of BookTimeSlotState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookTimeSlotStateCopyWith<BookTimeSlotState> get copyWith => _$BookTimeSlotStateCopyWithImpl<BookTimeSlotState>(this as BookTimeSlotState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'BookTimeSlotState'))
    ..add(DiagnosticsProperty('isLoading', isLoading))..add(DiagnosticsProperty('list', list))..add(DiagnosticsProperty('msg', msg))..add(DiagnosticsProperty('showSearchField', showSearchField))..add(DiagnosticsProperty('isOpenBookSeatTypeScreen', isOpenBookSeatTypeScreen));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookTimeSlotState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other.list, list)&&(identical(other.msg, msg) || other.msg == msg)&&(identical(other.showSearchField, showSearchField) || other.showSearchField == showSearchField)&&(identical(other.isOpenBookSeatTypeScreen, isOpenBookSeatTypeScreen) || other.isOpenBookSeatTypeScreen == isOpenBookSeatTypeScreen));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(list),msg,showSearchField,isOpenBookSeatTypeScreen);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'BookTimeSlotState(isLoading: $isLoading, list: $list, msg: $msg, showSearchField: $showSearchField, isOpenBookSeatTypeScreen: $isOpenBookSeatTypeScreen)';
}


}

/// @nodoc
abstract mixin class $BookTimeSlotStateCopyWith<$Res>  {
  factory $BookTimeSlotStateCopyWith(BookTimeSlotState value, $Res Function(BookTimeSlotState) _then) = _$BookTimeSlotStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, List<BookTimeSlot> list, String? msg, bool showSearchField, bool isOpenBookSeatTypeScreen
});




}
/// @nodoc
class _$BookTimeSlotStateCopyWithImpl<$Res>
    implements $BookTimeSlotStateCopyWith<$Res> {
  _$BookTimeSlotStateCopyWithImpl(this._self, this._then);

  final BookTimeSlotState _self;
  final $Res Function(BookTimeSlotState) _then;

/// Create a copy of BookTimeSlotState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? list = null,Object? msg = freezed,Object? showSearchField = null,Object? isOpenBookSeatTypeScreen = null,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,list: null == list ? _self.list : list // ignore: cast_nullable_to_non_nullable
as List<BookTimeSlot>,msg: freezed == msg ? _self.msg : msg // ignore: cast_nullable_to_non_nullable
as String?,showSearchField: null == showSearchField ? _self.showSearchField : showSearchField // ignore: cast_nullable_to_non_nullable
as bool,isOpenBookSeatTypeScreen: null == isOpenBookSeatTypeScreen ? _self.isOpenBookSeatTypeScreen : isOpenBookSeatTypeScreen // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [BookTimeSlotState].
extension BookTimeSlotStatePatterns on BookTimeSlotState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookTimeSlotState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookTimeSlotState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookTimeSlotState value)  $default,){
final _that = this;
switch (_that) {
case _BookTimeSlotState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookTimeSlotState value)?  $default,){
final _that = this;
switch (_that) {
case _BookTimeSlotState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  List<BookTimeSlot> list,  String? msg,  bool showSearchField,  bool isOpenBookSeatTypeScreen)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookTimeSlotState() when $default != null:
return $default(_that.isLoading,_that.list,_that.msg,_that.showSearchField,_that.isOpenBookSeatTypeScreen);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  List<BookTimeSlot> list,  String? msg,  bool showSearchField,  bool isOpenBookSeatTypeScreen)  $default,) {final _that = this;
switch (_that) {
case _BookTimeSlotState():
return $default(_that.isLoading,_that.list,_that.msg,_that.showSearchField,_that.isOpenBookSeatTypeScreen);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  List<BookTimeSlot> list,  String? msg,  bool showSearchField,  bool isOpenBookSeatTypeScreen)?  $default,) {final _that = this;
switch (_that) {
case _BookTimeSlotState() when $default != null:
return $default(_that.isLoading,_that.list,_that.msg,_that.showSearchField,_that.isOpenBookSeatTypeScreen);case _:
  return null;

}
}

}

/// @nodoc


class _BookTimeSlotState with DiagnosticableTreeMixin implements BookTimeSlotState {
  const _BookTimeSlotState({this.isLoading = false, final  List<BookTimeSlot> list = const [], this.msg, this.showSearchField = false, this.isOpenBookSeatTypeScreen = false}): _list = list;
  

@override@JsonKey() final  bool isLoading;
 final  List<BookTimeSlot> _list;
@override@JsonKey() List<BookTimeSlot> get list {
  if (_list is EqualUnmodifiableListView) return _list;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_list);
}

@override final  String? msg;
@override@JsonKey() final  bool showSearchField;
@override@JsonKey() final  bool isOpenBookSeatTypeScreen;

/// Create a copy of BookTimeSlotState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookTimeSlotStateCopyWith<_BookTimeSlotState> get copyWith => __$BookTimeSlotStateCopyWithImpl<_BookTimeSlotState>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'BookTimeSlotState'))
    ..add(DiagnosticsProperty('isLoading', isLoading))..add(DiagnosticsProperty('list', list))..add(DiagnosticsProperty('msg', msg))..add(DiagnosticsProperty('showSearchField', showSearchField))..add(DiagnosticsProperty('isOpenBookSeatTypeScreen', isOpenBookSeatTypeScreen));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookTimeSlotState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other._list, _list)&&(identical(other.msg, msg) || other.msg == msg)&&(identical(other.showSearchField, showSearchField) || other.showSearchField == showSearchField)&&(identical(other.isOpenBookSeatTypeScreen, isOpenBookSeatTypeScreen) || other.isOpenBookSeatTypeScreen == isOpenBookSeatTypeScreen));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(_list),msg,showSearchField,isOpenBookSeatTypeScreen);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'BookTimeSlotState(isLoading: $isLoading, list: $list, msg: $msg, showSearchField: $showSearchField, isOpenBookSeatTypeScreen: $isOpenBookSeatTypeScreen)';
}


}

/// @nodoc
abstract mixin class _$BookTimeSlotStateCopyWith<$Res> implements $BookTimeSlotStateCopyWith<$Res> {
  factory _$BookTimeSlotStateCopyWith(_BookTimeSlotState value, $Res Function(_BookTimeSlotState) _then) = __$BookTimeSlotStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, List<BookTimeSlot> list, String? msg, bool showSearchField, bool isOpenBookSeatTypeScreen
});




}
/// @nodoc
class __$BookTimeSlotStateCopyWithImpl<$Res>
    implements _$BookTimeSlotStateCopyWith<$Res> {
  __$BookTimeSlotStateCopyWithImpl(this._self, this._then);

  final _BookTimeSlotState _self;
  final $Res Function(_BookTimeSlotState) _then;

/// Create a copy of BookTimeSlotState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? list = null,Object? msg = freezed,Object? showSearchField = null,Object? isOpenBookSeatTypeScreen = null,}) {
  return _then(_BookTimeSlotState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,list: null == list ? _self._list : list // ignore: cast_nullable_to_non_nullable
as List<BookTimeSlot>,msg: freezed == msg ? _self.msg : msg // ignore: cast_nullable_to_non_nullable
as String?,showSearchField: null == showSearchField ? _self.showSearchField : showSearchField // ignore: cast_nullable_to_non_nullable
as bool,isOpenBookSeatTypeScreen: null == isOpenBookSeatTypeScreen ? _self.isOpenBookSeatTypeScreen : isOpenBookSeatTypeScreen // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
