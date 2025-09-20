import 'package:bookitnow/model/entity/entity.dart';
import 'package:bookitnow/presentation/common_widgets/barrel_common_widgets.dart';
import 'package:bookitnow/presentation/custom_ui/custom_ui.dart';
import 'package:bookitnow/presentation/router.dart';
import 'package:bookitnow/utils/my_const/my_const.dart';
import 'package:flutter/material.dart';

class WidgetListShow extends StatelessWidget {
  final List<ItemShowVM> items;

  const WidgetListShow(this.items, {super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 20,
      mainAxisSpacing: 10,
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      shrinkWrap: true,
      childAspectRatio: 150 / 250,
      physics: BouncingScrollPhysics(),
      children: items.map(
        (item) {
          return _WidgetItemShow(item);
        },
      ).toList(),
    );
  }
}

class _WidgetItemShow extends StatelessWidget {
  final ItemShowVM item;

  const _WidgetItemShow(this.item);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        openShowDetails(context, item.show);
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Flexible(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: ShimmerImage(
                item.photo,
                aspectRatio: 150 / 200,
                fit: BoxFit.cover,
              ),
            ),
          ),
          WidgetSpacer(height: 6),
          Text(item.title,
              style: FONT_CONST.REGULAR_BLACK2_14,
              maxLines: 1,
              overflow: TextOverflow.ellipsis),
          WidgetSpacer(height: 2),
          Row(
            children: <Widget>[
              Icon(
                Icons.favorite,
                color: COLOR_CONST.DEFAULT,
                size: 16,
              ),
              WidgetSpacer(width: 6),
              Text('${item.likePercent}%', style: FONT_CONST.REGULAR_GRAY6_12)
            ],
          ),
        ],
      ),
    );
  }

  void openShowDetails(BuildContext context, Show show) {
    Navigator.pushNamed(context, AppRouter.SHOW_INFO, arguments: show);
  }
}

class ItemShowVM {
  late Show show;

  late String photo;
  late String title;
  late int likePercent;

  ItemShowVM(this.photo, this.title, this.likePercent);

  ItemShowVM.fromShow(this.show) {
    photo = show.thumb;
    title = show.name;
    likePercent = show.rate;
  }
}
