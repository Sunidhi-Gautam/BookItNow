import 'package:bookitnow/model/repo/local_user_repository.dart';
import 'package:bookitnow/utils/my_const/my_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'barrel_login.dart';
import 'bloc/bloc.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var userRepository = RepositoryProvider.of<UserRepository>(context);

    return Scaffold(
      body: BlocProvider(
        create: (context) => LoginBloc(userRepository: userRepository),
        child: Container(
          color: COLOR_CONST.DEFAULT,
          child: ListView(
            children: <Widget>[
              _buildTopWelcome(),
              _buildLoginForm(),
              _buildBottomSignUp(),
            ],
          ),
        ),
      ),
    );
  }

  WidgetTopWelcome _buildTopWelcome() => WidgetTopWelcome();

  WidgetLoginForm _buildLoginForm() => WidgetLoginForm();

  WidgetBottomSignUp _buildBottomSignUp() => WidgetBottomSignUp();
}
