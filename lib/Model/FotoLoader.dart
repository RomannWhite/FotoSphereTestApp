import 'dart:convert';
import 'package:get_it/get_it.dart';
import 'FotoModels/FotoData.dart';
import 'FotoModels/FotoResult.dart';
import 'Internet/Interfaces/SimpleInternetWorker.dart';

class FotoLoader {
  Future<FotoResult?> load(String token) async {
    var _url =
        'https://ru.api.dev.photograf.io/v1/jobEvaluation/images${token != '' ? '?continuationToken=$token' : ''}';
    String? json = await GetIt.instance<SimpleInternetWorker>().sendGet(_url);
    if (json != null) {
      var data = FotoData.fromJson(jsonDecode(json));
      if (data.ok) return data.result;
    }
    return null;
  }
}
