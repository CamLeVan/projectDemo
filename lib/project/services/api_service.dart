import 'dart:convert';
import 'package:http/http.dart' as http;

class APIService {
  final String _baseUrl = 'https://dummyjson.com/products';

  Future<List<dynamic>> fetchRemoteData() async {
    try {
      final response = await http.get(Uri.parse(_baseUrl));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data['products'] as List<dynamic>;
      }
      throw Exception('Failed fetching remote data');
    } catch (e) {
      throw Exception('Network error');
    }
  }
}
