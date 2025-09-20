import 'package:bookitnow/model/entity/categoryy.dart';
import 'package:bookitnow/model/entity/show.dart';
import 'package:bookitnow/presentation/common_widgets/barrel_common_widgets.dart';
import 'package:flutter/material.dart';

class WidgetHomeEvents extends StatelessWidget {
  final List<ItemPosterVM> items = [];

  final Categoryy category;
  final List<Show> shows;

  WidgetHomeEvents({super.key, 
    required this.category,
    required this.shows,
  });

  @override
  Widget build(BuildContext context) {
    return WidgetHomePosters(
      items: shows.map((show) => ItemPosterVM.fromShow(show)).toList(),
      label: category.name,
      iconPath: 'assets/${category.icon}',
    );
  }
}
