import 'dart:convert';
import 'dart:developer' as dev;

import 'package:dio/dio.dart';
import 'package:elearning_afindo/data/api/api_client.dart';

class LessonApi {
  LessonApi(this._client);
  final ApiClient _client;

  Future<List> fetchLessons(String courseId) async {
    try {
      final res = await _client.dio.get('courses/$courseId.json');
      final rawData = res.data is String ? jsonDecode(res.data as String) : res.data;
      
      return (rawData['data'] as List).cast<Map<String, dynamic>>();
    } on DioException catch (e, stack) {
      dev.log('Struktur data tidak sesuai', error: e, stackTrace: stack);
      throw ApiException(e.response == null 
        ? 'Tidak dapat terhubung. Periksa koneksi internet.' 
        : 'Server sedang bermasalah. Silahkan coba beberapa saat lagi.'
      );
    } on FormatException catch (e, stack) {
      dev.log('Struktur data tidak sesuai', error: e, stackTrace: stack);
      throw ApiException('Terjadi kesalahan. Silahkan coba lagi.');
    } on TypeError catch (e, stack) {
      dev.log('Struktur data tidak sesuai', error: e, stackTrace: stack);
      throw ApiException('Terjadi kesalahan. Silahkan coba lagi.');
    }
  }
}
