import 'package:equatable/equatable.dart';

import '../../data/models/course.dart';
import '../../data/models/lesson.dart';

enum CourseStatus { loading, success, error }

enum LessonFilter { all, unlocked, locked, favorites }

enum LessonSort { none, titleAZ, shortest, longest }

class CourseState extends Equatable {
  final CourseStatus status;
  final Course? course;
  final String query;
  final LessonFilter filter;
  final LessonSort sort;
  final Set<String> favorites;
  final String? message;

  const CourseState({
    this.status = CourseStatus.loading,
    this.course,
    this.query = '',
    this.filter = LessonFilter.all,
    this.sort = LessonSort.none,
    this.favorites = const {},
    this.message,
  });

  CourseState copyWith({
    CourseStatus? status,
    Course? course,
    String? query,
    LessonFilter? filter,
    LessonSort? sort,
    Set<String>? favorites,
    String? message,
  }) {
    return CourseState(
      status: status ?? this.status,
      course: course ?? this.course,
      query: query ?? this.query,
      filter: filter ?? this.filter,
      sort: sort ?? this.sort,
      favorites: favorites ?? this.favorites,
      message: message ?? this.message,
    );
  }

  /// Lista afisata: cautare + filtrare + sortare aplicate peste datele din JSON.
  List<Lesson> get visibleLessons {
    final all = course?.lessons ?? const <Lesson>[];
    final q = query.trim().toLowerCase();

    final list = all.where((l) {
      if (q.isNotEmpty && !l.title.toLowerCase().contains(q)) return false;
      return switch (filter) {
        LessonFilter.all => true,
        LessonFilter.unlocked => !l.locked,
        LessonFilter.locked => l.locked,
        LessonFilter.favorites => favorites.contains(l.id),
      };
    }).toList();

    switch (sort) {
      case LessonSort.none:
        break;
      case LessonSort.titleAZ:
        list.sort(
            (a, b) => a.title.toLowerCase().compareTo(b.title.toLowerCase()));
      case LessonSort.shortest:
        list.sort((a, b) => a.durationSeconds.compareTo(b.durationSeconds));
      case LessonSort.longest:
        list.sort((a, b) => b.durationSeconds.compareTo(a.durationSeconds));
    }
    return list;
  }

  /// Starea Empty: datele s-au incarcat, dar nu e nimic de afisat.
  bool get isEmpty => status == CourseStatus.success && visibleLessons.isEmpty;

  @override
  List<Object?> get props =>
      [status, course, query, filter, sort, favorites, message];
}
