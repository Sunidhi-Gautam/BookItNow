import 'package:bookitnow/presentation/common_widgets/barrel_common_widgets.dart';
import 'package:bookitnow/utils/my_const/my_const.dart';
import 'package:flutter/material.dart';

class WidgetTopWelcome extends StatelessWidget {
  const WidgetTopWelcome({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        WidgetSpacer(height: 41),
        SizedBox(
          width: 172,
          child: WidgetLogoFindSeat(),
        ),
        WidgetSpacer(height: 40),
        Text('Welcome Buddies', style: FONT_CONST.MEDIUM_WHITE_22),
        Text(' Login to book your seat, I said its your seat',
            style: FONT_CONST.MEDIUM_WHITE_14),
        WidgetSpacer(height: 30),
      ],
    );
  }
}
