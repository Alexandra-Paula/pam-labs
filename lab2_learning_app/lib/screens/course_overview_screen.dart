import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/course_style.dart';
import '../widgets/course_banner.dart';
import '../widgets/course_info_row.dart';
import '../widgets/course_tabs.dart';
import '../widgets/lesson_tile.dart';
import '../widgets/course_bottom_bar.dart';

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
                  child: SingleChildScrollView(
                    padding: EdgeInsets.fromLTRB(36, 0, 36, 130 + bottomInset),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CourseBanner(),
                        SizedBox(height: 33),
                        CourseInfoRow(
                          title: 'React Front To back',
                          duration: '6h 30min',
                          lessons: '7 lessons',
                          rating: '4.9',
                        ),
                        SizedBox(height: 20),
                        CourseTabs(),
                        SizedBox(height: 26),
                        LessonTile(
                            title: 'Introduction to React',
                            duration: '04:28 min',
                            active: true),
                        LessonTile(
                            title: 'Understanding React',
                            duration: '06:12 min'),
                        LessonTile(
                            title: 'Create first React project',
                            duration: '43:58 min'),
                        LessonTile(
                            title: 'Build React Components',
                            duration: '26:18 min'),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: CourseBottomBar(bottomInset: bottomInset),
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