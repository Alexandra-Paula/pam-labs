import '../entities/course.dart';
import '../entities/home_feed.dart';

abstract class FeedRepository {
  Future<HomeFeed> getHomeFeed();
  Future<Course> getCourseDetails();
}
