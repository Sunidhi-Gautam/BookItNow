import 'package:bookitnow/app/auth_bloc/bloc.dart';
import 'package:bookitnow/presentation/custom_ui/svg_image.dart';
import 'package:bookitnow/presentation/router.dart';
import 'package:bookitnow/utils/my_const/my_const.dart';
import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

class WidgetHomeToolbar extends StatefulWidget {
  const WidgetHomeToolbar({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _WidgetHomeToolbarState createState() => _WidgetHomeToolbarState();
}

class _WidgetHomeToolbarState extends State<WidgetHomeToolbar> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: COLOR_CONST.BLUE,
      height: 70,
      child: Row(
        children: <Widget>[
          _buildAvatar(),
          _buildNames(),
          _buildActions(),
        ],
      ),
    );
  }

  Padding _buildActions() {
    return Padding(
      padding: const EdgeInsets.only(right: 16),
      child: Row(
        children: <Widget>[
          GestureDetector(
            onTap: () {
              Navigator.of(context).pushNamed(AppRouter.LIST_MY_TICKET);
            },
            child: MySvgImage(
              path: "assets/ic_ticket.svg",
              width: 20,
              height: 20,
            ),
          ),
        ],
      ),
    );
  }

  Expanded _buildNames() {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Text('Khoa Hoang', style: FONT_CONST.SEMIBOLD_WHITE_16),
          GestureDetector(
            onTap: () {
              _clickSignOut();
            },
            child: Opacity(
              opacity: 0.5,
              child: Row(
                children: <Widget>[
                  Text('Vietnam', style: FONT_CONST.REGULAR_WHITE_12),
                  Icon(Icons.keyboard_arrow_down, color: COLOR_CONST.WHITE)
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Padding _buildAvatar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          shape: BoxShape.rectangle,
          borderRadius: BorderRadius.all(Radius.circular(22)),
          border: Border.all(
            color: Colors.white,
            width: 2.0,
          ),
          image: DecorationImage(image: AssetImage("images/sample_avatar.jpg")),
        ),
      ),
    );
  }

  void _clickSignOut() {
    BlocProvider.of<AuthenticationBloc>(context).add(LoggedOut());
  }
}
