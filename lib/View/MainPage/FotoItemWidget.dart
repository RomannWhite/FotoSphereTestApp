import 'package:flutter/material.dart';
import '../../Model/FotoModels/FotoVariant.dart';
import '../FotoPage/FotoPage.dart';
import '../Widgets/MaxSizeFotoWidget.dart';

class FotoItemWidget extends StatelessWidget {
  List<FotoVariant> variants;
  FotoItemWidget(this.variants);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return ClipRRect(
          borderRadius: BorderRadius.all(Radius.circular(10)),
          child: InkWell(
            onTap: () {
              Navigator.of(
                context,
              ).pushNamed(FotoPage.route, arguments: variants
                  //.where((element) => false,).toList()
              );
            },
            child: Container(
              color: Theme.of(context).primaryColorLight,
              child: MaxSizeFotoWidget(variants),
            ),
          ),
        );
      },
    );
  }
}