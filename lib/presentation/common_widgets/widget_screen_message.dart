import 'package:bookitnow/utils/my_const/my_const.dart';
import 'package:flutter/material.dart';

class WidgetScreenMessage extends StatelessWidget {
  final String msg;

  const WidgetScreenMessage({super.key, required this.msg});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Text(msg, style: FONT_CONST.REGULAR_GRAY4_14),
      ),
    );
  }
}
