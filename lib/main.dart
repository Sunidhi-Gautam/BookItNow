import 'package:bookitnow/app_config.dart';
import 'package:bookitnow/presentation/router.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

import 'app/my_app.dart';

Future<void> main() async {
 WidgetsFlutterBinding.ensureInitialized();
await Firebase.initializeApp(
  options: DefaultFirebaseOptions.currentPlatform,
);

  runApp(
    AppConfig(
      appName: "BookItNow",
      debugTag: false,
      flavorName: "prod",
      initialRoute: AppRouter.SPLASH,
      child: MyApp.runWidget(),
    ),
  );
}
