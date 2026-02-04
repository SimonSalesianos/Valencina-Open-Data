import 'package:http/http.dart' as http;

class AparcamientoService {
  final String _baseUrl = 'https://valencia.opendatasoft.com';

  Future<http.Response> fetchAparcamientos({int limit = 20, int offset = 0}) async {
    final url = Uri.parse(
      '$_baseUrl/api/explore/v2.1/catalog/datasets/'
      'aparcaments-bicicletes-aparcamientos-bicicletas/records'
      '?limit=$limit&offset=$offset',
    );

    try {
      final response = await http.get(url, headers: {'Accept': 'application/json'});
      return response;
    } catch (e) {
      return Future.error('Error fetching aparcamientos: $e');
    }
  }
}
