import '../../core/error/exceptions.dart';
import '../../core/error/failures.dart';
import '../../domain/entities/course.dart';
import '../../domain/entities/home_feed.dart';
import '../../domain/repositories/feed_repository.dart';
import '../datasources/feed_remote_data_source.dart';

class FeedRepositoryImpl implements FeedRepository {
  final FeedRemoteDataSource _remote;

  FeedRepositoryImpl(this._remote);

  @override
  Future<HomeFeed> getHomeFeed() => _guard(_remote.getHomeFeed);

  @override
  Future<Course> getCourseDetails() => _guard(_remote.getCourseDetails);

  Future<T> _guard<T>(Future<T> Function() call) async {
    try {
      return await call();
    } on NetworkException {
      throw const NetworkFailure();
    } on RequestTimeoutException {
      throw const TimeoutFailure();
    } on ServerException catch (e) {
      throw ServerFailure(e.statusCode);
    } on ParsingException {
      throw const ParsingFailure();
    }
  }
}
