import 'package:flutter/material.dart';

import '../../domain/entities/course.dart';
import '../theme/course_style.dart';

class CourseTabs extends StatelessWidget {
  final List<CourseTab> tabs;
  final String selectedId;
  final ValueChanged<String> onSelect;

  const CourseTabs({
    super.key,
    required this.tabs,
    required this.selectedId,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 59),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final tab in tabs) ...[
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => onSelect(tab.id),
              child: _TabLabel(
                label: tab.label,
                selected: tab.id == selectedId,
              ),
            ),
            const SizedBox(width: 20),
          ],
        ],
      ),
    );
  }
}

class _TabLabel extends StatelessWidget {
  final String label;
  final bool selected;

  const _TabLabel({required this.label, required this.selected});

  @override
  Widget build(BuildContext context) {
    return IntrinsicWidth(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            label,
            textAlign: TextAlign.center,
            style: CourseStyle.text(
              18,
              FontWeight.w600,
              selected ? CourseStyle.orange : CourseStyle.textLight,
              height: 1.17,
            ),
          ),
          const SizedBox(height: 3),
          Container(
            height: 2,
            decoration: BoxDecoration(
              color: selected ? CourseStyle.orange : Colors.transparent,
              borderRadius: BorderRadius.circular(1),
            ),
          ),
        ],
      ),
    );
  }
}