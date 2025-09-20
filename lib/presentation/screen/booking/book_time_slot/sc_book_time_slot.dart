import 'package:bookitnow/model/entity/entity.dart';
import 'package:bookitnow/model/repo/repo.dart';
import 'package:bookitnow/presentation/common_widgets/barrel_common_widgets.dart';
import 'package:bookitnow/presentation/router.dart';
import 'package:bookitnow/presentation/screen/booking/barrel_booking.dart';
import 'package:bookitnow/presentation/screen/cine_date_picker/barrel_cine_date_picker.dart';
import 'package:bookitnow/utils/my_const/my_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/bloc.dart';

class BookTimeSlotScreen extends StatelessWidget {
  final Show show;

  const BookTimeSlotScreen({super.key, required this.show});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: BlocProvider<BookTimeSlotBloc>(
          create: (context) => BookTimeSlotBloc(
            bookTimeSlotRepository:
                RepositoryProvider.of<BookTimeSlotRepository>(context),
            sessionRepo: RepositoryProvider.of<SessionRepository>(context),
            showId: show.id,
          )..add(OpenScreen()),
          child: Column(
            children: <Widget>[
              WidgetSearchSortToolbar(title: show.name),
              Expanded(
                child: Stack(
                  children: <Widget>[
                    _buildListCineTimeSlot(),
                    _buildBtnToday(context),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  BlocConsumer<BookTimeSlotBloc, BookTimeSlotState> _buildListCineTimeSlot() {
    return BlocConsumer<BookTimeSlotBloc, BookTimeSlotState>(
      listener: (context, state) {
        if (state.isOpenBookSeatTypeScreen) {
          _openBookSeatTypeScreen(context);
        }
      },
      builder: (context, state) {
        return ListView.separated(
          itemBuilder: (context, index) {
            if (index < state.list.length) {
              BookTimeSlot bookTimeSlot = state.list[index];

              ItemCineTimeSlot item = ItemCineTimeSlot.fromBookTimeSlot(
                  bookTimeSlot: bookTimeSlot);

              return WidgetCineTimeSlot(item);
            } else {
              return const WidgetSpacer(height: 55);
            }
          },
          separatorBuilder: (context, index) =>
              const WidgetSpacer(height: 14),
          itemCount: state.list.length + 1,
          physics: const BouncingScrollPhysics(),
        );
      },
    );
  }

  Positioned _buildBtnToday(BuildContext context) {
    return Positioned(
      bottom: 0,
      right: 0,
      left: 0,
      child: Container(
        height: 56,
        padding: const EdgeInsets.only(left: 20),
        color: COLOR_CONST.BLUE,
        child: Row(
          children: <Widget>[
            Expanded(
              child: GestureDetector(
                onTap: () => openCineDatePicker(context),
                child: Row(
                  children: <Widget>[
                    Icon(Icons.calendar_today,
                        color: COLOR_CONST.WHITE, size: 14),
                    const WidgetSpacer(width: 6),
                    Text('Today, 14 NOV', style: FONT_CONST.REGULAR_WHITE_14),
                    const WidgetSpacer(width: 4),
                    Icon(Icons.keyboard_arrow_down,
                        color: COLOR_CONST.WHITE, size: 12)
                  ],
                ),
              ),
            ),
            Expanded(
              child: Row(
                children: <Widget>[
                  Text('Tamil, 3D', style: FONT_CONST.REGULAR_WHITE_14),
                  const WidgetSpacer(width: 4),
                  Icon(Icons.keyboard_arrow_down,
                      color: COLOR_CONST.WHITE, size: 10)
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  void _openBookSeatTypeScreen(BuildContext context) {
    context.read<BookTimeSlotBloc>().add(OpenedBookSeatTypeScreen());
    Navigator.pushNamed(context, AppRouter.BOOK_SEAT_TYPE);
  }

  void openCineDatePicker(BuildContext context) {
    showModalBottomSheet(
      backgroundColor: Colors.transparent,
      context: context,
      builder: (_) => CineDatePickerScreen(),
    );
  }
}

// ====================== ITEM MODELS ======================

class ItemCineTimeSlot {
  late BookTimeSlot bookTimeSlot;

  late String cineName;
  late Cine cine;
  late String textLocation;
  late String textDistance;
  late List<ItemTimeSlot> timeSlots;

  ItemCineTimeSlot({
    required this.cine,
    required this.textLocation,
    required this.textDistance,
    required this.timeSlots,
  }) : cineName = cine.name;

  ItemCineTimeSlot.fromBookTimeSlot({required this.bookTimeSlot}) {
    cine = bookTimeSlot.cine;

    // ✅ Type-safe mapping
    timeSlots = bookTimeSlot.timeSlots
        .map<ItemTimeSlot>((TimeSlot ts) => ItemTimeSlot.fromTimeSlot(timeSlot: ts))
        .toList();

    cineName = bookTimeSlot.cine.name;
    textLocation = bookTimeSlot.cine.address;
    textDistance = bookTimeSlot.cine.distance.toString();
  }
}

class ItemTimeSlot {
  String time;
  int hour;
  bool active = false;
  bool selected = false;

  late TimeSlot timeSlot;

  ItemTimeSlot({
    required this.time,
    required this.hour,
    required this.active,
  });

  ItemTimeSlot.fromTimeSlot({required this.timeSlot})
      : time = timeSlot.time,
        hour = timeSlot.hour,
        active = timeSlot.active;
}
