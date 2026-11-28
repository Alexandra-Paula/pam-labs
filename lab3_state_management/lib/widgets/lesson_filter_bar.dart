import 'package:flutter/material.dart';

import '../cubits/course/course_state.dart';
import '../theme/course_style.dart';

class LessonFilterBar extends StatelessWidget {
  final LessonFilter filter;
  final LessonSort sort;
  final ValueChanged<LessonFilter> onFilter;
  final ValueChanged<LessonSort> onSort;

  const LessonFilterBar({
    super.key,
    required this.filter,
    required this.sort,
    required this.onFilter,
    required this.onSort,
  });

  static const _filterLabels = {
    LessonFilter.all: 'All',
    LessonFilter.unlocked: 'Unlocked',
    LessonFilter.locked: 'Locked',
    LessonFilter.favorites: 'Favorites',
  };

  static const _sortLabels = {
    LessonSort.none: 'Default order',
    LessonSort.titleAZ: 'Title A–Z',
    LessonSort.shortest: 'Shortest first',
    LessonSort.longest: 'Longest first',
  };

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (final f in LessonFilter.values)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(_filterLabels[f]!),
                      selected: filter == f,
                      onSelected: (_) => onFilter(f),
                      showCheckmark: false,
                      backgroundColor: Colors.white,
                      selectedColor: CourseStyle.orange,
                      side: BorderSide.none,
                      labelStyle: CourseStyle.text(
                        13,
                        FontWeight.w500,
                        filter == f ? Colors.white : CourseStyle.textGrey,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        PopupMenuButton<LessonSort>(
          tooltip: 'Sort',
          initialValue: sort,
          icon: Icon(
            Icons.sort_rounded,
            color: sort == LessonSort.none
                ? CourseStyle.textGrey
                : CourseStyle.orange,
          ),
          onSelected: onSort,
          itemBuilder: (_) => [
            for (final s in LessonSort.values)
              PopupMenuItem(value: s, child: Text(_sortLabels[s]!)),
          ],
        ),
      ],
    );
  }
}
