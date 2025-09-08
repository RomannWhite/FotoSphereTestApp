import 'Interfaces/SimpleInternetWorker.dart';
import 'Interfaces/ByteInternetWorker.dart';
import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'dart:typed_data';
import 'dart:convert';

class InternetWorker implements SimpleInternetWorker, ByteInternetWorker {
  @override
  Future<String?> sendGet(String url) async {
    try {
      final Response response = await GetIt.instance<Dio>().get(url);
      dynamic result = response.data;
      if (result is String) return result;
      return jsonEncode(result).toString();
    } catch (e) {
      return null;
    }
  }

  @override
  Future<Uint8List?> sendGetBytes(String url) async {
    try {
      final response = await GetIt.instance<Dio>().get(
        url,
        options: Options(responseType: ResponseType.bytes),
      );
      return Uint8List.fromList(response.data);
    } catch (e) {
      return null;
    }
  }
}
