import 'dart:convert';
import 'package:http/http.dart' as http;

enum HttpMethod { get, post, put, delete }

class THttpHelper {
  static const String _baseUrl = "https://api.yourdomain.com"; // Replace with your API base URL

  // Helper method to make a GET request
  static Future<Map<String, dynamic>> get(String endpoint) async {
    final response = await http.get(Uri.parse('$_baseUrl/$endpoint'));
    return _handleResponse(response);
  }

  // Helper method to make a POST request
  static Future<Map<String, dynamic>> post(String endpoint, dynamic data) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/$endpoint'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(data),
    );
    return _handleResponse(response);
  }

  // Helper method to make a PUT request
  static Future<Map<String, dynamic>> put(String endpoint, dynamic data) async {
    final response = await http.put(
      Uri.parse('$_baseUrl/$endpoint'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(data),
    );
    return _handleResponse(response);
  }

  // Helper method to make a DELETE request
  static Future<Map<String, dynamic>> delete(String endpoint) async {
    final response = await http.delete(Uri.parse('$_baseUrl/$endpoint'));
    return _handleResponse(response);
  }

  // Generic request method
  static Future<Map<String, dynamic>> request(HttpMethod method, String endpoint, {dynamic data}) async {
    http.Response response;
    final url = Uri.parse('$_baseUrl/$endpoint');
    final headers = {'Content-Type': 'application/json'};

    switch (method) {
      case HttpMethod.get:
        response = await http.get(url);
        break;
      case HttpMethod.post:
        response = await http.post(url, headers: headers, body: json.encode(data));
        break;
      case HttpMethod.put:
        response = await http.put(url, headers: headers, body: json.encode(data));
        break;
      case HttpMethod.delete:
        response = await http.delete(url, headers: headers, body: json.encode(data));
        break;
    }
    return _handleResponse(response);
  }

  // Handle the HTTP response
  static Map<String, dynamic> _handleResponse(http.Response response) {
    if (response.statusCode == 200 || response.statusCode == 201) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load data: ${response.statusCode}');
    }
  }
}
