import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_colors.dart';
import '../widgets/user_header.dart';
import '../widgets/learned_today_card.dart';
import '../widgets/learning_banner.dart';
import '../widgets/learning_plan_section.dart';
import '../widgets/meetup_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const _headerBlue = Color(0xFF4157FF);

  @override
  Widget build(BuildContext context) {
    final topInset = MediaQuery.of(context).padding.top;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: Stack(
          children: [
            SafeArea(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        const UserHeader(),
                        const Positioned(
                          top: 110,
                          left: 20,
                          right: 20,
                          child: LearnedTodayCard(),
                        ),
                      ],
                    ),
                    const SizedBox(height: 70),
                    const LearningBanner(),
                    const SizedBox(height: 24),
                    const LearningPlanSection(),
                    const SizedBox(height: 15),
                    const MeetupCard(),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: topInset,
              child: const ColoredBox(color: _headerBlue),
            ),
          ],
        ),
      ),
    );
  }
}