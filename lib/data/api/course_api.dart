import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:elearning_afindo/data/api/api_client.dart';

class CourseApi {
  CourseApi(this._client);
  final ApiClient _client;

  Future<List> fetchCourses() async {
    try {
      final res = await _client.dio.get('courses.json');
      final rawData = res.data is String ? jsonDecode(res.data as String) : res.data;
      
      return (rawData['data'] as List).cast<Map<String, dynamic>>();
    } on DioException catch (e) {
      throw ApiException(e.response == null 
        ? 'Tidak dapat terhubung. Periksa koneksi internet.' 
        : 'Server sedang bermasalah. Silahkan coba beberapa saat lagi.'
      );
    } on FormatException catch (e) {
      throw ApiException('Terjadi kesalahan format data: ${e.message}');
    } 
  }
}
