import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubits/course/course_cubit.dart';
import '../cubits/course/course_state.dart';
import '../../domain/entities/course.dart';
import '../theme/app_colors.dart';
import '../theme/course_style.dart';
import '../widgets/course_banner.dart';
import '../widgets/course_bottom_bar.dart';
import '../widgets/course_info_row.dart';
import '../widgets/course_tabs.dart';
import '../widgets/lesson_filter_bar.dart';
import '../widgets/lesson_search_bar.dart';
import '../widgets/lesson_tile.dart';
import '../widgets/state_views.dart';
import 'lesson_details_screen.dart';

class CourseOverviewScreen extends StatelessWidget {
  const CourseOverviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).padding.bottom;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          SafeArea(
            bottom: false,
            child: Column(
              children: [
                _buildHeader(context),
                const SizedBox(height: 38),
                Expanded(
                  child: BlocBuilder<CourseCubit, CourseState>(
                    builder: (context, state) {
                      switch (state.status) {
                        case CourseStatus.loading:
                          return const LoadingView();
                        case CourseStatus.error:
                          return MessageView(
                            icon: Icons.wifi_off_rounded,
                            title: 'Something went wrong',
                            subtitle: state.message ?? '',
                            actionLabel: 'Try again',
                            onAction: () => context.read<CourseCubit>().load(),
                          );
                        case CourseStatus.success:
                          return _Content(
                            state: state,
                            bottomInset: bottomInset,
                          );
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: BlocSelector<CourseCubit, CourseState, Course?>(
              selector: (s) => s.course,
              builder: (context, course) {
                if (course == null) return const SizedBox.shrink();
                return CourseBottomBar(
                  bottomInset: bottomInset,
                  priceLabel: course.priceLabel,
                  enrollLabel: course.enrollLabel,
                  enabled: course.enrollEnabled,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return SizedBox(
      height: 52,
      child: Padding(
        padding: const EdgeInsets.only(left: 24),
        child: Row(
          children: [
            GestureDetector(
              onTap: () => Navigator.pop(context),
              behavior: HitTestBehavior.opaque,
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Icon(Icons.arrow_back_ios_new,
                    size: 16, color: Colors.black),
              ),
            ),
            const SizedBox(width: 17),
            Text('Course Overview',
                style: CourseStyle.text(
                    20, FontWeight.w600, CourseStyle.textDark)),
          ],
        ),
      ),
    );
  }
}

class _Content extends StatelessWidget {
  final CourseState state;
  final double bottomInset;

  const _Content({required this.state, required this.bottomInset});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CourseCubit>();
    final course = state.course!;
    final lessons = state.visibleLessons;
    final showLessons = state.selectedTabId == 'lessons';

    return SingleChildScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: EdgeInsets.fromLTRB(36, 0, 36, 130 + bottomInset),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CourseBanner(
            imageUrl: course.heroImageUrl,
            label: course.heroLabel,
            videoCount: course.videoCount,
            classCount: course.classCount,
          ),
          const SizedBox(height: 33),
          CourseInfoRow(
            title: course.title,
            duration: course.duration,
            lessons: '${course.lessonCount} lessons',
            rating: course.rating.toString(),
          ),
          const SizedBox(height: 20),
          CourseTabs(
            tabs: course.tabs,
            selectedId: state.selectedTabId,
            onSelect: cubit.selectTab,
          ),
          const SizedBox(height: 20),
          if (showLessons) ...[
            LessonSearchBar(
              initialText: state.query,
              onChanged: cubit.search,
            ),
            const SizedBox(height: 12),
            LessonFilterBar(
              filter: state.filter,
              sort: state.sort,
              onFilter: cubit.setFilter,
              onSort: cubit.setSort,
            ),
            const SizedBox(height: 20),
            if (state.isEmpty)
              MessageView(
                icon: Icons.search_off_rounded,
                title: 'No lessons found',
                subtitle: state.filter == LessonFilter.favorites
                    ? 'You have not added any favorite lessons yet.'
                    : 'Try a different search or filter.',
              )
            else
              for (final lesson in lessons)
                LessonTile(
                  lesson: lesson,
                  favorite: state.favorites.contains(lesson.id),
                  onFavorite: () => cubit.toggleFavorite(lesson.id),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => LessonDetailsScreen(lessonId: lesson.id),
                    ),
                  ),
                ),
          ] else if (course.description.isEmpty)
            const MessageView(
              icon: Icons.description_outlined,
              title: 'No description yet',
              subtitle: 'This course has no description.',
            )
          else
            Text(
              course.description,
              style: CourseStyle.text(
                  15, FontWeight.w400, CourseStyle.textGrey, height: 1.5),
            ),
        ],
      ),
    );
  }
}