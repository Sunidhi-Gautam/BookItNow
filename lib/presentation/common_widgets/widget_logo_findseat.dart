import 'package:bookitnow/utils/my_const/my_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class WidgetLogoFindSeat extends StatelessWidget {
  const WidgetLogoFindSeat({super.key});

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      'assets/logo_bookitnow.svg',
       colorFilter: ColorFilter.mode(COLOR_CONST.WHITE, BlendMode.srcIn),
    );
  }
}
