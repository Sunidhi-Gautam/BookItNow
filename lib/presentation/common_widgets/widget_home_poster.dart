import 'package:bookitnow/model/entity/entity.dart';
import 'package:bookitnow/presentation/common_widgets/barrel_common_widgets.dart';
import 'package:bookitnow/presentation/custom_ui/custom_ui.dart';
import 'package:bookitnow/presentation/router.dart';
import 'package:bookitnow/utils/my_const/my_const.dart';
import 'package:flutter/material.dart';

class WidgetHomePosters extends StatelessWidget {
  final List<ItemPosterVM> items;
  final String label;
  final String iconPath;

  const WidgetHomePosters(
      {super.key, required this.items, required this.label, required this.iconPath});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              MySvgImage(
                path: iconPath,
                width: 20,
                height: 20,
                color: COLOR_CONST.BLACK2,
              ),
              WidgetSpacer(width: 6),
              Expanded(
                child: Text(label.toUpperCase(),
                    style: FONT_CONST.MEDIUM_BLACK2_14),
              ),
              Expanded(
                child: Text('View all',
                    style: FONT_CONST.MEDIUM_DEFAULT_10,
                    textAlign: TextAlign.right),
              )
            ],
          ),
          WidgetSpacer(height: 14),
          _buildListPoster(),
        ],
      ),
    );
  }

  WrapContentHozListView<ItemPosterVM> _buildListPoster() {
    return WrapContentHozListView(
      itemBuilder: (context, index) {
        var item = items[index];

        return _WidgetItemPoster(item);
      },
      separatorBuilder: (context, index) {
        return WidgetSpacer(width: 14);
      },
      list: items,
    );
  }
}

class _WidgetItemPoster extends StatelessWidget {
  final ItemPosterVM item;

  const _WidgetItemPoster(this.item);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        openShowDetails(context: context, show: item.show);
      },
      child: SizedBox(
        width: 93,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: ShimmerImage(
                item.photo,
                width: 93,
                height: 124,
                fit: BoxFit.cover,
              ),
            ),
            WidgetSpacer(height: 4),
            Text(item.title,
                style: FONT_CONST.REGULAR_BLACK2_12,
                maxLines: 2,
                overflow: TextOverflow.ellipsis),
            WidgetSpacer(height: 2),
            Text(item.subTitle, style: FONT_CONST.REGULAR_GRAY6_10),
          ],
        ),
      ),
    );
  }

  void openShowDetails({required BuildContext context, required Show show}) {
    Navigator.pushNamed(context, AppRouter.SHOW_INFO, arguments: show);
  }
}

class ItemPosterVM {
  late String title;
  late String subTitle;
  late String photo;
  late Show show;

  ItemPosterVM(this.photo, this.title, this.subTitle);

  ItemPosterVM.fromShow(this.show) {
    title = show.name;
    subTitle = show.tags.join(" - ");
    photo = show.thumb;
  }
}
