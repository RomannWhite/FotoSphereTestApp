import 'dart:typed_data';
import 'package:get_it/get_it.dart';
import 'package:hive/hive.dart';
import 'package:photo_sphere_test_app/Model/Constants.dart';
import 'Interfaces/ByteInternetWorker.dart';

class CachedInternetWorker implements ByteInternetWorker {
  @override
  Future<Uint8List?> sendGetBytes(String url) async {
    Uint8List? result = null;
    Box cacheBox = GetIt.instance<Box>(instanceName: Constants.CACHE_BOX_CONST);
    if (cacheBox.keys.contains(url)) {
      result = cacheBox.get(url, defaultValue: null);
      if (result == null || result.isEmpty) {
        cacheBox.delete(url);
        return sendGetBytes(url);
      }
    } else {
      result = await GetIt.instance<ByteInternetWorker>().sendGetBytes(url);
      if (result != null) {
        await cacheBox.put(url, result);
      }
    }
    return result;
  }
}
