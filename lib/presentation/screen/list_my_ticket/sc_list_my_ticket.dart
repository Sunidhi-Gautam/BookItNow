import 'package:bookitnow/model/entity/ticket.dart';
import 'package:bookitnow/model/repo/repo.dart';
import 'package:bookitnow/presentation/common_widgets/barrel_common_widgets.dart';
import 'package:bookitnow/presentation/custom_ui/custom_ui.dart';
import 'package:bookitnow/presentation/screen/list_my_ticket/widget_item_list_my_ticket.dart';
import 'package:bookitnow/utils/my_const/COLOR_CONST.dart';
import 'package:bookitnow/utils/my_const/FONT_CONST.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/bloc.dart';

class ListMyTicketScreen extends StatelessWidget {
  const ListMyTicketScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: BlocProvider<ListMyTicketBloc>(
          create: (context) => ListMyTicketBloc(
            RepositoryProvider.of<TicketRepo>(context),
          )..add(OpenScreenListMyTicketEvent()),
          child: BlocConsumer<ListMyTicketBloc, ListMyTicketState>(
            listener: (context, state) {},
            builder: (context, state) {
              return Column(
                children: [
                  WidgetToolbar(
                    title: 'My Tickets',
                    actions: MySvgImage.toolbarIcon("assets/ic_more.svg"),
                  ),
                  _buildHeader(),
                  Expanded(
                    child: _buildList(state),
                  )
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Container _buildHeader() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        children: [
          WidgetSpacer(height: 32),
          Image.asset(
            'assets/ticket_color.png',
            height: 89,
          ),
          WidgetSpacer(height: 8),
          Text(
            'Save 30% off'.toUpperCase(),
            style: FONT_CONST.OSWALD_REGULAR
                .copyWith(fontSize: 28, color: COLOR_CONST.DEFAULT),
          ),
          WidgetSpacer(height: 4),
          Text(
            'Only December 15, when buying a movie ticket and bringing a hat, you will receive one CGV free popcorn',
            style: FONT_CONST.MEDIUM_GRAY4.copyWith(fontSize: 12),
            textAlign: TextAlign.center,
          ),
          WidgetSpacer(height: 16),
          Container(
            width: 28,
            height: 3,
            decoration: BoxDecoration(
              color: COLOR_CONST.DEFAULT,
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          WidgetSpacer(height: 16),
        ],
      ),
    );
  }

  // ignore: strict_top_level_inference
  _buildList(ListMyTicketState state) {
    if (state.isLoading) {
      return WidgetLoading();
    }

    if (state.msg != null) {
      return WidgetScreenMessage(msg: state.msg!);
    }

    if (state.data.isNotEmpty) {
      final listTicket = state.data;
      return ListView.separated(
          shrinkWrap: true,
          physics: BouncingScrollPhysics(),
          itemBuilder: (context, index) {
            Ticket ticket = listTicket[index];
            return WidgetItemListMyTicker(ticket);
          },
          separatorBuilder: (context, index) {
            return WidgetSpacer(height: 16);
          },
          itemCount: listTicket.length);
    }
  }
}
