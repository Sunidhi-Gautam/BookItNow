// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'book_seat_slot_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BookSeatSlotState implements DiagnosticableTreeMixin {

 Show? get show; TimeSlot? get selectedTimeSlot; BookTimeSlot? get bookTimeSlot;//
 bool get isLoading; List<ItemGridSeatSlotVM> get itemGridSeatSlotVMs; String? get msg;//
 bool get isSelectWrongSeatType; bool get isReachedLimitSeatSlot;//
 List<String> get selectedSeatIds; double get totalPrice;//
 bool get isOpenPaymentMethod;
/// Create a copy of BookSeatSlotState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookSeatSlotStateCopyWith<BookSeatSlotState> get copyWith => _$BookSeatSlotStateCopyWithImpl<BookSeatSlotState>(this as BookSeatSlotState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'BookSeatSlotState'))
    ..add(DiagnosticsProperty('show', show))..add(DiagnosticsProperty('selectedTimeSlot', selectedTimeSlot))..add(DiagnosticsProperty('bookTimeSlot', bookTimeSlot))..add(DiagnosticsProperty('isLoading', isLoading))..add(DiagnosticsProperty('itemGridSeatSlotVMs', itemGridSeatSlotVMs))..add(DiagnosticsProperty('msg', msg))..add(DiagnosticsProperty('isSelectWrongSeatType', isSelectWrongSeatType))..add(DiagnosticsProperty('isReachedLimitSeatSlot', isReachedLimitSeatSlot))..add(DiagnosticsProperty('selectedSeatIds', selectedSeatIds))..add(DiagnosticsProperty('totalPrice', totalPrice))..add(DiagnosticsProperty('isOpenPaymentMethod', isOpenPaymentMethod));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookSeatSlotState&&(identical(other.show, show) || other.show == show)&&(identical(other.selectedTimeSlot, selectedTimeSlot) || other.selectedTimeSlot == selectedTimeSlot)&&(identical(other.bookTimeSlot, bookTimeSlot) || other.bookTimeSlot == bookTimeSlot)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other.itemGridSeatSlotVMs, itemGridSeatSlotVMs)&&(identical(other.msg, msg) || other.msg == msg)&&(identical(other.isSelectWrongSeatType, isSelectWrongSeatType) || other.isSelectWrongSeatType == isSelectWrongSeatType)&&(identical(other.isReachedLimitSeatSlot, isReachedLimitSeatSlot) || other.isReachedLimitSeatSlot == isReachedLimitSeatSlot)&&const DeepCollectionEquality().equals(other.selectedSeatIds, selectedSeatIds)&&(identical(other.totalPrice, totalPrice) || other.totalPrice == totalPrice)&&(identical(other.isOpenPaymentMethod, isOpenPaymentMethod) || other.isOpenPaymentMethod == isOpenPaymentMethod));
}


@override
int get hashCode => Object.hash(runtimeType,show,selectedTimeSlot,bookTimeSlot,isLoading,const DeepCollectionEquality().hash(itemGridSeatSlotVMs),msg,isSelectWrongSeatType,isReachedLimitSeatSlot,const DeepCollectionEquality().hash(selectedSeatIds),totalPrice,isOpenPaymentMethod);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'BookSeatSlotState(show: $show, selectedTimeSlot: $selectedTimeSlot, bookTimeSlot: $bookTimeSlot, isLoading: $isLoading, itemGridSeatSlotVMs: $itemGridSeatSlotVMs, msg: $msg, isSelectWrongSeatType: $isSelectWrongSeatType, isReachedLimitSeatSlot: $isReachedLimitSeatSlot, selectedSeatIds: $selectedSeatIds, totalPrice: $totalPrice, isOpenPaymentMethod: $isOpenPaymentMethod)';
}


}

/// @nodoc
abstract mixin class $BookSeatSlotStateCopyWith<$Res>  {
  factory $BookSeatSlotStateCopyWith(BookSeatSlotState value, $Res Function(BookSeatSlotState) _then) = _$BookSeatSlotStateCopyWithImpl;
@useResult
$Res call({
 Show? show, TimeSlot? selectedTimeSlot, BookTimeSlot? bookTimeSlot, bool isLoading, List<ItemGridSeatSlotVM> itemGridSeatSlotVMs, String? msg, bool isSelectWrongSeatType, bool isReachedLimitSeatSlot, List<String> selectedSeatIds, double totalPrice, bool isOpenPaymentMethod
});




}
/// @nodoc
class _$BookSeatSlotStateCopyWithImpl<$Res>
    implements $BookSeatSlotStateCopyWith<$Res> {
  _$BookSeatSlotStateCopyWithImpl(this._self, this._then);

  final BookSeatSlotState _self;
  final $Res Function(BookSeatSlotState) _then;

/// Create a copy of BookSeatSlotState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? show = freezed,Object? selectedTimeSlot = freezed,Object? bookTimeSlot = freezed,Object? isLoading = null,Object? itemGridSeatSlotVMs = null,Object? msg = freezed,Object? isSelectWrongSeatType = null,Object? isReachedLimitSeatSlot = null,Object? selectedSeatIds = null,Object? totalPrice = null,Object? isOpenPaymentMethod = null,}) {
  return _then(_self.copyWith(
show: freezed == show ? _self.show : show // ignore: cast_nullable_to_non_nullable
as Show?,selectedTimeSlot: freezed == selectedTimeSlot ? _self.selectedTimeSlot : selectedTimeSlot // ignore: cast_nullable_to_non_nullable
as TimeSlot?,bookTimeSlot: freezed == bookTimeSlot ? _self.bookTimeSlot : bookTimeSlot // ignore: cast_nullable_to_non_nullable
as BookTimeSlot?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,itemGridSeatSlotVMs: null == itemGridSeatSlotVMs ? _self.itemGridSeatSlotVMs : itemGridSeatSlotVMs // ignore: cast_nullable_to_non_nullable
as List<ItemGridSeatSlotVM>,msg: freezed == msg ? _self.msg : msg // ignore: cast_nullable_to_non_nullable
as String?,isSelectWrongSeatType: null == isSelectWrongSeatType ? _self.isSelectWrongSeatType : isSelectWrongSeatType // ignore: cast_nullable_to_non_nullable
as bool,isReachedLimitSeatSlot: null == isReachedLimitSeatSlot ? _self.isReachedLimitSeatSlot : isReachedLimitSeatSlot // ignore: cast_nullable_to_non_nullable
as bool,selectedSeatIds: null == selectedSeatIds ? _self.selectedSeatIds : selectedSeatIds // ignore: cast_nullable_to_non_nullable
as List<String>,totalPrice: null == totalPrice ? _self.totalPrice : totalPrice // ignore: cast_nullable_to_non_nullable
as double,isOpenPaymentMethod: null == isOpenPaymentMethod ? _self.isOpenPaymentMethod : isOpenPaymentMethod // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [BookSeatSlotState].
extension BookSeatSlotStatePatterns on BookSeatSlotState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookSeatSlotState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookSeatSlotState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookSeatSlotState value)  $default,){
final _that = this;
switch (_that) {
case _BookSeatSlotState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookSeatSlotState value)?  $default,){
final _that = this;
switch (_that) {
case _BookSeatSlotState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Show? show,  TimeSlot? selectedTimeSlot,  BookTimeSlot? bookTimeSlot,  bool isLoading,  List<ItemGridSeatSlotVM> itemGridSeatSlotVMs,  String? msg,  bool isSelectWrongSeatType,  bool isReachedLimitSeatSlot,  List<String> selectedSeatIds,  double totalPrice,  bool isOpenPaymentMethod)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookSeatSlotState() when $default != null:
return $default(_that.show,_that.selectedTimeSlot,_that.bookTimeSlot,_that.isLoading,_that.itemGridSeatSlotVMs,_that.msg,_that.isSelectWrongSeatType,_that.isReachedLimitSeatSlot,_that.selectedSeatIds,_that.totalPrice,_that.isOpenPaymentMethod);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Show? show,  TimeSlot? selectedTimeSlot,  BookTimeSlot? bookTimeSlot,  bool isLoading,  List<ItemGridSeatSlotVM> itemGridSeatSlotVMs,  String? msg,  bool isSelectWrongSeatType,  bool isReachedLimitSeatSlot,  List<String> selectedSeatIds,  double totalPrice,  bool isOpenPaymentMethod)  $default,) {final _that = this;
switch (_that) {
case _BookSeatSlotState():
return $default(_that.show,_that.selectedTimeSlot,_that.bookTimeSlot,_that.isLoading,_that.itemGridSeatSlotVMs,_that.msg,_that.isSelectWrongSeatType,_that.isReachedLimitSeatSlot,_that.selectedSeatIds,_that.totalPrice,_that.isOpenPaymentMethod);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Show? show,  TimeSlot? selectedTimeSlot,  BookTimeSlot? bookTimeSlot,  bool isLoading,  List<ItemGridSeatSlotVM> itemGridSeatSlotVMs,  String? msg,  bool isSelectWrongSeatType,  bool isReachedLimitSeatSlot,  List<String> selectedSeatIds,  double totalPrice,  bool isOpenPaymentMethod)?  $default,) {final _that = this;
switch (_that) {
case _BookSeatSlotState() when $default != null:
return $default(_that.show,_that.selectedTimeSlot,_that.bookTimeSlot,_that.isLoading,_that.itemGridSeatSlotVMs,_that.msg,_that.isSelectWrongSeatType,_that.isReachedLimitSeatSlot,_that.selectedSeatIds,_that.totalPrice,_that.isOpenPaymentMethod);case _:
  return null;

}
}

}

/// @nodoc


class _BookSeatSlotState with DiagnosticableTreeMixin implements BookSeatSlotState {
  const _BookSeatSlotState({this.show, this.selectedTimeSlot, this.bookTimeSlot, this.isLoading = false, final  List<ItemGridSeatSlotVM> itemGridSeatSlotVMs = const [], this.msg, this.isSelectWrongSeatType = false, this.isReachedLimitSeatSlot = false, final  List<String> selectedSeatIds = const [], this.totalPrice = 0, this.isOpenPaymentMethod = false}): _itemGridSeatSlotVMs = itemGridSeatSlotVMs,_selectedSeatIds = selectedSeatIds;
  

@override final  Show? show;
@override final  TimeSlot? selectedTimeSlot;
@override final  BookTimeSlot? bookTimeSlot;
//
@override@JsonKey() final  bool isLoading;
 final  List<ItemGridSeatSlotVM> _itemGridSeatSlotVMs;
@override@JsonKey() List<ItemGridSeatSlotVM> get itemGridSeatSlotVMs {
  if (_itemGridSeatSlotVMs is EqualUnmodifiableListView) return _itemGridSeatSlotVMs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_itemGridSeatSlotVMs);
}

@override final  String? msg;
//
@override@JsonKey() final  bool isSelectWrongSeatType;
@override@JsonKey() final  bool isReachedLimitSeatSlot;
//
 final  List<String> _selectedSeatIds;
//
@override@JsonKey() List<String> get selectedSeatIds {
  if (_selectedSeatIds is EqualUnmodifiableListView) return _selectedSeatIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_selectedSeatIds);
}

@override@JsonKey() final  double totalPrice;
//
@override@JsonKey() final  bool isOpenPaymentMethod;

/// Create a copy of BookSeatSlotState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookSeatSlotStateCopyWith<_BookSeatSlotState> get copyWith => __$BookSeatSlotStateCopyWithImpl<_BookSeatSlotState>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'BookSeatSlotState'))
    ..add(DiagnosticsProperty('show', show))..add(DiagnosticsProperty('selectedTimeSlot', selectedTimeSlot))..add(DiagnosticsProperty('bookTimeSlot', bookTimeSlot))..add(DiagnosticsProperty('isLoading', isLoading))..add(DiagnosticsProperty('itemGridSeatSlotVMs', itemGridSeatSlotVMs))..add(DiagnosticsProperty('msg', msg))..add(DiagnosticsProperty('isSelectWrongSeatType', isSelectWrongSeatType))..add(DiagnosticsProperty('isReachedLimitSeatSlot', isReachedLimitSeatSlot))..add(DiagnosticsProperty('selectedSeatIds', selectedSeatIds))..add(DiagnosticsProperty('totalPrice', totalPrice))..add(DiagnosticsProperty('isOpenPaymentMethod', isOpenPaymentMethod));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookSeatSlotState&&(identical(other.show, show) || other.show == show)&&(identical(other.selectedTimeSlot, selectedTimeSlot) || other.selectedTimeSlot == selectedTimeSlot)&&(identical(other.bookTimeSlot, bookTimeSlot) || other.bookTimeSlot == bookTimeSlot)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other._itemGridSeatSlotVMs, _itemGridSeatSlotVMs)&&(identical(other.msg, msg) || other.msg == msg)&&(identical(other.isSelectWrongSeatType, isSelectWrongSeatType) || other.isSelectWrongSeatType == isSelectWrongSeatType)&&(identical(other.isReachedLimitSeatSlot, isReachedLimitSeatSlot) || other.isReachedLimitSeatSlot == isReachedLimitSeatSlot)&&const DeepCollectionEquality().equals(other._selectedSeatIds, _selectedSeatIds)&&(identical(other.totalPrice, totalPrice) || other.totalPrice == totalPrice)&&(identical(other.isOpenPaymentMethod, isOpenPaymentMethod) || other.isOpenPaymentMethod == isOpenPaymentMethod));
}


@override
int get hashCode => Object.hash(runtimeType,show,selectedTimeSlot,bookTimeSlot,isLoading,const DeepCollectionEquality().hash(_itemGridSeatSlotVMs),msg,isSelectWrongSeatType,isReachedLimitSeatSlot,const DeepCollectionEquality().hash(_selectedSeatIds),totalPrice,isOpenPaymentMethod);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'BookSeatSlotState(show: $show, selectedTimeSlot: $selectedTimeSlot, bookTimeSlot: $bookTimeSlot, isLoading: $isLoading, itemGridSeatSlotVMs: $itemGridSeatSlotVMs, msg: $msg, isSelectWrongSeatType: $isSelectWrongSeatType, isReachedLimitSeatSlot: $isReachedLimitSeatSlot, selectedSeatIds: $selectedSeatIds, totalPrice: $totalPrice, isOpenPaymentMethod: $isOpenPaymentMethod)';
}


}

/// @nodoc
abstract mixin class _$BookSeatSlotStateCopyWith<$Res> implements $BookSeatSlotStateCopyWith<$Res> {
  factory _$BookSeatSlotStateCopyWith(_BookSeatSlotState value, $Res Function(_BookSeatSlotState) _then) = __$BookSeatSlotStateCopyWithImpl;
@override @useResult
$Res call({
 Show? show, TimeSlot? selectedTimeSlot, BookTimeSlot? bookTimeSlot, bool isLoading, List<ItemGridSeatSlotVM> itemGridSeatSlotVMs, String? msg, bool isSelectWrongSeatType, bool isReachedLimitSeatSlot, List<String> selectedSeatIds, double totalPrice, bool isOpenPaymentMethod
});




}
/// @nodoc
class __$BookSeatSlotStateCopyWithImpl<$Res>
    implements _$BookSeatSlotStateCopyWith<$Res> {
  __$BookSeatSlotStateCopyWithImpl(this._self, this._then);

  final _BookSeatSlotState _self;
  final $Res Function(_BookSeatSlotState) _then;

/// Create a copy of BookSeatSlotState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? show = freezed,Object? selectedTimeSlot = freezed,Object? bookTimeSlot = freezed,Object? isLoading = null,Object? itemGridSeatSlotVMs = null,Object? msg = freezed,Object? isSelectWrongSeatType = null,Object? isReachedLimitSeatSlot = null,Object? selectedSeatIds = null,Object? totalPrice = null,Object? isOpenPaymentMethod = null,}) {
  return _then(_BookSeatSlotState(
show: freezed == show ? _self.show : show // ignore: cast_nullable_to_non_nullable
as Show?,selectedTimeSlot: freezed == selectedTimeSlot ? _self.selectedTimeSlot : selectedTimeSlot // ignore: cast_nullable_to_non_nullable
as TimeSlot?,bookTimeSlot: freezed == bookTimeSlot ? _self.bookTimeSlot : bookTimeSlot // ignore: cast_nullable_to_non_nullable
as BookTimeSlot?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,itemGridSeatSlotVMs: null == itemGridSeatSlotVMs ? _self._itemGridSeatSlotVMs : itemGridSeatSlotVMs // ignore: cast_nullable_to_non_nullable
as List<ItemGridSeatSlotVM>,msg: freezed == msg ? _self.msg : msg // ignore: cast_nullable_to_non_nullable
as String?,isSelectWrongSeatType: null == isSelectWrongSeatType ? _self.isSelectWrongSeatType : isSelectWrongSeatType // ignore: cast_nullable_to_non_nullable
as bool,isReachedLimitSeatSlot: null == isReachedLimitSeatSlot ? _self.isReachedLimitSeatSlot : isReachedLimitSeatSlot // ignore: cast_nullable_to_non_nullable
as bool,selectedSeatIds: null == selectedSeatIds ? _self._selectedSeatIds : selectedSeatIds // ignore: cast_nullable_to_non_nullable
as List<String>,totalPrice: null == totalPrice ? _self.totalPrice : totalPrice // ignore: cast_nullable_to_non_nullable
as double,isOpenPaymentMethod: null == isOpenPaymentMethod ? _self.isOpenPaymentMethod : isOpenPaymentMethod // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
