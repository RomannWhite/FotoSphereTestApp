import 'package:flutter/material.dart';
import '../../Model/FotoModels/FotoVariant.dart';
import 'CachedImage.dart';

class MaxSizeFotoWidget extends StatelessWidget {
  List<FotoVariant> variants;

  MaxSizeFotoWidget(this.variants);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (variants.isEmpty) {
          return Icon(
            Icons.warning_amber_sharp,
            color: Colors.red,
            size: constraints.maxWidth * 0.8,
          );
        }

        variants.sort((a, b) => a.width.compareTo(b.width));
        FotoVariant current = variants.firstWhere(
              (v) =>
          v.width > constraints.maxWidth ||
              v.height > constraints.maxHeight,
          orElse: () => variants.last,
        );

        return CachedImage(current.url, fit: BoxFit.cover);

        //  return CachedNetworkImage(
        //   imageUrl: current.url,
        //   placeholder: (context, url) => const CircularProgressIndicator(),
        //   errorWidget:
        //       (context, url, error) => const Icon(Icons.warning_amber_outlined),
        //   fit: BoxFit.cover,
        // );
      },
    );
  }
}
