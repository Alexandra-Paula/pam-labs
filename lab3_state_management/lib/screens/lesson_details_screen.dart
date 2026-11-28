import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../cubits/course/course_cubit.dart';
import '../cubits/course/course_state.dart';
import '../theme/app_colors.dart';
import '../theme/course_style.dart';

class LessonDetailsScreen extends StatelessWidget {
  final String lessonId;

  const LessonDetailsScreen({super.key, required this.lessonId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: BlocBuilder<CourseCubit, CourseState>(
          builder: (context, state) {
            final lesson = state.course?.lessons
                .where((l) => l.id == lessonId)
                .firstOrNull;
            if (lesson == null) {
              return const Center(child: Text('Lesson not found'));
            }
            final favorite = state.favorites.contains(lesson.id);
            final status = lesson.locked
                ? 'Locked'
                : lesson.completed
                    ? 'Completed'
                    : 'Available';

            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 36),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 52,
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
                        Text('Lesson',
                            style: CourseStyle.text(
                                20, FontWeight.w600, CourseStyle.textDark)),
                        const Spacer(),
                        IconButton(
                          onPressed: () => context
                              .read<CourseCubit>()
                              .toggleFavorite(lesson.id),
                          icon: Icon(
                            favorite ? Icons.favorite : Icons.favorite_border,
                            color: favorite
                                ? CourseStyle.orange
                                : CourseStyle.textLight,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  Center(
                    child: SvgPicture.asset(
                      lesson.locked
                          ? 'images/play_white.svg'
                          : 'images/play_active.svg',
                      width: 96,
                      height: 96,
                    ),
                  ),
                  const SizedBox(height: 32),
                  Text(lesson.title,
                      style: CourseStyle.text(
                          24, FontWeight.w600, CourseStyle.textDark)),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(Icons.access_time,
                          size: 16, color: CourseStyle.textGrey),
                      const SizedBox(width: 4),
                      Text('${lesson.duration} min',
                          style: CourseStyle.text(
                              16, FontWeight.w400, CourseStyle.textGrey)),
                      const SizedBox(width: 12),
                      Text('·',
                          style: CourseStyle.text(
                              16, FontWeight.w400, CourseStyle.textGrey)),
                      const SizedBox(width: 12),
                      Text(status,
                          style: CourseStyle.text(
                              16, FontWeight.w500, CourseStyle.orange)),
                    ],
                  ),
                  const Spacer(),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: lesson.locked ? null : () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: CourseStyle.orange,
                        disabledBackgroundColor: const Color(0xFFFFE0CC),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: Text(
                        lesson.locked ? 'Locked' : 'Start lesson',
                        style: CourseStyle.text(
                            16, FontWeight.w600, Colors.white),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
