import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  // Update this with your backend URL
  // IMPORTANT: For Android emulator, use 'http://10.0.2.2:3000/api/v1'
  // For iOS simulator, use 'http://localhost:3000/api/v1'
  // For physical device, use your computer's IP: 'http://192.168.x.x:3000/api/v1'
  static const String baseUrl = 'http://10.0.2.2:3000/api/v1'; // Android emulator default

  static Future<Map<String, String>> _getHeaders({bool includeAuth = false}) async {
    final headers = {
      'Content-Type': 'application/json',
    };

    if (includeAuth) {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('access_token');
      if (token != null && token.isNotEmpty) {
        headers['Authorization'] = 'Bearer $token';
      }
    }

    return headers;
  }

  static Future<Map<String, dynamic>> _handleResponse(http.Response response) async {
    final responseData = json.decode(response.body);

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return responseData;
    } else {
      final error = responseData['error'] ?? {};
      throw ApiException(
        code: error['code'] ?? 'UNKNOWN_ERROR',
        message: error['message'] ?? 'An error occurred',
        statusCode: response.statusCode,
      );
    }
  }

  // Authentication endpoints
  static Future<Map<String, dynamic>> register({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    String? phone,
    required String userType,
  }) async {
    try {
      final url = Uri.parse('$baseUrl/auth/register');
      final headers = await _getHeaders();

      final requestBody = {
        'email': email,
        'password': password,
        'first_name': firstName,
        'last_name': lastName,
        'phone': phone,
        'user_type': userType,
      };
      
      final response = await http.post(
        url,
        headers: headers,
        body: json.encode(requestBody),
      ).timeout(
        const Duration(seconds: 30),
        onTimeout: () {
          throw ApiException(
            code: 'TIMEOUT',
            message: 'Request timed out. Please check your internet connection and ensure the backend is running.',
          );
        },
      );

      final data = await _handleResponse(response);
      
      // Store tokens if session is provided (auto-login after registration)
      if (data['session'] != null) {
        final prefs = await SharedPreferences.getInstance();
        final accessToken = data['session']['access_token'];
        final refreshToken = data['session']['refresh_token'];
        
        await prefs.setString('access_token', accessToken);
        await prefs.setString('refresh_token', refreshToken);
        await prefs.setString('user_id', data['user']['id']);
        await prefs.setString('user_type', data['user']['user_type']);
      }
      
      return data;
    } on ApiException {
      rethrow;
    } catch (e) {
      // Handle network errors and other exceptions
      if (e.toString().contains('Failed host lookup') ||
          e.toString().contains('Connection refused') ||
          e.toString().contains('Network is unreachable') ||
          e.toString().contains('SocketException')) {
        throw ApiException(
          code: 'NETWORK_ERROR',
          message: 'Unable to connect to server. Please check:\n1. Backend is running (npm run dev)\n2. Correct URL (Android emulator: http://10.0.2.2:3000/api/v1)\n3. Your internet connection',
        );
      }
      throw ApiException(
        code: 'UNKNOWN_ERROR',
        message: 'An unexpected error occurred: ${e.toString()}',
      );
    }
  }

  static Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    try {
      final url = Uri.parse('$baseUrl/auth/login');
      final headers = await _getHeaders();

      final response = await http.post(
        url,
        headers: headers,
        body: json.encode({
          'email': email,
          'password': password,
        }),
      ).timeout(
        const Duration(seconds: 30),
        onTimeout: () {
          throw ApiException(
            code: 'TIMEOUT',
            message: 'Request timed out. Please check your internet connection.',
          );
        },
      );

      final data = await _handleResponse(response);

      // Store tokens
      if (data['session'] != null) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('access_token', data['session']['access_token']);
        await prefs.setString('refresh_token', data['session']['refresh_token']);
        await prefs.setString('user_id', data['user']['id']);
        await prefs.setString('user_type', data['user']['user_type']);
      }

      return data;
    } on ApiException {
      rethrow;
    } catch (e) {
      // Handle network errors and other exceptions
      if (e.toString().contains('Failed host lookup') ||
          e.toString().contains('Connection refused') ||
          e.toString().contains('Network is unreachable')) {
        throw ApiException(
          code: 'NETWORK_ERROR',
          message: 'Unable to connect to server. Please check your internet connection and ensure the backend is running.',
        );
      }
      throw ApiException(
        code: 'UNKNOWN_ERROR',
        message: 'An unexpected error occurred: ${e.toString()}',
      );
    }
  }

  static Future<void> logout() async {
    final url = Uri.parse('$baseUrl/auth/logout');
    final headers = await _getHeaders(includeAuth: true);

    try {
      await http.post(url, headers: headers);
    } finally {
      // Clear stored tokens regardless of API response
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('access_token');
      await prefs.remove('refresh_token');
      await prefs.remove('user_id');
      await prefs.remove('user_type');
    }
  }

  static Future<Map<String, dynamic>> refreshToken() async {
    final url = Uri.parse('$baseUrl/auth/refresh');
    final prefs = await SharedPreferences.getInstance();
    final refreshToken = prefs.getString('refresh_token');

    if (refreshToken == null) {
      throw ApiException(code: 'NO_REFRESH_TOKEN', message: 'No refresh token available');
    }

    final response = await http.post(
      url,
      headers: await _getHeaders(),
      body: json.encode({'refresh_token': refreshToken}),
    );

    final data = await _handleResponse(response);

    // Update stored tokens
    if (data['session'] != null) {
      await prefs.setString('access_token', data['session']['access_token']);
      await prefs.setString('refresh_token', data['session']['refresh_token']);
    }

    return data;
  }

  // User endpoints
  static Future<Map<String, dynamic>> getCurrentUser() async {
    final url = Uri.parse('$baseUrl/users/me');
    final headers = await _getHeaders(includeAuth: true);

    final response = await http.get(url, headers: headers);
    return await _handleResponse(response);
  }

  static Future<Map<String, dynamic>> updateUserProfile({
    String? firstName,
    String? lastName,
    String? phone,
    String? profileImageUrl,
    String? userType,
  }) async {
    final url = Uri.parse('$baseUrl/users/me');
    final headers = await _getHeaders(includeAuth: true);

    final body = <String, dynamic>{};
    if (firstName != null) body['first_name'] = firstName;
    if (lastName != null) body['last_name'] = lastName;
    if (phone != null) body['phone'] = phone;
    if (profileImageUrl != null) body['profile_image_url'] = profileImageUrl;
    if (userType != null) body['user_type'] = userType;

    final response = await http.patch(
      url,
      headers: headers,
      body: json.encode(body),
    );

    return await _handleResponse(response);
  }

  // Password reset
  static Future<void> requestPasswordReset({required String email}) async {
    final url = Uri.parse('$baseUrl/auth/password-reset/request');
    final headers = await _getHeaders();

    await http.post(
      url,
      headers: headers,
      body: json.encode({'email': email}),
    );
  }

  // Phone verification
  static Future<void> requestPhoneOtp({required String phone}) async {
    final url = Uri.parse('$baseUrl/auth/phone/request-otp');
    final headers = await _getHeaders();

    await http.post(
      url,
      headers: headers,
      body: json.encode({'phone': phone}),
    );
  }

  static Future<Map<String, dynamic>> verifyPhoneOtp({
    required String phone,
    required String token,
  }) async {
    final url = Uri.parse('$baseUrl/auth/phone/verify-otp');
    final headers = await _getHeaders();

    final response = await http.post(
      url,
      headers: headers,
      body: json.encode({
        'phone': phone,
        'token': token,
      }),
    );

    final data = await _handleResponse(response);

    // Store tokens if login successful
    if (data['session'] != null) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('access_token', data['session']['access_token']);
      await prefs.setString('refresh_token', data['session']['refresh_token']);
      await prefs.setString('user_id', data['user']['id']);
      await prefs.setString('user_type', data['user']['user_type']);
    }

    return data;
  }

  // Business appointments
  static Future<Map<String, dynamic>> getBusinessAppointments({
    String? status,
  }) async {
    final queryParams = <String, String>{};
    if (status != null) {
      queryParams['status'] = status;
    }
    
    final uri = Uri.parse('$baseUrl/businesses/me/appointments')
        .replace(queryParameters: queryParams);
    
    final headers = await _getHeaders(includeAuth: true);
    final response = await http.get(uri, headers: headers);
    return await _handleResponse(response);
  }

  // Customer appointments
  static Future<Map<String, dynamic>> getCustomerAppointments({
    String? status,
  }) async {
    final queryParams = <String, String>{};
    if (status != null) {
      queryParams['status'] = status;
    }
    
    final uri = Uri.parse('$baseUrl/appointments/me')
        .replace(queryParameters: queryParams);
    
    final headers = await _getHeaders(includeAuth: true);
    final response = await http.get(uri, headers: headers);
    return await _handleResponse(response);
  }

  // Business endpoints
  static Future<Map<String, dynamic>> createBusiness({
    required String businessName,
    required String address,
    String? city,
    String? state,
    String? zipCode,
    String? phone,
    String? description,
    double? latitude,
    double? longitude,
    List<Map<String, dynamic>>? services,
    List<Map<String, dynamic>>? availability,
  }) async {
    final url = Uri.parse('$baseUrl/businesses');
    final headers = await _getHeaders(includeAuth: true);
    
    final body = {
      'business_name': businessName,
      'address': address,
      if (city != null) 'city': city,
      if (state != null) 'state': state,
      if (zipCode != null) 'zip_code': zipCode,
      if (phone != null) 'phone': phone,
      if (description != null) 'description': description,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (services != null) 'services': services,
      if (availability != null) 'availability': availability,
    };
    
    final response = await http.post(
      url,
      headers: headers,
      body: json.encode(body),
    );
    return await _handleResponse(response);
  }

  static Future<Map<String, dynamic>> getBusinessProfile() async {
    final url = Uri.parse('$baseUrl/businesses/me');
    final headers = await _getHeaders(includeAuth: true);
    final response = await http.get(url, headers: headers);
    return await _handleResponse(response);
  }

  static Future<Map<String, dynamic>> getBusinessServices() async {
    final url = Uri.parse('$baseUrl/businesses/me/services');
    final headers = await _getHeaders(includeAuth: true);
    final response = await http.get(url, headers: headers);
    return await _handleResponse(response);
  }

  static Future<Map<String, dynamic>> getBusinessReviews() async {
    final url = Uri.parse('$baseUrl/businesses/me/reviews');
    final headers = await _getHeaders(includeAuth: true);
    final response = await http.get(url, headers: headers);
    return await _handleResponse(response);
  }

  static Future<Map<String, dynamic>> getBusinessAvailability() async {
    final url = Uri.parse('$baseUrl/businesses/me/availability');
    final headers = await _getHeaders(includeAuth: true);
    final response = await http.get(url, headers: headers);
    return await _handleResponse(response);
  }

  // Public endpoints (for customer home page)
  static Future<Map<String, dynamic>> getBusinesses({
    int limit = 20,
    int offset = 0,
  }) async {
    try {
      final queryParams = <String, String>{
        'limit': limit.toString(),
        'offset': offset.toString(),
      };
      
      final uri = Uri.parse('$baseUrl/businesses')
          .replace(queryParameters: queryParams);
      
      final headers = await _getHeaders(includeAuth: false);
      final response = await http.get(uri, headers: headers);
      final data = await _handleResponse(response);
      return data;
    } catch (e) {
      rethrow;
    }
  }

  static Future<Map<String, dynamic>> getServiceCategories() async {
    try {
      final url = Uri.parse('$baseUrl/services/categories');
      final headers = await _getHeaders(includeAuth: false);
      final response = await http.get(url, headers: headers);
      final data = await _handleResponse(response);
      return data;
    } catch (e) {
      rethrow;
    }
  }
}

class ApiException implements Exception {
  final String code;
  final String message;
  final int statusCode;

  ApiException({
    required this.code,
    required this.message,
    this.statusCode = 0,
  });

  @override
  String toString() => message;
}

