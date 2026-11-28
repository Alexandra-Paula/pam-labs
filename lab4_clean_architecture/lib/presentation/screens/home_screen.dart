import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubits/home/home_cubit.dart';
import '../cubits/home/home_state.dart';
import '../theme/app_colors.dart';
import '../widgets/learned_today_card.dart';
import '../widgets/learning_banner.dart';
import '../widgets/learning_plan_section.dart';
import '../widgets/meetup_card.dart';
import '../widgets/state_views.dart';
import '../widgets/user_header.dart';
import 'course_overview_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        switch (state.status) {
          case HomeStatus.loading:
            return const Scaffold(
              backgroundColor: AppColors.background,
              body: LoadingView(),
            );
          case HomeStatus.error:
            return Scaffold(
              backgroundColor: AppColors.background,
              body: MessageView(
                icon: Icons.wifi_off_rounded,
                title: 'Something went wrong',
                subtitle: state.message ?? '',
                actionLabel: 'Try again',
                onAction: () => context.read<HomeCubit>().load(),
              ),
            );
          case HomeStatus.success:
            return _buildContent(context, state);
        }
      },
    );
  }

  Future<void> _onRefresh(BuildContext context) async {
    final error = await context.read<HomeCubit>().refresh();
    if (error != null && context.mounted) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(error)));
    }
  }

  Widget _buildContent(BuildContext context, HomeState state) {
    final data = state.data!;
    final topInset = MediaQuery.of(context).padding.top;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: Stack(
          children: [
            SafeArea(
              child: RefreshIndicator(
                onRefresh: () => _onRefresh(context),
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          UserHeader(
                            greeting: data.greeting,
                            subtitle: data.subtitle,
                            avatarUrl: data.avatarUrl,
                          ),
                          Positioned(
                            top: 110,
                            left: 20,
                            right: 20,
                            child: LearnedTodayCard(
                              title: data.learnedTitle,
                              actionLabel: data.myCoursesLabel,
                              learnedMinutes: data.learnedMinutes,
                              goalMinutes: data.goalMinutes,
                              progress: data.learnedProgress,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 70),
                      LearningBanner(
                        title: data.promptTitle,
                        actionLabel: data.promptAction,
                        imageUrl: data.promptImageUrl,
                      ),
                      LearningPlanSection(
                        title: data.planTitle,
                        items: data.planItems,
                        onItemTap: (_) => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const CourseOverviewScreen()),
                        ),
                      ),
                      const SizedBox(height: 15),
                      MeetupCard(
                        title: data.meetupTitle,
                        subtitle: data.meetupSubtitle,
                        imageUrl: data.meetupImageUrl,
                      ),
                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: topInset,
              child: const ColoredBox(color: AppColors.primaryBlue),
            ),
          ],
        ),
      ),
    );
  }
}