class Lesson {
  final String id;
  final String title;
  final String duration;
  final int durationSeconds;
  final bool completed;
  final bool locked;

  const Lesson({
    required this.id,
    required this.title,
    required this.duration,
    required this.durationSeconds,
    required this.completed,
    required this.locked,
  });

  factory Lesson.fromJson(Map<String, dynamic> json) => Lesson(
        id: json['id'] as String,
        title: json['title'] as String,
        duration: json['duration'] as String,
        durationSeconds: json['durationSeconds'] as int,
        completed: json['completed'] as bool,
        locked: json['locked'] as bool,
      );
}
