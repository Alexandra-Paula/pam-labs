import '../../domain/entities/course.dart';
import 'lesson_model.dart';

class CourseModel extends Course {
  const CourseModel({
    required super.id,
    required super.title,
    required super.duration,
    required super.lessonCount,
    required super.rating,
    required super.heroLabel,
    required super.heroImageUrl,
    required super.videoCount,
    required super.classCount,
    required super.priceLabel,
    required super.enrollLabel,
    required super.enrollEnabled,
    required super.tabs,
    required super.description,
    required super.lessons,
  });

  factory CourseModel.fromJson(Map<String, dynamic> json) {
    final wrapped = json['courseOverviewPage'];
    final page = wrapped is Map<String, dynamic> ? wrapped : json;

    final course = page['course'] as Map<String, dynamic>;
    final hero = course['hero'] as Map<String, dynamic>;
    final actions = page['actions'] as Map<String, dynamic>;
    final price = actions['price'] as Map<String, dynamic>;
    final enroll = actions['enroll'] as Map<String, dynamic>;
    final tabsJson = (course['tabs'] as Map<String, dynamic>)['items'] as List;
    final descriptionJson = course['description'] as Map<String, dynamic>?;

    return CourseModel(
      id: course['id'] as String,
      title: course['title'] as String,
      duration: course['duration'] as String,
      lessonCount: (course['lessonCount'] as num).toInt(),
      rating: (course['rating'] as num).toDouble(),
      heroLabel: hero['label'] as String,
      heroImageUrl: hero['imageUrl'] as String,
      videoCount: (hero['videoCount'] as num).toInt(),
      classCount: (hero['classCount'] as num).toInt(),
      priceLabel: price['label'] as String,
      enrollLabel: enroll['label'] as String,
      enrollEnabled: enroll['enabled'] as bool,
      tabs: tabsJson
          .map((e) => CourseTab(
        id: (e as Map<String, dynamic>)['id'] as String,
        label: e['label'] as String,
      ))
          .toList(),
      description: (descriptionJson?['text'] as String?) ?? '',
      lessons: (course['lessons'] as List)
          .map((e) => LessonModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'duration': duration,
    'lessonCount': lessonCount,
    'rating': rating,
    'heroLabel': heroLabel,
    'heroImageUrl': heroImageUrl,
    'videoCount': videoCount,
    'classCount': classCount,
    'priceLabel': priceLabel,
    'enrollLabel': enrollLabel,
    'enrollEnabled': enrollEnabled,
    'tabs': tabs.map((t) => {'id': t.id, 'label': t.label}).toList(),
    'description': description,
    'lessons': lessons
        .map((l) => LessonModel(
      id: l.id,
      title: l.title,
      duration: l.duration,
      durationSeconds: l.durationSeconds,
      completed: l.completed,
      locked: l.locked,
      playIconUrl: l.playIconUrl,
    ).toJson())
        .toList(),
  };
}