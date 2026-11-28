import 'package:flutter/material.dart';
import '../theme/course_style.dart';

class CourseInfoRow extends StatelessWidget {
  final String title;
  final String duration;
  final String lessons;
  final String rating;

  const CourseInfoRow({
    super.key,
    required this.title,
    required this.duration,
    required this.lessons,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    final grey = CourseStyle.text(16, FontWeight.w400, CourseStyle.textGrey);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: CourseStyle.text(20, FontWeight.w600, CourseStyle.textDark)),
        const SizedBox(height: 8),
        Row(
          children: [
            const Icon(Icons.access_time, size: 16, color: CourseStyle.textGrey),
            const SizedBox(width: 4),
            Text(duration, style: grey),
            const SizedBox(width: 8),
            Text('·', style: grey),
            const SizedBox(width: 8),
            Text(lessons, style: grey),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 5),
              decoration: BoxDecoration(
                color: const Color(0x1AFF7401),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.star, size: 16, color: Color(0xFFFFB800)),
                  const SizedBox(width: 3),
                  Text(rating,
                      style: CourseStyle.text(
                          14, FontWeight.w600, CourseStyle.orange)),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}