import 'lesson.dart';

class Course {
  final String id;
  final String title;
  final String duration;
  final int lessonCount;
  final double rating;
  final int videoCount;
  final int classCount;
  final String priceLabel;
  final String enrollLabel;
  final bool enrollEnabled;
  final List<Lesson> lessons;

  const Course({
    required this.id,
    required this.title,
    required this.duration,
    required this.lessonCount,
    required this.rating,
    required this.videoCount,
    required this.classCount,
    required this.priceLabel,
    required this.enrollLabel,
    required this.enrollEnabled,
    required this.lessons,
  });

  /// [page] = obiectul "courseOverviewPage" din JSON.
  factory Course.fromJson(Map<String, dynamic> page) {
    final course = page['course'] as Map<String, dynamic>;
    final hero = course['hero'] as Map<String, dynamic>;
    final actions = page['actions'] as Map<String, dynamic>;
    final price = actions['price'] as Map<String, dynamic>;
    final enroll = actions['enroll'] as Map<String, dynamic>;

    return Course(
      id: course['id'] as String,
      title: course['title'] as String,
      duration: course['duration'] as String,
      lessonCount: course['lessonCount'] as int,
      rating: (course['rating'] as num).toDouble(),
      videoCount: hero['videoCount'] as int,
      classCount: hero['classCount'] as int,
      priceLabel: price['label'] as String,
      enrollLabel: enroll['label'] as String,
      enrollEnabled: enroll['enabled'] as bool,
      lessons: (course['lessons'] as List)
          .map((e) => Lesson.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}
