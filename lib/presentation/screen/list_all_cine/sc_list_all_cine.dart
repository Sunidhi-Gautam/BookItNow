import 'package:bookitnow/model/barrel_model.dart';
import 'package:bookitnow/model/entity/distance_filter.dart';
import 'package:bookitnow/presentation/common_widgets/barrel_common_widgets.dart';
import 'package:bookitnow/presentation/custom_ui/custom_ui.dart';
import 'package:bookitnow/presentation/screen/list_all_cine/widget_cine_on_map_result.dart';
import 'package:bookitnow/presentation/screen/list_all_cine/widget_distance_filter.dart';
import 'package:bookitnow/presentation/screen/list_all_cine/widget_list_cine_result.dart';
import 'package:bookitnow/utils/my_const/my_const.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class ListAllCineScreen extends StatefulWidget {
  List<Cine> items = [];

  final List<Cine> dataSource = Cine.SAMPLE_DATA;

  final DistanceFilter currentFilter = DistanceFilter(from: 2, to: 5);

  ListAllCineScreen({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _ListAllCineScreenState createState() => _ListAllCineScreenState();
}

class ListAllCineScreenProvider extends InheritedWidget {
  @override
  // ignore: overridden_fields
  final Widget child;
  final ValueChanged<DistanceFilter> onFilterChanged;

  const ListAllCineScreenProvider({super.key, 
    required this.child,
    required this.onFilterChanged,
  }) : super(child: child);

  @override
  bool updateShouldNotify(InheritedWidget oldWidget) => true;

  static ListAllCineScreenProvider? of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType();
  }
}

class _ListAllCineScreenState extends State<ListAllCineScreen>
    with SingleTickerProviderStateMixin {
  @override
  void initState() {
    widget.items = _filterByDistance(DistanceFilter.SAMPLE_DATA[0]);

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ListAllCineScreenProvider(
      onFilterChanged: (filter) {
        setState(() {
          widget.items = _filterByDistance(filter);
        });
      },
      child: SafeArea(
        child: Scaffold(
          body: Container(
            color: COLOR_CONST.WHITE,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Stack(
                    children: <Widget>[
                      WidgetCineOnMapResult(items: widget.items),
                      Padding(
                        padding:
                            const EdgeInsets.only(left: 12, right: 10, top: 13),
                        child: MySvgImage(
                          width: 19,
                          height: 16,
                          path: 'assets/ic_back.svg',
                          color: COLOR_CONST.BLUE,
                        ),
                      ),
                    ],
                  ),
                  WidgetSpacer(height: 20),
                  Padding(
                    padding: EdgeInsets.only(left: 20),
                    child: WidgetDistanceFilter(),
                  ),
                  WidgetSpacer(height: 4),
                  WidgetListCineResult(widget.items),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  List<Cine> _filterByDistance(DistanceFilter filter) {
    return widget.dataSource.where(
      (cine) {
        return cine.distance > filter.from && cine.distance < filter.to;
      },
    ).toList();
  }
}
