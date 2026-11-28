import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../data/models/lesson.dart';
import '../theme/course_style.dart';

class LessonTile extends StatelessWidget {
  final Lesson lesson;
  final bool favorite;
  final VoidCallback onTap;
  final VoidCallback onFavorite;

  const LessonTile({
    super.key,
    required this.lesson,
    required this.favorite,
    required this.onTap,
    required this.onFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Padding(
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
                  // locked => iconita deschisa la culoare, ca in JSON
                  lesson.locked
                      ? 'images/play_white.svg'
                      : 'images/play_active.svg',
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
                  Text(
                    lesson.title,
                    style: CourseStyle.text(
                      16,
                      FontWeight.w600,
                      lesson.locked
                          ? CourseStyle.textGrey
                          : CourseStyle.textDark,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text('${lesson.duration} min',
                      style: CourseStyle.text(
                          16, FontWeight.w400, CourseStyle.textGrey)),
                ],
              ),
            ),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onFavorite,
              child: Padding(
                padding: const EdgeInsets.all(6),
                child: Icon(
                  favorite ? Icons.favorite : Icons.favorite_border,
                  size: 22,
                  color: favorite ? CourseStyle.orange : CourseStyle.textLight,
                ),
              ),
            ),
            const Icon(Icons.chevron_right_rounded,
                size: 22, color: CourseStyle.orange),
          ],
        ),
      ),
    );
  }
}
