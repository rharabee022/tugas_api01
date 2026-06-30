import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../models/user_model.dart';
import 'dart:io';
import 'package:flutter/foundation.dart';

class ApiService {
  // SINGLETON PATTERN
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;

  static const String baseUrl = 'https://appabsensi.mobileprojp.com/api';
  final Dio _dio;
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  // CACHE DATA MEMORY (Super fast access)
  List<dynamic> batches = [];
  List<dynamic> trainings = [];

  ApiService._internal() : _dio = Dio(BaseOptions(baseUrl: baseUrl)) {
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        final isPublicEndpoint = options.path.contains('/login') || 
                                 options.path.contains('/register') || 
                                 options.path.contains('/batches') || 
                                 options.path.contains('/trainings');
                                 
        if (!isPublicEndpoint) {
          final token = await getToken();
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }
        }
        
        options.headers['Accept'] = 'application/json';
        return handler.next(options);
      },
    ));
  }

  Future<void> saveToken(String token) async {
    await _storage.write(key: 'jwt_token', value: token);
  }

  Future<String?> getToken() async {
    return await _storage.read(key: 'jwt_token');
  }

  Future<void> deleteToken() async {
    await _storage.delete(key: 'jwt_token');
  }

  // FETCH BATCH AND TRAINING ONCE (Background)
  Future<void> prefetchData() async {
    try {
      final results = await Future.wait([
        _dio.get('/batches'),
        _dio.get('/trainings'),
      ]);
      batches = results[0].data['data'] ?? [];
      trainings = results[1].data['data'] ?? [];
    } catch (e) {
      debugPrint('Error prefetching data: $e');
    }
  }

  Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      final response = await _dio.post('/login', data: {
        'email': email,
        'password': password,
      });

      String? token;
      if (response.data['token'] != null) {
        token = response.data['token'];
      } else if (response.data['data'] != null && response.data['data']['token'] != null) {
        token = response.data['data']['token'];
      }

      if (token != null) {
        await saveToken(token);
        return {'success': true, 'message': 'Login successful'};
      }
      return {'success': false, 'message': 'Token not found in response'};
    } on DioException catch (e) {
      String message = 'Login failed';
      if (e.response?.data != null && e.response?.data is Map) {
        final data = e.response?.data as Map;
        if (data.containsKey('message')) {
          message = data['message'];
        }
        if (data.containsKey('errors') && data['errors'] is Map) {
          final errors = data['errors'] as Map;
          if (errors.isNotEmpty) {
            message = errors.values.first[0].toString();
          }
        }
      } else if (e.response?.data != null) {
        message = e.response!.data.toString();
      }
      return {'success': false, 'message': message};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> register({
    required String name,
    required String email,
    required String password,
    required String gender,
    required String batchId,
    required String trainingId,
    File? profilePhoto,
  }) async {
    try {
      FormData formData = FormData.fromMap({
        'name': name,
        'email': email,
        'password': password,
        'jenis_kelamin': gender,
        'batch_id': batchId,
        'training_id': trainingId,
      });

      if (profilePhoto != null) {
        formData.files.add(
          MapEntry(
            'profile_photo',
            await MultipartFile.fromFile(profilePhoto.path),
          ),
        );
      }

      await _dio.post('/register', data: formData);
      return {'success': true, 'message': 'Registration successful'};
    } on DioException catch (e) {
      String message = 'Registration failed';
      debugPrint('Registration Error: ${e.response?.data}');
      if (e.response?.data != null) {
        final data = e.response!.data;
        if (data['errors'] != null && data['errors'] is Map) {
          final errors = data['errors'] as Map;
          if (errors.isNotEmpty) {
            final firstKey = errors.keys.first;
            message = errors[firstKey][0]?.toString() ?? 'Registration failed';
          }
        } else if (data['message'] != null) {
          message = data['message']?.toString() ?? 'Registration failed';
        }
      }
      return {'success': false, 'message': message};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<UserModel?> getProfile() async {
    try {
      final response = await _dio.get('/profile');
      var data = response.data;
      if (data['data'] != null) {
        return UserModel.fromJson(data['data']);
      } else {
        return UserModel.fromJson(data);
      }
    } catch (e) {
      debugPrint('Error getting profile: $e');
      return null;
    }
  }

  Future<Map<String, dynamic>> updateProfile(String name) async {
    try {
      await _dio.put('/profile', data: {'name': name});
      return {'success': true, 'message': 'Profile updated successfully'};
    } on DioException catch (e) {
      String message = 'Failed to update profile';
      if (e.response?.data != null && e.response?.data['message'] != null) {
        message = e.response?.data['message'];
      }
      return {'success': false, 'message': message};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<bool> updateProfilePhoto(String base64Image) async {
    try {
      final response = await _dio.put('/profile', data: {'profile_photo': base64Image});
      return response.statusCode == 200 || response.statusCode == 201;
    } catch (e) {
      debugPrint('Error updating profile photo: $e');
      return false;
    }
  }
}
