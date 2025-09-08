class FotoVariant {
  late int width;
  late int height;
  late String url;
  FotoVariant.fromJson(Map<String, dynamic> map) {
    width = map['width'];
    height = map['height'];
    url = map['url'];
  }
}