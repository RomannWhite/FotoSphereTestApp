import 'FotoItem.dart';

class FotoResult {
  late String? continuationToken;
  late List<FotoItem> items;

  FotoResult.fromJson(Map<String, dynamic> map) {
    continuationToken = map['continuationToken'];
    items = [];
    map['items'].forEach((element) {
      items.add(FotoItem.fromJson(element));
    });
  }
}
