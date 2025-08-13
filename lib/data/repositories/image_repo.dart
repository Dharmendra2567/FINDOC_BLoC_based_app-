import 'dart:convert';
import 'package:http/http.dart' as http;

class ImageRepository {
  Future<List<Map<String, String>>> fetchImages() async {
    final List<Map<String, String>> imageList = [];

    for (int i = 0; i < 10; i++) {
      imageList.add({
        'url': 'https://picsum.photos/seed/$i/600/400',
        'title': 'Sample Image ${i + 1}',
        'description': 'This is a description for image ${i + 1}.'
      });
    }

    return imageList;
  }
}
