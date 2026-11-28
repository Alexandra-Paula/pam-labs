import 'package:equatable/equatable.dart';

class PlanItem extends Equatable {
  final String id;
  final String title;
  final int completed;
  final int total;
  final double progress;
  final String iconUrl;

  const PlanItem({
    required this.id,
    required this.title,
    required this.completed,
    required this.total,
    required this.progress,
    required this.iconUrl,
  });

  @override
  List<Object?> get props => [id, title, completed, total, progress, iconUrl];
}

class HomeFeed extends Equatable {
  final String greeting;
  final String subtitle;
  final String avatarUrl;
  final String learnedTitle;
  final int learnedMinutes;
  final int goalMinutes;
  final double learnedProgress;
  final String myCoursesLabel;
  final String promptTitle;
  final String promptAction;
  final String promptImageUrl;
  final String planTitle;
  final List<PlanItem> planItems;
  final String meetupTitle;
  final String meetupSubtitle;
  final String meetupImageUrl;

  const HomeFeed({
    required this.greeting,
    required this.subtitle,
    required this.avatarUrl,
    required this.learnedTitle,
    required this.learnedMinutes,
    required this.goalMinutes,
    required this.learnedProgress,
    required this.myCoursesLabel,
    required this.promptTitle,
    required this.promptAction,
    required this.promptImageUrl,
    required this.planTitle,
    required this.planItems,
    required this.meetupTitle,
    required this.meetupSubtitle,
    required this.meetupImageUrl,
  });

  @override
  List<Object?> get props => [
    greeting,
    subtitle,
    avatarUrl,
    learnedTitle,
    learnedMinutes,
    goalMinutes,
    learnedProgress,
    myCoursesLabel,
    promptTitle,
    promptAction,
    promptImageUrl,
    planTitle,
    planItems,
    meetupTitle,
    meetupSubtitle,
    meetupImageUrl,
  ];
}