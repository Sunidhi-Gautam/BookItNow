import 'package:equatable/equatable.dart';
import 'package:bookitnow/model/barrel_model.dart';

abstract class BookSeatTypeEvent extends Equatable {
  const BookSeatTypeEvent();
}

class OpenScreen extends BookSeatTypeEvent {
  @override
  List<Object> get props => [];
}

class ClickHowManySeat extends BookSeatTypeEvent {
  final int seatCount;

  const ClickHowManySeat({
    required this.seatCount,
  });

  @override
  List<Object> get props => [seatCount];
}

class ClickSelectSeatType extends BookSeatTypeEvent {
  final SEAT_TYPE selectedSeatType;

  const ClickSelectSeatType({
    required this.selectedSeatType,
  });

  @override
  List<Object> get props => [selectedSeatType];
}

class ClickSelectSeats extends BookSeatTypeEvent {
  @override
  List<Object> get props => [];
}

class OpenedBookSeatSlotScreen extends BookSeatTypeEvent {
  @override
  List<Object> get props => [];
}
