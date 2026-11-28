import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repositories/course_repository.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final CourseRepository _repository;

  HomeCubit(this._repository) : super(const HomeState());

  Future<void> load() async {
    emit(const HomeState(status: HomeStatus.loading));
    try {
      final data = await _repository.fetchHome();
      emit(HomeState(status: HomeStatus.success, data: data));
    } catch (_) {
      emit(const HomeState(
        status: HomeStatus.error,
        message: 'We could not load your data. Please try again.',
      ));
    }
  }
}
