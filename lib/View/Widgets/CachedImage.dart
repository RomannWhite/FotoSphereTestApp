import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import '../../Model/Internet/CachedInternetWorker.dart';
import 'dart:typed_data';

class CachedImage extends StatelessWidget {
  final String url;
  final BoxFit? fit;
  Uint8List? imageBytes;
  final Widget? loadingPlaceholder;
  final Widget? loadFailedPlaceholder;

  CachedImage(
    this.url, {
    this.fit,
    this.loadingPlaceholder = _defaultLoadingPlaceholder,
    this.loadFailedPlaceholder = _defaultLoadFailedPlaceholder,
  });

  Future<Widget> _load() async {
    await GetIt.instance<CachedInternetWorker>().sendGetBytes(url).then((
      bytes,
    ) {
      imageBytes = bytes;
    });
    return Text(imageBytes?.length.toString() ?? '-1');
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Widget>(
      future: _load(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return loadingPlaceholder ?? Container();
        } else if (snapshot.hasData) {
          if (imageBytes != null && imageBytes!.isNotEmpty)
            return Image.memory(imageBytes!, fit: fit);
        }
        return loadFailedPlaceholder ?? Container();
      },
    );
  }

  static const Widget _defaultLoadingPlaceholder = Padding(
    padding: EdgeInsets.all(20),
    child: CircularProgressIndicator(color: Colors.blueAccent, strokeWidth: 10),
  );
  static const Widget _defaultLoadFailedPlaceholder = Icon(
    Icons.warning_amber_outlined,
    color: Colors.redAccent,
    size: 75,
  );
}
