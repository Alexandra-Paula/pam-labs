import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/error/failures.dart';
import '../../../domain/usecases/get_home_feed.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final GetHomeFeed _getHomeFeed;

  HomeCubit(this._getHomeFeed) : super(const HomeState());

  Future<void> load() async {
    emit(const HomeState(status: HomeStatus.loading));
    try {
      final data = await _getHomeFeed();
      emit(HomeState(status: HomeStatus.success, data: data));
    } on Failure catch (f) {
      emit(HomeState(status: HomeStatus.error, message: f.message));
    } catch (_) {
      emit(const HomeState(
        status: HomeStatus.error,
        message: 'Something unexpected happened. Please try again.',
      ));
    }
  }

  Future<String?> refresh() async {
    try {
      final data = await _getHomeFeed();
      emit(HomeState(status: HomeStatus.success, data: data));
      return null;
    } on Failure catch (f) {
      return f.message;
    } catch (_) {
      return 'Something unexpected happened. Please try again.';
    }
  }
}