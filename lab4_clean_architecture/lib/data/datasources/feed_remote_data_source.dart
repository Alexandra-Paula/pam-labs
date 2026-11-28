import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../../core/constants/api_constants.dart';
import '../../core/error/exceptions.dart';
import '../models/course_model.dart';
import '../models/home_feed_model.dart';

abstract class FeedRemoteDataSource {
  Future<HomeFeedModel> getHomeFeed();
  Future<CourseModel> getCourseDetails();
}

class FeedRemoteDataSourceImpl implements FeedRemoteDataSource {
  final http.Client _client;

  FeedRemoteDataSourceImpl(this._client);

  @override
  Future<HomeFeedModel> getHomeFeed() async {
    final json = await _get(ApiConstants.feedPath);
    return _parse(() => HomeFeedModel.fromJson(json));
  }

  @override
  Future<CourseModel> getCourseDetails() async {
    final json = await _get(ApiConstants.detailsPath);
    return _parse(() => CourseModel.fromJson(json));
  }

  Future<Map<String, dynamic>> _get(String path) async {
    final uri = Uri.parse('${ApiConstants.baseUrl}$path');
    try {
      final response = await _client
          .get(uri, headers: {'Accept': 'application/json'})
          .timeout(ApiConstants.timeout);

      if (response.statusCode != 200) {
        throw ServerException(response.statusCode);
      }

      final decoded = jsonDecode(utf8.decode(response.bodyBytes));
      if (decoded is! Map<String, dynamic>) throw const ParsingException();
      return decoded;
    } on SocketException {
      throw const NetworkException();
    } on http.ClientException {
      throw const NetworkException();
    } on TimeoutException {
      throw const RequestTimeoutException();
    } on FormatException {
      throw const ParsingException();
    }
  }

  T _parse<T>(T Function() builder) {
    try {
      return builder();
    } catch (_) {
      throw const ParsingException();
    }
  }
}
