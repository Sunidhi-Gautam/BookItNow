import 'package:bookitnow/model/entity/entity.dart';
import 'package:bookitnow/presentation/common_widgets/barrel_common_widgets.dart';
import 'package:bookitnow/presentation/custom_ui/custom_ui.dart';
import 'package:bookitnow/utils/my_const/my_const.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class WidgetShowCasts extends StatelessWidget {
  final Show show;

  WidgetShowCasts({super.key, required this.show});

  List<ItemCast> items = [];

  @override
  Widget build(BuildContext context) {
    items = show.casts.map((cast) => ItemCast.fromCast(cast)).toList();

    return Container(
      color: COLOR_CONST.WHITE,
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      child: Column(
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                  child: Text('Crews & Casts',
                      style: FONT_CONST.MEDIUM_BLACK2_14)),
              Expanded(
                  child: Text('View all >',
                      style: FONT_CONST.REGULAR_DEFAULT_10,
                      textAlign: TextAlign.right)),
            ],
          ),
          WidgetSpacer(height: 14),
          WrapContentHozListView(
            separatorBuilder: (context, index) {
              return WidgetSpacer(width: 14);
            },
            itemBuilder: (context, index) {
              var item = items[index];
              return _WidgetItemCast(item);
            },
            list: items,
          ),
        ],
      ),
    );
  }
}

class _WidgetItemCast extends StatelessWidget {
  final ItemCast item;

  const _WidgetItemCast(this.item);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 85,
//      height: 130,
      child: Column(
        children: <Widget>[
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            clipBehavior: Clip.antiAlias,
            child: AspectRatio(
              aspectRatio: 85 / 117,
              child: Image.network(
                item.photo,
                fit: BoxFit.cover,
              ),
            ),
          ),
          WidgetSpacer(height: 5),
          Text(
            item.name,
            style: FONT_CONST.REGULAR_GRAY4_12,
            textAlign: TextAlign.center,
            maxLines: 2,
          ),
        ],
      ),
    );
  }
}

class ItemCast {
  late String name;
  late String photo;

  ItemCast(this.name, this.photo);

  ItemCast.fromCast(Cast cast) {
    name = cast.name;
    photo = cast.photo;
  }
}
