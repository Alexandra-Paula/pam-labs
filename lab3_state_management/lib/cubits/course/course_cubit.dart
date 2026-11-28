import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repositories/course_repository.dart';
import 'course_state.dart';

class CourseCubit extends Cubit<CourseState> {
  final CourseRepository _repository;
  Timer? _debounce;

  CourseCubit(this._repository) : super(const CourseState());

  Future<void> load() async {
    emit(state.copyWith(status: CourseStatus.loading));
    try {
      final course = await _repository.fetchCourse();
      emit(state.copyWith(status: CourseStatus.success, course: course));
    } catch (_) {
      emit(state.copyWith(
        status: CourseStatus.error,
        message: 'We could not load the course. Please try again.',
      ));
    }
  }

  /// Debounce 300 ms: nu refiltram la fiecare litera tastata.
  void search(String query) {
    _debounce?.cancel();
    _debounce = Timer(
      const Duration(milliseconds: 300),
      () => emit(state.copyWith(query: query)),
    );
  }

  void setFilter(LessonFilter filter) => emit(state.copyWith(filter: filter));

  void setSort(LessonSort sort) => emit(state.copyWith(sort: sort));

  void toggleFavorite(String lessonId) {
    final favs = Set<String>.from(state.favorites);
    if (!favs.remove(lessonId)) favs.add(lessonId);
    emit(state.copyWith(favorites: favs));
  }

  @override
  Future<void> close() {
    _debounce?.cancel();
    return super.close();
  }
}
