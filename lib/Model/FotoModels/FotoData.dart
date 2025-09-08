import 'FotoResult.dart';

class FotoData {
  late bool ok;
  late FotoResult result;

  FotoData.fromJson(Map<String, dynamic> map) {
    ok = map['ok'];
    result = FotoResult.fromJson(map['result']);
  }
}