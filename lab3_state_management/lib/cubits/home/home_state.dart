import 'package:equatable/equatable.dart';

import '../../data/models/home_data.dart';

enum HomeStatus { loading, success, error }

class HomeState extends Equatable {
  final HomeStatus status;
  final HomeData? data;
  final String? message;

  const HomeState({
    this.status = HomeStatus.loading,
    this.data,
    this.message,
  });

  @override
  List<Object?> get props => [status, data, message];
}
