import 'package:flutter/material.dart';
import 'PagedGridWidget.dart';

class MainPage extends StatefulWidget {
  static const String route = '/';

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: PagedGridWidget());
  }
}
