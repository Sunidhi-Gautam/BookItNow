import 'package:equatable/equatable.dart';

abstract class ShowDetailsState extends Equatable {
  const ShowDetailsState();
}

class InitialShowDetailsState extends ShowDetailsState {
  @override
  List<Object> get props => [];
}

// ignore: must_be_immutable
class OpenBookTimeSlotScreen extends ShowDetailsState {
  bool open = false;

  OpenBookTimeSlotScreen({
    required this.open,
  });

  @override
  List<Object> get props => [];
}
