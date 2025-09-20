import 'package:equatable/equatable.dart';
import 'package:bookitnow/model/entity/entity.dart';

abstract class PaymentMethodPickerEvent extends Equatable {}

class OpenScreenPaymentMethodPickerEvent extends PaymentMethodPickerEvent {
  @override
  List<Object> get props => [];
}

class OnPaymentSuccessEvent extends PaymentMethodPickerEvent {
  final String showName;
  final String showBanner;
  final List<String> seatIds;
  final TimeSlot timeSlot;
  final String cineName;

  OnPaymentSuccessEvent(this.showName, this.showBanner, this.seatIds,
      this.timeSlot, this.cineName);

  @override
  List<Object> get props => [showName, seatIds, timeSlot, cineName];
}
