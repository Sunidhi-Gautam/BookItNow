import 'package:bookitnow/model/entity/entity.dart';
import 'package:bookitnow/model/repo/repo.dart';
import 'package:bookitnow/presentation/common_widgets/barrel_common_widgets.dart';
import 'package:bookitnow/presentation/custom_ui/custom_ui.dart';
import 'package:bookitnow/presentation/router.dart';
import 'package:bookitnow/presentation/screen/show_info/barrel_show_info.dart';
import 'package:bookitnow/presentation/screen/show_info/bloc/show_details_bloc.dart';
import 'package:bookitnow/presentation/screen/show_info/bloc/show_details_event.dart';
import 'package:bookitnow/presentation/screen/show_info/bloc/show_details_state.dart';
import 'package:bookitnow/utils/my_const/my_const.dart';
import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

// ignore: must_be_immutable
class ShowInfoScreen extends StatelessWidget {
  final Show show;

  ShowInfoScreen({super.key, required this.show});

  late BuildContext _context;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocProvider<ShowDetailsBloc>(
        create: (context) => ShowDetailsBloc(
          sessionRepository: RepositoryProvider.of<SessionRepository>(context),
        ),
        child: BlocConsumer<ShowDetailsBloc, ShowDetailsState>(
          buildWhen: (prev, current) {
            return current is InitialShowDetailsState;
          },
          listenWhen: (prev, current) {
            return current is OpenBookTimeSlotScreen;
          },
          listener: (context, state) {
            openBookCineTimeSlot();
          },
          builder: (context, state) {
            _context = context;

            return Scaffold(
              body: Stack(
                children: [
                  ListView(
                    children: <Widget>[
                      WidgetVideoPlayer(videoUrl: show.trailer),
                      WidgetShowDesc(show: show),
                      WidgetSpacer(height: 14),
                      WidgetOffers(show: show),
                      WidgetSpacer(height: 14),
                      WidgetShowReview(show: show),
                      WidgetSpacer(height: 14),
                      WidgetShowCasts(show: show),
                      WidgetSpacer(height: 70),
                    ],
                  ),
                  _buildBtnBookSeat(),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Positioned _buildBtnBookSeat() {
    return Positioned(
      bottom: 0,
      right: 0,
      left: 0,
      child: SizedBox(
        height: 54,
        child: TextButton(
          style: TextButton.styleFrom(
    backgroundColor: COLOR_CONST.DEFAULT, // Button background color
  ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              MySvgImage(
                width: 18.25,
                height: 16.1,
                path: 'assets/ic_sofa.svg',
              ),
              WidgetSpacer(width: 5),
              Text('Book seats', style: FONT_CONST.MEDIUM_WHITE_16),
            ],
          ),
          onPressed: () {
            BlocProvider.of<ShowDetailsBloc>(_context).add(ClickBtnBook(show));
          },
        ),
      ),
    );
  }

  void openBookCineTimeSlot() {
    BlocProvider.of<ShowDetailsBloc>(_context).add(OpenedBookTimeSlotScreen());
    Navigator.pushNamed(_context, AppRouter.BOOK_TIME_SLOT, arguments: show);
  }
}
