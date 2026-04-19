import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://69e1e76eb1cb62b9f3177717.mockapi.io/tnah2210',
      connectTimeout: const Duration(seconds: 5),
      receiveTimeout: const Duration(seconds: 5),
    ),
  );

  Future<bool> login(String email, String password) async {
    try {
      final response = await _dio.get('/users');

      final data = List<Map<String, dynamic>>.from(response.data);

      for (final user in data) {
        if (user['email'] == email && user['password'] == password) {
          return true;
        }
      }

      return false;
    } catch (e) {
      throw Exception('Lỗi API');
    }
  }
}