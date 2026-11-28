import '../entities/home_feed.dart';
import '../repositories/feed_repository.dart';

class GetHomeFeed {
  final FeedRepository _repository;
  const GetHomeFeed(this._repository);

  Future<HomeFeed> call() => _repository.getHomeFeed();
}
