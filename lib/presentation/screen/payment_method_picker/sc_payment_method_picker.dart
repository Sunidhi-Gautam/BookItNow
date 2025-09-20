import 'package:bookitnow/model/entity/book_time_slot.dart';
import 'package:bookitnow/model/entity/show.dart';
import 'package:bookitnow/model/entity/time_slot.dart';
import 'package:bookitnow/model/repo/repo.dart';
import 'package:bookitnow/presentation/common_widgets/barrel_common_widgets.dart';
import 'package:bookitnow/presentation/custom_ui/custom_ui.dart';
import 'package:bookitnow/presentation/screen/payment_method_picker/bloc/payment_method_picker_bloc.dart';
import 'package:bookitnow/presentation/screen/payment_method_picker/bloc/payment_method_picker_event.dart';
import 'package:bookitnow/presentation/screen/payment_method_picker/bloc/payment_method_picker_state.dart';
import 'package:bookitnow/utils/my_const/my_const.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../router.dart';

class PaymentMethodPickerScreen extends StatefulWidget {
  final List<String> selectedSeatIds;
  final double totalPrice;
  final Show show;
  final TimeSlot selectedTimeSlot;
  final BookTimeSlot bookTimeSlot;

  const PaymentMethodPickerScreen(
    this.selectedSeatIds,
    this.totalPrice,
    this.show,
    this.selectedTimeSlot,
    this.bookTimeSlot, {super.key}
  );

  @override
  // ignore: library_private_types_in_public_api
  _PaymentMethodPickerScreenState createState() =>
      _PaymentMethodPickerScreenState();
}

class _PaymentMethodPickerScreenState extends State<PaymentMethodPickerScreen> {
  late BuildContext blocContext;

  @override
  void initState() {
    super.initState();

    Stripe.publishableKey = "pk_test_..."; // replace with your key
    Stripe.merchantIdentifier = "Test";
    Stripe.urlScheme = 'flutterstripe';
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<PaymentMethodPickerBloc>(
      create: (context) => PaymentMethodPickerBloc(
        RepositoryProvider.of<TicketRepo>(context),
      )..add(OpenScreenPaymentMethodPickerEvent()),
      child: BlocConsumer<PaymentMethodPickerBloc, PaymentMethodPickerState>(
        listener: (context, state) {},
        builder: (context, state) {
          blocContext = context;
          return _buildContent();
        },
      ),
    );
  }

  Widget _buildContent() {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
      color: COLOR_CONST.WHITE,
      child: ListView.separated(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          var iconPath = '';
          var name = '';
          switch (index) {
            case 0:
              iconPath = 'assets/icon_visa.svg';
              name = 'Debit / Credit card';
              break;
            case 1:
              iconPath = 'assets/icon_upi.png';
              name = 'UPI';
              break;
            case 2:
              iconPath = 'assets/icon_netbanking.svg';
              name = 'Net banking';
              break;
          }

          return GestureDetector(
            onTap: () {
              _handleMethodClick(index);
            },
            child: SizedBox(
              height: 70,
              child: Row(
                children: <Widget>[
                  index != 1
                      ? MySvgImage(
                          height: 40,
                          width: 40,
                          path: iconPath,
                          applyColorFilter: false,
                        )
                      : Image.asset(
                          iconPath,
                          width: 40,
                          height: 40,
                        ),
                  WidgetSpacer(width: 14),
                  Text(name, style: FONT_CONST.REGULAR_GRAY4_14),
                ],
              ),
            ),
          );
        },
        separatorBuilder: (context, index) => Divider(),
        itemCount: 3,
      ),
    );
  }

  void _handleMethodClick(int index) {
    _cardForm();
  }

  PaymentMethodPickerBloc get bloc =>
      BlocProvider.of<PaymentMethodPickerBloc>(blocContext);

  Future<void> _cardForm() async {
    try {
      final paymentMethod = await Stripe.instance.createPaymentMethod(
        params: const PaymentMethodParams.card(
          paymentMethodData: PaymentMethodData(),
        ),
      );

      String ticketInfo = "${widget.show.name}\n"
          "Items: ${widget.selectedSeatIds.length}\n"
          "Seat: ${widget.selectedSeatIds.join(", ")}\n"
          "Time: ${widget.selectedTimeSlot.time}\n"
          "Cinema: ${widget.bookTimeSlot.cine.name}";

      _showDlgPaymentSuccess(
          "$ticketInfo\n\nPayment successful: ${paymentMethod.id}");
    } catch (error) {
      if (kDebugMode) {
        print('Error. ${error.toString()}');
      }
    }
  }

  Future<void> _showDlgPaymentSuccess(String msg) {
    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Payment success by Stripe'),
          content: Text(msg),
          actions: <Widget>[
            TextButton(
              child: Text('OK'),
              onPressed: () {
                Navigator.of(context)
                    .popUntil(ModalRoute.withName(AppRouter.HOME));
              },
            ),
          ],
        );
      },
    );
  }
}
