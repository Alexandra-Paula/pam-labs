import '../../domain/entities/home_feed.dart';

class PlanItemModel extends PlanItem {
  const PlanItemModel({
    required super.id,
    required super.title,
    required super.completed,
    required super.total,
    required super.progress,
    required super.iconUrl,
  });

  factory PlanItemModel.fromJson(Map<String, dynamic> json) => PlanItemModel(
    id: json['id'] as String,
    title: json['title'] as String,
    completed: (json['completed'] as num).toInt(),
    total: (json['total'] as num).toInt(),
    progress: (json['progress'] as num).toDouble(),
    iconUrl: json['progressIconUrl'] as String,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'completed': completed,
    'total': total,
    'progress': progress,
    'iconUrl': iconUrl,
  };
}

class HomeFeedModel extends HomeFeed {
  const HomeFeedModel({
    required super.greeting,
    required super.subtitle,
    required super.avatarUrl,
    required super.learnedTitle,
    required super.learnedMinutes,
    required super.goalMinutes,
    required super.learnedProgress,
    required super.myCoursesLabel,
    required super.promptTitle,
    required super.promptAction,
    required super.promptImageUrl,
    required super.planTitle,
    required super.planItems,
    required super.meetupTitle,
    required super.meetupSubtitle,
    required super.meetupImageUrl,
  });

  /// Accepta atat raspunsul direct, cat si unul infasurat in "homePage".
  factory HomeFeedModel.fromJson(Map<String, dynamic> json) {
    final wrapped = json['homePage'];
    final page = wrapped is Map<String, dynamic> ? wrapped : json;

    final header = page['header'] as Map<String, dynamic>;
    final learned = page['learnedToday'] as Map<String, dynamic>;
    final myCourses = page['myCourses'] as Map<String, dynamic>;
    final prompt = page['learningPrompt'] as Map<String, dynamic>;
    final plan = page['learningPlan'] as Map<String, dynamic>;
    final meetup = page['meetup'] as Map<String, dynamic>;

    return HomeFeedModel(
      greeting: header['greeting'] as String,
      subtitle: header['subtitle'] as String,
      avatarUrl: header['avatarUrl'] as String,
      learnedTitle: learned['title'] as String,
      learnedMinutes: (learned['learnedMinutes'] as num).toInt(),
      goalMinutes: (learned['goalMinutes'] as num).toInt(),
      learnedProgress: (learned['progress'] as num).toDouble(),
      myCoursesLabel: myCourses['actionLabel'] as String,
      promptTitle: prompt['title'] as String,
      promptAction: prompt['actionLabel'] as String,
      promptImageUrl: prompt['imageUrl'] as String,
      planTitle: plan['title'] as String,
      planItems: (plan['items'] as List)
          .map((e) => PlanItemModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      meetupTitle: meetup['title'] as String,
      meetupSubtitle: meetup['subtitle'] as String,
      meetupImageUrl: meetup['imageUrl'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
    'greeting': greeting,
    'subtitle': subtitle,
    'avatarUrl': avatarUrl,
    'learnedTitle': learnedTitle,
    'learnedMinutes': learnedMinutes,
    'goalMinutes': goalMinutes,
    'learnedProgress': learnedProgress,
    'myCoursesLabel': myCoursesLabel,
    'promptTitle': promptTitle,
    'promptAction': promptAction,
    'promptImageUrl': promptImageUrl,
    'planTitle': planTitle,
    'planItems': planItems
        .map((p) => PlanItemModel(
      id: p.id,
      title: p.title,
      completed: p.completed,
      total: p.total,
      progress: p.progress,
      iconUrl: p.iconUrl,
    ).toJson())
        .toList(),
    'meetupTitle': meetupTitle,
    'meetupSubtitle': meetupSubtitle,
    'meetupImageUrl': meetupImageUrl,
  };
}