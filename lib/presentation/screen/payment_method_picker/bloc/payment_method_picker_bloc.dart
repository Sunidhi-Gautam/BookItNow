import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:bookitnow/model/entity/ticket.dart';
import 'package:bookitnow/model/repo/repo.dart';
import 'package:bookitnow/presentation/screen/payment_method_picker/bloc/payment_method_picker_event.dart';
import 'package:bookitnow/presentation/screen/payment_method_picker/bloc/payment_method_picker_state.dart';


class PaymentMethodPickerBloc
    extends Bloc<PaymentMethodPickerEvent, PaymentMethodPickerState> {
  TicketRepo ticketRepo;

  PaymentMethodPickerBloc(this.ticketRepo) : super(PaymentMethodPickerState());

  Stream<PaymentMethodPickerState> mapEventToState(
    PaymentMethodPickerEvent event,
  ) async* {
    if (event is OnPaymentSuccessEvent) {
      final ticket = Ticket(
        0,
        event.showName,
        event.showBanner,
        event.timeSlot.time,
        DateTime.now().millisecondsSinceEpoch,
        event.cineName,
        event.seatIds.join(";"),
      );
      await ticketRepo.createTicket(ticket);

//      yield state.copyWith(isComplete: true);
    }
  }
}
