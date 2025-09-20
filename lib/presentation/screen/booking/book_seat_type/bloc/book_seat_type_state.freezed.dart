// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'book_seat_type_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BookSeatTypeState implements DiagnosticableTreeMixin {

 Show? get show; TimeSlot? get selectedTimeSlot; BookTimeSlot? get bookTimeSlot;//
 int get seatCount; SEAT_TYPE get selectedSeatType; bool get isOpenBookSeatSlotScreen;
/// Create a copy of BookSeatTypeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookSeatTypeStateCopyWith<BookSeatTypeState> get copyWith => _$BookSeatTypeStateCopyWithImpl<BookSeatTypeState>(this as BookSeatTypeState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'BookSeatTypeState'))
    ..add(DiagnosticsProperty('show', show))..add(DiagnosticsProperty('selectedTimeSlot', selectedTimeSlot))..add(DiagnosticsProperty('bookTimeSlot', bookTimeSlot))..add(DiagnosticsProperty('seatCount', seatCount))..add(DiagnosticsProperty('selectedSeatType', selectedSeatType))..add(DiagnosticsProperty('isOpenBookSeatSlotScreen', isOpenBookSeatSlotScreen));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookSeatTypeState&&(identical(other.show, show) || other.show == show)&&(identical(other.selectedTimeSlot, selectedTimeSlot) || other.selectedTimeSlot == selectedTimeSlot)&&(identical(other.bookTimeSlot, bookTimeSlot) || other.bookTimeSlot == bookTimeSlot)&&(identical(other.seatCount, seatCount) || other.seatCount == seatCount)&&(identical(other.selectedSeatType, selectedSeatType) || other.selectedSeatType == selectedSeatType)&&(identical(other.isOpenBookSeatSlotScreen, isOpenBookSeatSlotScreen) || other.isOpenBookSeatSlotScreen == isOpenBookSeatSlotScreen));
}


@override
int get hashCode => Object.hash(runtimeType,show,selectedTimeSlot,bookTimeSlot,seatCount,selectedSeatType,isOpenBookSeatSlotScreen);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'BookSeatTypeState(show: $show, selectedTimeSlot: $selectedTimeSlot, bookTimeSlot: $bookTimeSlot, seatCount: $seatCount, selectedSeatType: $selectedSeatType, isOpenBookSeatSlotScreen: $isOpenBookSeatSlotScreen)';
}


}

/// @nodoc
abstract mixin class $BookSeatTypeStateCopyWith<$Res>  {
  factory $BookSeatTypeStateCopyWith(BookSeatTypeState value, $Res Function(BookSeatTypeState) _then) = _$BookSeatTypeStateCopyWithImpl;
@useResult
$Res call({
 Show? show, TimeSlot? selectedTimeSlot, BookTimeSlot? bookTimeSlot, int seatCount, SEAT_TYPE selectedSeatType, bool isOpenBookSeatSlotScreen
});




}
/// @nodoc
class _$BookSeatTypeStateCopyWithImpl<$Res>
    implements $BookSeatTypeStateCopyWith<$Res> {
  _$BookSeatTypeStateCopyWithImpl(this._self, this._then);

  final BookSeatTypeState _self;
  final $Res Function(BookSeatTypeState) _then;

/// Create a copy of BookSeatTypeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? show = freezed,Object? selectedTimeSlot = freezed,Object? bookTimeSlot = freezed,Object? seatCount = null,Object? selectedSeatType = null,Object? isOpenBookSeatSlotScreen = null,}) {
  return _then(_self.copyWith(
show: freezed == show ? _self.show : show // ignore: cast_nullable_to_non_nullable
as Show?,selectedTimeSlot: freezed == selectedTimeSlot ? _self.selectedTimeSlot : selectedTimeSlot // ignore: cast_nullable_to_non_nullable
as TimeSlot?,bookTimeSlot: freezed == bookTimeSlot ? _self.bookTimeSlot : bookTimeSlot // ignore: cast_nullable_to_non_nullable
as BookTimeSlot?,seatCount: null == seatCount ? _self.seatCount : seatCount // ignore: cast_nullable_to_non_nullable
as int,selectedSeatType: null == selectedSeatType ? _self.selectedSeatType : selectedSeatType // ignore: cast_nullable_to_non_nullable
as SEAT_TYPE,isOpenBookSeatSlotScreen: null == isOpenBookSeatSlotScreen ? _self.isOpenBookSeatSlotScreen : isOpenBookSeatSlotScreen // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [BookSeatTypeState].
extension BookSeatTypeStatePatterns on BookSeatTypeState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookSeatTypeState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookSeatTypeState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookSeatTypeState value)  $default,){
final _that = this;
switch (_that) {
case _BookSeatTypeState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookSeatTypeState value)?  $default,){
final _that = this;
switch (_that) {
case _BookSeatTypeState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Show? show,  TimeSlot? selectedTimeSlot,  BookTimeSlot? bookTimeSlot,  int seatCount,  SEAT_TYPE selectedSeatType,  bool isOpenBookSeatSlotScreen)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookSeatTypeState() when $default != null:
return $default(_that.show,_that.selectedTimeSlot,_that.bookTimeSlot,_that.seatCount,_that.selectedSeatType,_that.isOpenBookSeatSlotScreen);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Show? show,  TimeSlot? selectedTimeSlot,  BookTimeSlot? bookTimeSlot,  int seatCount,  SEAT_TYPE selectedSeatType,  bool isOpenBookSeatSlotScreen)  $default,) {final _that = this;
switch (_that) {
case _BookSeatTypeState():
return $default(_that.show,_that.selectedTimeSlot,_that.bookTimeSlot,_that.seatCount,_that.selectedSeatType,_that.isOpenBookSeatSlotScreen);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Show? show,  TimeSlot? selectedTimeSlot,  BookTimeSlot? bookTimeSlot,  int seatCount,  SEAT_TYPE selectedSeatType,  bool isOpenBookSeatSlotScreen)?  $default,) {final _that = this;
switch (_that) {
case _BookSeatTypeState() when $default != null:
return $default(_that.show,_that.selectedTimeSlot,_that.bookTimeSlot,_that.seatCount,_that.selectedSeatType,_that.isOpenBookSeatSlotScreen);case _:
  return null;

}
}

}

/// @nodoc


class _BookSeatTypeState with DiagnosticableTreeMixin implements BookSeatTypeState {
  const _BookSeatTypeState({this.show, this.selectedTimeSlot, this.bookTimeSlot, this.seatCount = 2, this.selectedSeatType = SEAT_TYPE.KING, this.isOpenBookSeatSlotScreen = false});
  

@override final  Show? show;
@override final  TimeSlot? selectedTimeSlot;
@override final  BookTimeSlot? bookTimeSlot;
//
@override@JsonKey() final  int seatCount;
@override@JsonKey() final  SEAT_TYPE selectedSeatType;
@override@JsonKey() final  bool isOpenBookSeatSlotScreen;

/// Create a copy of BookSeatTypeState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookSeatTypeStateCopyWith<_BookSeatTypeState> get copyWith => __$BookSeatTypeStateCopyWithImpl<_BookSeatTypeState>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'BookSeatTypeState'))
    ..add(DiagnosticsProperty('show', show))..add(DiagnosticsProperty('selectedTimeSlot', selectedTimeSlot))..add(DiagnosticsProperty('bookTimeSlot', bookTimeSlot))..add(DiagnosticsProperty('seatCount', seatCount))..add(DiagnosticsProperty('selectedSeatType', selectedSeatType))..add(DiagnosticsProperty('isOpenBookSeatSlotScreen', isOpenBookSeatSlotScreen));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookSeatTypeState&&(identical(other.show, show) || other.show == show)&&(identical(other.selectedTimeSlot, selectedTimeSlot) || other.selectedTimeSlot == selectedTimeSlot)&&(identical(other.bookTimeSlot, bookTimeSlot) || other.bookTimeSlot == bookTimeSlot)&&(identical(other.seatCount, seatCount) || other.seatCount == seatCount)&&(identical(other.selectedSeatType, selectedSeatType) || other.selectedSeatType == selectedSeatType)&&(identical(other.isOpenBookSeatSlotScreen, isOpenBookSeatSlotScreen) || other.isOpenBookSeatSlotScreen == isOpenBookSeatSlotScreen));
}


@override
int get hashCode => Object.hash(runtimeType,show,selectedTimeSlot,bookTimeSlot,seatCount,selectedSeatType,isOpenBookSeatSlotScreen);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'BookSeatTypeState(show: $show, selectedTimeSlot: $selectedTimeSlot, bookTimeSlot: $bookTimeSlot, seatCount: $seatCount, selectedSeatType: $selectedSeatType, isOpenBookSeatSlotScreen: $isOpenBookSeatSlotScreen)';
}


}

/// @nodoc
abstract mixin class _$BookSeatTypeStateCopyWith<$Res> implements $BookSeatTypeStateCopyWith<$Res> {
  factory _$BookSeatTypeStateCopyWith(_BookSeatTypeState value, $Res Function(_BookSeatTypeState) _then) = __$BookSeatTypeStateCopyWithImpl;
@override @useResult
$Res call({
 Show? show, TimeSlot? selectedTimeSlot, BookTimeSlot? bookTimeSlot, int seatCount, SEAT_TYPE selectedSeatType, bool isOpenBookSeatSlotScreen
});




}
/// @nodoc
class __$BookSeatTypeStateCopyWithImpl<$Res>
    implements _$BookSeatTypeStateCopyWith<$Res> {
  __$BookSeatTypeStateCopyWithImpl(this._self, this._then);

  final _BookSeatTypeState _self;
  final $Res Function(_BookSeatTypeState) _then;

/// Create a copy of BookSeatTypeState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? show = freezed,Object? selectedTimeSlot = freezed,Object? bookTimeSlot = freezed,Object? seatCount = null,Object? selectedSeatType = null,Object? isOpenBookSeatSlotScreen = null,}) {
  return _then(_BookSeatTypeState(
show: freezed == show ? _self.show : show // ignore: cast_nullable_to_non_nullable
as Show?,selectedTimeSlot: freezed == selectedTimeSlot ? _self.selectedTimeSlot : selectedTimeSlot // ignore: cast_nullable_to_non_nullable
as TimeSlot?,bookTimeSlot: freezed == bookTimeSlot ? _self.bookTimeSlot : bookTimeSlot // ignore: cast_nullable_to_non_nullable
as BookTimeSlot?,seatCount: null == seatCount ? _self.seatCount : seatCount // ignore: cast_nullable_to_non_nullable
as int,selectedSeatType: null == selectedSeatType ? _self.selectedSeatType : selectedSeatType // ignore: cast_nullable_to_non_nullable
as SEAT_TYPE,isOpenBookSeatSlotScreen: null == isOpenBookSeatSlotScreen ? _self.isOpenBookSeatSlotScreen : isOpenBookSeatSlotScreen // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
