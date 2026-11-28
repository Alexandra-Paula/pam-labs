import 'package:flutter/material.dart';
import '../theme/course_style.dart';

class CourseTabs extends StatelessWidget {
  const CourseTabs({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 59),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 102,
            child: Column(
              children: [
                Text('Lessons',
                    style: CourseStyle.text(
                        18, FontWeight.w600, CourseStyle.orange,
                        height: 1.17)),
                const SizedBox(height: 3),
                Container(
                  height: 2,
                  decoration: BoxDecoration(
                    color: CourseStyle.orange,
                    borderRadius: BorderRadius.circular(1),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 20),
          Text('Description',
              style: CourseStyle.text(
                  18, FontWeight.w600, CourseStyle.textLight,
                  height: 1.17)),
        ],
      ),
    );
  }
}