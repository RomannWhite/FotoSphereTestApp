import 'FotoVariant.dart';

class FotoItem {
  late String id;
  late List<FotoVariant> variants;

  FotoItem.fromJson(Map<String, dynamic> map) {
    id = map['id'];
    variants = [];
    map['variants'].forEach((element) {
      variants.add(FotoVariant.fromJson(element));
    });
  }
}
