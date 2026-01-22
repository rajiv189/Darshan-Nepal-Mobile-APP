// ignore_for_file: unused_import

import 'dart:convert';
import 'package:http/http.dart' as http;

// class ApiService {
//   final String baseUrl = 'http://10.0.2.2:8000/api/';

//   Future<List<dynamic>> getPlacesByCity(String city) async {
//     final response = await http.get(Uri.parse('$baseUrl/places/$city/'));
//     if (response.statusCode == 200) {
//       return jsonDecode(response.body) as List;
//     } else {
//       throw Exception('Failed to load places');
//     }
//   }
// }

// import 'dart:convert';
// import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl = 'http://10.0.2.2:8000/api';

  // ✅ Fetch places by city (already available)
  Future<List<dynamic>> getPlacesByCity(String city) async {
    //final response = await http.get(Uri.parse('$baseUrl/places/$city/'));
    final response =
        await http.get(Uri.parse('$baseUrl/places-by-city/$city/'));
    if (response.statusCode == 200) {
      return jsonDecode(response.body) as List;
    } else {
      throw Exception('Failed to load places by city');
    }
  }

  // ✅ Fetch all places or by optional tag (All, Popular, Famous, Recommended)
  Future<List<dynamic>> getPlaces({String? tag}) async {
    String url = '$baseUrl/places/';
    if (tag != null && tag.isNotEmpty && tag != "All") {
      url += '?tag=$tag';
    }

    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      return jsonDecode(response.body) as List;
    } else {
      throw Exception('Failed to load places');
    }
  }
}
