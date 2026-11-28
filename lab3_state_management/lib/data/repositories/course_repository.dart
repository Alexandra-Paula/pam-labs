import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../models/course.dart';
import '../models/home_data.dart';

/// Incarca asincron datele din fisierul JSON inclus in proiect.
class CourseRepository {
  /// Pune pe `true` ca sa demonstrezi starea Error.
  final bool simulateError;

  const CourseRepository({this.simulateError = false});

  static const _path = 'assets/data/lab_v4.json';

  Future<Map<String, dynamic>> _loadJson() async {
    // simulam latenta ca sa se vada starea Loading
    await Future.delayed(const Duration(milliseconds: 1200));
    if (simulateError) {
      throw Exception('Simulated loading error');
    }
    final raw = await rootBundle.loadString(_path);
    return jsonDecode(raw) as Map<String, dynamic>;
  }

  Future<HomeData> fetchHome() async {
    final json = await _loadJson();
    return HomeData.fromJson(json['homePage'] as Map<String, dynamic>);
  }

  Future<Course> fetchCourse() async {
    final json = await _loadJson();
    return Course.fromJson(json['courseOverviewPage'] as Map<String, dynamic>);
  }
}
