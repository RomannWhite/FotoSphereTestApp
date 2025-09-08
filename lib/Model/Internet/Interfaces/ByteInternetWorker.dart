import 'dart:typed_data';

abstract class ByteInternetWorker {
  Future<Uint8List?> sendGetBytes(String url);
}