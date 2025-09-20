import 'package:bookitnow/utils/my_const/my_const.dart';
import 'package:flutter/material.dart';

class WidgetUnknownState extends StatelessWidget {
  const WidgetUnknownState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Text('Unknown state', style: FONT_CONST.REGULAR_GRAY4_14),
      ),
    );
  }
}
