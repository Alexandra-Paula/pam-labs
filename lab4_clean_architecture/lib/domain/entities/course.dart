import 'package:equatable/equatable.dart';

import 'lesson.dart';

class CourseTab extends Equatable {
  final String id;
  final String label;

  const CourseTab({required this.id, required this.label});

  @override
  List<Object?> get props => [id, label];
}

class Course extends Equatable {
  final String id;
  final String title;
  final String duration;
  final int lessonCount;
  final double rating;
  final String heroLabel;
  final String heroImageUrl;
  final int videoCount;
  final int classCount;
  final String priceLabel;
  final String enrollLabel;
  final bool enrollEnabled;
  final List<CourseTab> tabs;
  final String description;
  final List<Lesson> lessons;

  const Course({
    required this.id,
    required this.title,
    required this.duration,
    required this.lessonCount,
    required this.rating,
    required this.heroLabel,
    required this.heroImageUrl,
    required this.videoCount,
    required this.classCount,
    required this.priceLabel,
    required this.enrollLabel,
    required this.enrollEnabled,
    required this.tabs,
    required this.description,
    required this.lessons,
  });

  @override
  List<Object?> get props => [
    id,
    title,
    duration,
    lessonCount,
    rating,
    heroLabel,
    heroImageUrl,
    videoCount,
    classCount,
    priceLabel,
    enrollLabel,
    enrollEnabled,
    tabs,
    description,
    lessons,
  ];
}