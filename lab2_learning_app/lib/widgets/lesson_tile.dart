import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../theme/course_style.dart';

class LessonTile extends StatelessWidget {
  final String title;
  final String duration;
  final bool active;

  const LessonTile({
    super.key,
    required this.title,
    required this.duration,
    this.active = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 28),
      child: Row(
        children: [
          SizedBox(
            width: 42,
            height: 42,
            child: OverflowBox(
              maxWidth: 62,
              maxHeight: 62,
              child: SvgPicture.asset(
                active ? 'images/play_active.svg' : 'images/play_white.svg',
                width: 62,
                height: 62,
              ),
            ),
          ),
          const SizedBox(width: 24),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: CourseStyle.text(
                        16, FontWeight.w600, CourseStyle.textDark)),
                const SizedBox(height: 4),
                Text(duration,
                    style: CourseStyle.text(
                        16, FontWeight.w400, CourseStyle.textGrey)),
              ],
            ),
          ),
          const Icon(Icons.chevron_right_rounded,
              size: 22, color: CourseStyle.orange),
        ],
      ),
    );
  }
}