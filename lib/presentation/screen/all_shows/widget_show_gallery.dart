import 'package:bookitnow/model/entity/entity.dart';
import 'package:bookitnow/presentation/custom_ui/custom_ui.dart';
import 'package:bookitnow/presentation/screen/all_shows/bloc/all_shows_bloc.dart';
import 'package:bookitnow/utils/my_const/my_const.dart';
import 'package:flutter/material.dart';

import 'barrel_all_shows.dart';

class WidgetShowGallery extends StatefulWidget {
  final Meta meta;

  const WidgetShowGallery({super.key, required this.meta});

  @override
  // ignore: library_private_types_in_public_api
  _WidgetShowGalleryState createState() => _WidgetShowGalleryState();
}

class _WidgetShowGalleryState extends State<WidgetShowGallery>
    with SingleTickerProviderStateMixin {
  late TabController _controller;
  int currentTabIndex = 0;

  @override
  void initState() {
    _controller = TabController(
      length: 3,
      vsync: this,
    );

    _controller.addListener(() {
      setState(() {
        currentTabIndex = _controller.index;
      });
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        _buildTabs(),
        Expanded(
          child: TabBarView(
            controller: _controller,
            children: <Widget>[
              _listShowsToContent(widget.meta.nowShowing),
              _listShowsToContent(widget.meta.comingSoon),
              _listShowsToContent(widget.meta.exclusive),
            ],
          ),
        )
      ],
    );
  }

  Widget _listShowsToContent(List<Show> shows) {
    if (shows.isNotEmpty) {
      return WidgetListShow(
          shows.map((show) => ItemShowVM.fromShow(show)).toList());
    } else {
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Text('No data', style: FONT_CONST.REGULAR_GRAY4_14),
        ),
      );
    }
  }

  DefaultTabController _buildTabs() {
    return DefaultTabController(
      length: 3,
      child: TabBar(
        controller: _controller,
        tabs: <Widget>[
          Tab(
            text: 'Now showing',
          ),
          Tab(
            text: 'Coming soon',
          ),
          Tab(
            text: 'Exclusive',
          ),
        ],
        onTap: (index) {},
        labelColor: COLOR_CONST.DEFAULT,
        labelStyle: FONT_CONST.MEDIUM_DEFAULT_12,
        unselectedLabelColor: COLOR_CONST.GRAY1_70,
        unselectedLabelStyle: FONT_CONST.REGULAR_GRAY1_12,
        indicatorSize: TabBarIndicatorSize.label,
        indicator: RoundedRectIndicator(
            color: COLOR_CONST.DEFAULT, radius: 2, padding: 22, weight: 3.0),
      ),
    );
  }
}
