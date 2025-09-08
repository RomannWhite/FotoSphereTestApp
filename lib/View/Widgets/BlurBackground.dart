import 'dart:math';
import 'dart:ui';
import 'package:flutter/material.dart';
import '../../Model/FotoModels/FotoVariant.dart';
import 'CachedImage.dart';

class BlurBackground extends StatelessWidget {
  FotoVariant? variant;

  BlurBackground(this.variant);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Center(
          child: ScaleTransition(
            scale: AlwaysStoppedAnimation(
              1.1 *
                  max(
                    constraints.maxWidth / (variant?.width ?? 1),
                    constraints.maxHeight / (variant?.height ?? 1),
                  ),
            ),
            child: ImageFiltered(
              imageFilter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
              child: Opacity(
                opacity: 0.75,
                child:
                    variant != null
                        ? CachedImage(
                          variant!.url,
                          fit: BoxFit.cover,
                          loadFailedPlaceholder: null,
                          loadingPlaceholder: null,
                        )
                        : Container(),
                // child: CachedNetworkImage(
                //   imageUrl: variant.url,
                //   placeholder:
                //       (context, url) => const CircularProgressIndicator(),
                //   errorWidget:
                //       (context, url, error) =>
                //           const Icon(Icons.warning_amber_outlined),
                //   fit: BoxFit.cover,
                // ),
              ),
            ),
          ),
        );
      },
    );
  }
}
