import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';
import 'package:bookitnow/model/entity/entity.dart';

part 'book_time_slot_state.freezed.dart';

@freezed
abstract class BookTimeSlotState with _$BookTimeSlotState {
  const factory BookTimeSlotState({
    @Default(false) bool isLoading,
    @Default([]) List<BookTimeSlot> list,
    String? msg,
    @Default(false) bool showSearchField,
    @Default(false) bool isOpenBookSeatTypeScreen,
  }) = _BookTimeSlotState;
}