import 'package:flutter/material.dart';
import 'package:photo_sphere_test_app/View/Widgets/BlurBackground.dart';
import '../../Model/FotoModels/FotoVariant.dart';
import '../Widgets/MaxSizeFotoWidget.dart';
import '../Widgets/ScaffoldWithBackButton.dart';
import '../Widgets/ScaleWidget.dart';

class FotoPage extends StatefulWidget {
  static const String route = '/fotopage';

  @override
  State<FotoPage> createState() => _FotoPageState();
  double scale = 1.0;
}

class _FotoPageState extends State<FotoPage> {
  @override
  Widget build(BuildContext context) {
    var variants =
        ModalRoute.of(context)!.settings.arguments as List<FotoVariant>?;
    return ScaffoldWithBackButton(
      Stack(
        children: [
          if (variants != null && variants.length > 0)
            Stack(
              children: [
                BlurBackground(
                  variants.reduce((a, b) => (a.width < b.width) ? a : b),
                ),
                Center(child: ScaleWidget(MaxSizeFotoWidget(variants))),
              ],
            )
          else
            Center(child: Text('Something went wrong', style: TextStyle(fontSize: 35), textAlign: TextAlign.center,)),
        ],
      ),
    );
  }
}