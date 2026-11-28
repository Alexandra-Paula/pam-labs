import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/error/failures.dart';
import '../../../domain/usecases/get_course_details.dart';
import 'course_state.dart';

class CourseCubit extends Cubit<CourseState> {
  final GetCourseDetails _getCourseDetails;
  Timer? _debounce;

  CourseCubit(this._getCourseDetails) : super(const CourseState());

  Future<void> load() async {
    emit(state.copyWith(status: CourseStatus.loading));
    try {
      final course = await _getCourseDetails();
      emit(state.copyWith(status: CourseStatus.success, course: course));
    } on Failure catch (f) {
      emit(state.copyWith(status: CourseStatus.error, message: f.message));
    } catch (_) {
      emit(state.copyWith(
        status: CourseStatus.error,
        message: 'Something unexpected happened. Please try again.',
      ));
    }
  }

  void selectTab(String id) => emit(state.copyWith(selectedTabId: id));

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