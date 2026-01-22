import 'dart:convert';

import 'package:darshannepal/screens/Auth_screen/model/auth_token_model.dart';
import 'package:darshannepal/screens/Auth_screen/model/login_model.dart';
import 'package:http/http.dart' as http;

class AuthService {
  final baseUrl = 'http://127.0.0.1:8000/auth';

  Future<AccessTokenModel?> login(String username, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/jwt/create/'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'username': username, 'password': password}),
    );

    if (response.statusCode == 200) {
      return AccessTokenModel.fromJson(jsonDecode(response.body));
    } else {
      return null;
    }
  }

  Future<LoginModel?> getUser(String token) async {
    final response = await http.get(
      Uri.parse('$baseUrl/users/me/'),
      headers: {'Authorization': 'Bearer $token'},
    );

    if (response.statusCode == 200) {
      return LoginModel.fromJson(jsonDecode(response.body));
    } else {
      return null;
    }
  }

  Future<bool> register(String username, String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/users/'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'username': username,
        'email': email,
        'password': password,
      }),
    );

    return response.statusCode == 201;
  }
}
