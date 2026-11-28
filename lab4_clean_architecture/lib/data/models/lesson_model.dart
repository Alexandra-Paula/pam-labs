import '../../domain/entities/lesson.dart';

class LessonModel extends Lesson {
  const LessonModel({
    required super.id,
    required super.title,
    required super.duration,
    required super.durationSeconds,
    required super.completed,
    required super.locked,
    required super.playIconUrl,
  });

  /// Deserializare: JSON -> obiect
  factory LessonModel.fromJson(Map<String, dynamic> json) => LessonModel(
    id: json['id'] as String,
    title: json['title'] as String,
    duration: json['duration'] as String,
    durationSeconds: (json['durationSeconds'] as num).toInt(),
    completed: json['completed'] as bool,
    locked: json['locked'] as bool,
    playIconUrl: json['playIconUrl'] as String,
  );

  /// Serializare: obiect -> JSON
  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'duration': duration,
    'durationSeconds': durationSeconds,
    'completed': completed,
    'locked': locked,
    'playIconUrl': playIconUrl,
  };
}