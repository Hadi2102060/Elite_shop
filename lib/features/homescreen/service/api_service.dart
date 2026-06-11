import 'dart:convert';
import 'dart:async';
import 'dart:io';
import 'package:http/http.dart' as http;

class ApiService {
  static const int timeoutSeconds = 15;
  static const int maxRetries = 2;
  static const String baseUrl = 'https://hadi.olivosoft.com/products.php';

  static Future<List<dynamic>> fetchProducts({int retryCount = 0}) async {
    try {
      final raw = await _fetchProductsWithTimeout();

      if (raw is List) return raw;

      if (raw is Map && raw.values.isNotEmpty) {
        final listVal = raw.values.firstWhere(
          (v) => v is List,
          orElse: () => null,
        );
        if (listVal is List) return listVal;
      }

      return [raw];
    } catch (e) {
      if (retryCount < maxRetries) {
        await Future.delayed(Duration(seconds: 2 + retryCount));
        return fetchProducts(retryCount: retryCount + 1);
      }
      rethrow;
    }
  }

  static Future<dynamic> _fetchProductsWithTimeout() async {
    try {
      final uri = Uri.parse(baseUrl);

      final response = await http
          .get(uri)
          .timeout(
            const Duration(seconds: timeoutSeconds),
            onTimeout: () {
              throw TimeoutException(
                'Connection timeout after $timeoutSeconds seconds',
              );
            },
          );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else if (response.statusCode == 503) {
        throw Exception('Server temporarily unavailable. Please try again.');
      } else if (response.statusCode == 500) {
        throw Exception('Server error. Please try again later.');
      } else {
        throw Exception(
          'Failed to load products (HTTP ${response.statusCode})',
        );
      }
    } on TimeoutException {
      throw Exception('Network timeout: Please check your connection');
    } on SocketException {
      throw Exception('Connection error: Check your internet connection');
    } on FormatException {
      throw Exception('Invalid response format from server');
    } catch (e) {
      throw Exception('Network error: ${e.toString()}');
    }
  }
}
