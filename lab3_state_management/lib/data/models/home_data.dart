class PlanItem {
  final String id;
  final String title;
  final int completed;
  final int total;
  final double progress;

  const PlanItem({
    required this.id,
    required this.title,
    required this.completed,
    required this.total,
    required this.progress,
  });

  factory PlanItem.fromJson(Map<String, dynamic> json) => PlanItem(
        id: json['id'] as String,
        title: json['title'] as String,
        completed: json['completed'] as int,
        total: json['total'] as int,
        progress: (json['progress'] as num).toDouble(),
      );
}

class HomeData {
  final String greeting;
  final String subtitle;
  final String learnedTitle;
  final int learnedMinutes;
  final int goalMinutes;
  final double learnedProgress;
  final String myCoursesLabel;
  final String promptTitle;
  final String promptAction;
  final String planTitle;
  final List<PlanItem> planItems;
  final String meetupTitle;
  final String meetupSubtitle;

  const HomeData({
    required this.greeting,
    required this.subtitle,
    required this.learnedTitle,
    required this.learnedMinutes,
    required this.goalMinutes,
    required this.learnedProgress,
    required this.myCoursesLabel,
    required this.promptTitle,
    required this.promptAction,
    required this.planTitle,
    required this.planItems,
    required this.meetupTitle,
    required this.meetupSubtitle,
  });

  /// [page] = obiectul "homePage" din JSON.
  factory HomeData.fromJson(Map<String, dynamic> page) {
    final header = page['header'] as Map<String, dynamic>;
    final learned = page['learnedToday'] as Map<String, dynamic>;
    final myCourses = page['myCourses'] as Map<String, dynamic>;
    final prompt = page['learningPrompt'] as Map<String, dynamic>;
    final plan = page['learningPlan'] as Map<String, dynamic>;
    final meetup = page['meetup'] as Map<String, dynamic>;

    return HomeData(
      greeting: header['greeting'] as String,
      subtitle: header['subtitle'] as String,
      learnedTitle: learned['title'] as String,
      learnedMinutes: learned['learnedMinutes'] as int,
      goalMinutes: learned['goalMinutes'] as int,
      learnedProgress: (learned['progress'] as num).toDouble(),
      myCoursesLabel: myCourses['actionLabel'] as String,
      promptTitle: prompt['title'] as String,
      promptAction: prompt['actionLabel'] as String,
      planTitle: plan['title'] as String,
      planItems: (plan['items'] as List)
          .map((e) => PlanItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      meetupTitle: meetup['title'] as String,
      meetupSubtitle: meetup['subtitle'] as String,
    );
  }
}
