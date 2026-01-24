import 'package:flutter/material.dart';
import 'package:ufe/app/splash/splash_screen.dart';
import 'package:ufe/config/io_route.dart';
import 'package:ufe/theme/io_color.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: IOColor.background,
      ),
      debugShowCheckedModeBanner: false,
      onGenerateRoute: IORoute.generateRoute,
      initialRoute: SplashScreen.routeName,
    );
  }
}
