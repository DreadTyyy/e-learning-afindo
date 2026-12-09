import 'dart:convert';

import 'package:elearning_afindo/data/api/api_client.dart';

class LessonApi {
  LessonApi(this._client);
  final ApiClient _client;

  Future<List> fetchLessons(String courseId) async {
    try {
      final res = await _client.dio.get('courses/$courseId.json');
      final rawData = res.data is String ? jsonDecode(res.data as String) : res.data;
      
      return (rawData['data'] as List).cast<Map<String, dynamic>>();
    } on FormatException catch (e) {
      throw ApiException('Terjadi kesalahan format data: ${e.message}');
    }
  }
}
