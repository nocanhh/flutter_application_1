import 'package:dio/dio.dart';
import 'model/auth_response.dart';
import 'model/user.dart';

class AuthApiService {
  final Dio _dio = Dio();
  static const String baseUrl = 'https://dummyjson.com/auth';

  // Đăng nhập
  Future<AuthResponse> login(String username, String password) async {
    try {
      final response = await _dio.post(
        '$baseUrl/login',
        data: {'username': username, 'password': password, 'expiresInMins': 30},
      );

      if (response.statusCode == 200) {
        return AuthResponse.fromJson(response.data);
      } else {
        throw Exception('Đăng nhập thất bại: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Lỗi khi đăng nhập: $e');
    }
  }

  // Làm mới token
  Future<AuthResponse> refreshToken(String refreshToken) async {
    try {
      final response = await _dio.post(
        '$baseUrl/refresh',
        data: {'refreshToken': refreshToken, 'expiresInMins': 30},
      );

      if (response.statusCode == 200) {
        return AuthResponse.fromJson(response.data);
      } else {
        throw Exception('Làm mới token thất bại: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Lỗi khi làm mới token: $e');
    }
  }

  // Lấy thông tin user hiện tại
  Future<User> getCurrentUser(String accessToken) async {
    try {
      final response = await _dio.get(
        '$baseUrl/me',
        options: Options(headers: {'Authorization': 'Bearer $accessToken'}),
      );

      if (response.statusCode == 200) {
        return User.fromJson(response.data);
      } else {
        throw Exception('Lấy thông tin user thất bại: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Lỗi khi lấy thông tin user: $e');
    }
  }
}

var authAPI = AuthApiService();
