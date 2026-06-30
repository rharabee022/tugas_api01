import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

void main() async {
  final dio = Dio(BaseOptions(baseUrl: 'https://appabsensi.mobileprojp.com/api'));
  
  try {
    final batchResponse = await dio.get('/batches');
    debugPrint('Batches: ${batchResponse.data}');
    
    final trainingResponse = await dio.get('/trainings');
    debugPrint('Trainings: ${trainingResponse.data}');
  } catch (e) {
    debugPrint('Error: $e');
  }
}
