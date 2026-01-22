import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl = 'http://10.0.2.2:8000/api';

  Map<String, String> getHeaders(String token) => {
        'Content-Type': 'application/json',
        'Authorization': 'Token $token',
      };

  Future<http.Response> toggleWishlist(int placeId, String token) {
    final url = Uri.parse('$baseUrl/wishlist/toggle/$placeId/');
    return http.post(url, headers: getHeaders(token));
  }

  Future<http.Response> getWishlist(String token) {
    final url = Uri.parse('$baseUrl/wishlist/');
    return http.get(url, headers: getHeaders(token));
  }

  Future<http.Response> getNotifications(String token) {
    final url = Uri.parse('$baseUrl/notifications/');
    return http.get(url, headers: getHeaders(token));
  }

  Future<http.Response> markNotificationRead(int notificationId, String token) {
    final url = Uri.parse('$baseUrl/notifications/mark-read/$notificationId/');
    return http.post(url, headers: getHeaders(token));
  }
}
