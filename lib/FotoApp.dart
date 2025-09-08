import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:hive/hive.dart';
import 'Model/Constants.dart';
import 'View/FotoPage/FotoPage.dart';
import 'View/MainPage/MainPage.dart';

class FotoApp extends StatefulWidget {
  const FotoApp();
  @override
  State<FotoApp> createState() => _FotoAppState();
}

class _FotoAppState extends State<FotoApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FotoBook test app',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blueAccent,
          brightness: Brightness.light,
        ),
      ),
      routes: {
        MainPage.route: (context) => MainPage(),
        FotoPage.route: (context) => FotoPage(),
      },
      initialRoute: MainPage.route,
    );
  }

  @override
  void dispose() {
    GetIt.instance<Box>(instanceName: Constants.CACHE_BOX_CONST).close();
    super.dispose();
  }
}
