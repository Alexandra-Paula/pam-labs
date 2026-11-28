import '../entities/course.dart';
import '../repositories/feed_repository.dart';

class GetCourseDetails {
  final FeedRepository _repository;
  const GetCourseDetails(this._repository);

  Future<Course> call() => _repository.getCourseDetails();
}
