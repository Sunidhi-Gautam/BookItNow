import 'package:bookitnow/model/entity/entity.dart';
import 'package:bookitnow/presentation/common_widgets/barrel_common_widgets.dart';
import 'package:bookitnow/presentation/custom_ui/custom_ui.dart';
import 'package:bookitnow/presentation/screen/booking/barrel_booking.dart';
import 'package:bookitnow/presentation/screen/booking/book_time_slot/bloc/bloc.dart';
import 'package:bookitnow/presentation/screen/cine_location/barrel_cine_location.dart';
import 'package:bookitnow/utils/my_const/my_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// ignore: must_be_immutable
class WidgetCineTimeSlot extends StatelessWidget {
  final ItemCineTimeSlot item;
  final int selectedIndex;
  final bool showCineName;
  final bool showCineDot;

  WidgetCineTimeSlot(
    this.item, {
    super.key,
    this.selectedIndex = -1,
    this.showCineName = true,
    this.showCineDot = true,
  });

  WidgetCineTimeSlot.selected({
    super.key,
    required this.item,
    required this.selectedIndex,
    this.showCineName = true,
    this.showCineDot = true,
  });

  late BuildContext _context;

  @override
  Widget build(BuildContext context) {
    _context = context;

    return Container(
      padding: const EdgeInsets.only(top: 20, left: 20, right: 20, bottom: 7),
      color: COLOR_CONST.WHITE,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          if (showCineName)
            Row(
              children: <Widget>[
                Expanded(
                  child: Text(item.cineName, style: FONT_CONST.MEDIUM_BLUE_14),
                ),
                GestureDetector(
                  onTap: _openCineLocation,
                  child: Icon(Icons.info_outline, color: COLOR_CONST.GRAY1_50),
                ),
              ],
            ),
          const WidgetSpacer(height: 4),
          Row(
            children: <Widget>[
              if (showCineDot)
                MySvgImage(
                  path: 'assets/ic_cine_dot.svg',
                  width: 9.94,
                  height: 12,
                  color: COLOR_CONST.GRAY1,
                ),
              WidgetSpacer(width: showCineDot ? 7 : 0),
              Expanded(
                child: Text(
                  item.textLocation,
                  style: FONT_CONST.REGULAR_GRAY1_12,
                  maxLines: 2,
                ),
              ),
              const WidgetSpacer(width: 11),
              Text("${item.textDistance} miles away", style: FONT_CONST.REGULAR_BLACK2_10),
            ],
          ),
          const WidgetSpacer(height: 16),
          Wrap(
            children: <Widget>[
              for (final timeSlot in item.timeSlots)
                _WidgetTimeSlot(
                  item: timeSlot,
                  isSelected: item.timeSlots.indexOf(timeSlot) == selectedIndex,
                  isSmallMode: selectedIndex != -1,
                  itemClick: (selectedTimeSlot) {
                    BlocProvider.of<BookTimeSlotBloc>(_context).add(
                      SelectTimeSlot(
                        selectedTimeSlot: selectedTimeSlot,
                        bookTimeSlot: item.bookTimeSlot,
                      ),
                    );
                  },
                ),
            ],
          ),
        ],
      ),
    );
  }

  void _openCineLocation() {
    showModalBottomSheet(
      context: _context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => CineLocationScreen(),
    );
  }
}

class _WidgetTimeSlot extends StatelessWidget {
  final ItemTimeSlot item;
  final bool isSelected;
  final bool isSmallMode;
  final Function(TimeSlot) itemClick;

  const _WidgetTimeSlot({
    required this.item,
    required this.isSelected,
    required this.isSmallMode,
    required this.itemClick,
  });

  @override
  Widget build(BuildContext context) {
    var itemWidth = 99.0;
    var fontSize = 14.0;
    var textPaddingHoz = 10.0;

    var textStyle = FONT_CONST.REGULAR_BLACK2_14;
    var timeColor = item.hour % 2 == 0 ? COLOR_CONST.GREEN : COLOR_CONST.ORANGE;
    if (!item.active) timeColor = COLOR_CONST.TIME_SLOT_BORDER;

    var itemBg = isSelected ? COLOR_CONST.GREEN : COLOR_CONST.TIME_SLOT_BG;
    var itemBorder = isSelected ? Colors.transparent : COLOR_CONST.TIME_SLOT_BORDER;

    if (isSelected) {
      timeColor = COLOR_CONST.WHITE;
      textStyle = FONT_CONST.MEDIUM_WHITE_14;
    }

    if (isSmallMode) {
      itemWidth = 84.0;
      fontSize = 12.0;
    }

    return GestureDetector(
      onTap: () {
        if (!isSmallMode) itemClick(item.timeSlot);
      },
      child: Container(
        width: itemWidth,
        padding: EdgeInsets.symmetric(vertical: textPaddingHoz),
        margin: const EdgeInsets.only(right: 13, bottom: 13),
        decoration: BoxDecoration(
          border: Border.all(color: itemBorder, width: 0.5),
          borderRadius: const BorderRadius.all(Radius.circular(4)),
          color: itemBg,
        ),
        child: Center(
          child: Text(
            item.time,
            style: textStyle.copyWith(color: timeColor, fontSize: fontSize),
          ),
        ),
      ),
    );
  }
}
