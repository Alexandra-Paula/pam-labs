import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:lab4_clean_architecture/core/error/exceptions.dart';
import 'package:lab4_clean_architecture/core/error/failures.dart';
import 'package:lab4_clean_architecture/data/datasources/feed_remote_data_source.dart';
import 'package:lab4_clean_architecture/data/models/course_model.dart';
import 'package:lab4_clean_architecture/data/models/home_feed_model.dart';
import 'package:lab4_clean_architecture/data/repositories/feed_repository_impl.dart';
import 'package:lab4_clean_architecture/domain/entities/course.dart';
import 'package:lab4_clean_architecture/domain/entities/home_feed.dart';
import 'package:lab4_clean_architecture/domain/repositories/feed_repository.dart';
import 'package:lab4_clean_architecture/domain/usecases/get_home_feed.dart';
import 'package:lab4_clean_architecture/presentation/cubits/home/home_cubit.dart';
import 'package:lab4_clean_architecture/presentation/cubits/home/home_state.dart';


final Map<String, dynamic> homeJson = jsonDecode('''
{
  "header": {"greeting": "Hi, Kristin", "subtitle": "Let us start learning", "avatarUrl": "https://example.com/avatar.jpg"},
  "learnedToday": {"title": "Learned today", "learnedMinutes": 46, "goalMinutes": 60, "progress": 0.7667},
  "myCourses": {"title": "My courses", "actionLabel": "My courses"},
  "learningPrompt": {"title": "What do you want to learn today?", "actionLabel": "Get Started", "imageUrl": "https://example.com/prompt.jpg"},
  "learningPlan": {"title": "Learning Plan", "items": [
    {"id": "packaging-design", "title": "Packaging Design", "completed": 40, "total": 48, "progress": 0.8333, "progressIconUrl": "https://example.com/p1.svg"},
    {"id": "product-design", "title": "Product Design", "completed": 6, "total": 24, "progress": 0.25, "progressIconUrl": "https://example.com/p2.svg"}
  ]},
  "meetup": {"title": "Meetup", "subtitle": "Off-line exchange of learning experience", "imageUrl": "https://example.com/meetup.jpg"}
}
''') as Map<String, dynamic>;

final Map<String, dynamic> courseJson = jsonDecode('''
{
  "course": {
    "id": "react-front-to-back",
    "title": "React Front To back",
    "duration": "6h 30min",
    "lessonCount": 7,
    "rating": 4.9,
    "hero": {"label": "SPOKEN ENGLISH", "imageUrl": "https://example.com/hero.jpg", "videoCount": 75, "classCount": 35},
    "tabs": {"selected": "lessons", "items": [
      {"id": "lessons", "label": "Lessons"},
      {"id": "description", "label": "Description"}
    ]},
    "lessons": [
      {"id": "lesson-1", "title": "Introduction to React", "duration": "04:28", "durationSeconds": 268, "completed": false, "locked": false, "playIconUrl": "https://example.com/play.svg"},
      {"id": "lesson-4", "title": "Build React", "duration": "26:18", "durationSeconds": 1578, "completed": false, "locked": true, "playIconUrl": "https://example.com/play-locked.svg"}
    ],
    "description": {"text": ""}
  },
  "actions": {
    "price": {"label": "Free"},
    "enroll": {"label": "Enroll Now", "enabled": true}
  }
}
''') as Map<String, dynamic>;

// ---------- Fake-uri (inlocuiesc stratul de sub teste) ----------

class FakeFeedRepository implements FeedRepository {
  FakeFeedRepository({this.homeError});

  final Object? homeError;

  @override
  Future<HomeFeed> getHomeFeed() async {
    if (homeError != null) throw homeError!;
    return HomeFeedModel.fromJson(homeJson);
  }

  @override
  Future<Course> getCourseDetails() async => CourseModel.fromJson(courseJson);
}

class ThrowingDataSource implements FeedRemoteDataSource {
  ThrowingDataSource(this.error);

  final Exception error;

  @override
  Future<HomeFeedModel> getHomeFeed() async => throw error;

  @override
  Future<CourseModel> getCourseDetails() async => throw error;
}

FeedRemoteDataSourceImpl dataSourceReturning(int status, String body) {
  return FeedRemoteDataSourceImpl(
    MockClient((_) async => http.Response(body, status)),
  );
}

void main() {
  group('Data: JSON deserialization', () {
    test('HomeFeedModel reads text, numbers and image URLs', () {
      final feed = HomeFeedModel.fromJson(homeJson);

      expect(feed.greeting, 'Hi, Kristin');
      expect(feed.learnedMinutes, 46);
      expect(feed.avatarUrl, 'https://example.com/avatar.jpg');
      expect(feed.planItems, hasLength(2));
      expect(feed.planItems.first.iconUrl, 'https://example.com/p1.svg');
      expect(feed.meetupImageUrl, 'https://example.com/meetup.jpg');
    });

    test('CourseModel reads hero, tabs and lessons', () {
      final course = CourseModel.fromJson(courseJson);

      expect(course.title, 'React Front To back');
      expect(course.rating, 4.9);
      expect(course.heroLabel, 'SPOKEN ENGLISH');
      expect(course.tabs.map((t) => t.id), ['lessons', 'description']);
      expect(course.description, isEmpty);
      expect(course.lessons, hasLength(2));
      expect(course.lessons.last.locked, isTrue);
      expect(course.lessons.first.playIconUrl, 'https://example.com/play.svg');
    });

    test('serialization round trip keeps the lesson data', () {
      final json = CourseModel.fromJson(courseJson).toJson();
      expect((json['lessons'] as List), hasLength(2));
      expect(json['heroImageUrl'], 'https://example.com/hero.jpg');
    });
  });

  group('Data: FeedRemoteDataSourceImpl', () {
    test('returns a model on HTTP 200', () async {
      final ds = dataSourceReturning(200, jsonEncode(homeJson));
      final feed = await ds.getHomeFeed();
      expect(feed.greeting, 'Hi, Kristin');
    });

    test('throws ServerException on HTTP 500', () async {
      final ds = dataSourceReturning(500, '');
      await expectLater(ds.getHomeFeed(), throwsA(isA<ServerException>()));
    });

    test('throws ParsingException on invalid JSON', () async {
      final ds = dataSourceReturning(200, 'not json');
      await expectLater(ds.getHomeFeed(), throwsA(isA<ParsingException>()));
    });

    test('throws ParsingException when a field is missing', () async {
      final ds = dataSourceReturning(200, '{"header": {}}');
      await expectLater(ds.getHomeFeed(), throwsA(isA<ParsingException>()));
    });

    test('throws NetworkException when the connection fails', () async {
      final ds = FeedRemoteDataSourceImpl(
        MockClient((_) async => throw http.ClientException('offline')),
      );
      await expectLater(ds.getHomeFeed(), throwsA(isA<NetworkException>()));
    });
  });

  group('Data: FeedRepositoryImpl maps exceptions to failures', () {
    test('NetworkException -> NetworkFailure', () async {
      final repo =
      FeedRepositoryImpl(ThrowingDataSource(const NetworkException()));
      await expectLater(repo.getHomeFeed(), throwsA(isA<NetworkFailure>()));
    });

    test('RequestTimeoutException -> TimeoutFailure', () async {
      final repo = FeedRepositoryImpl(
          ThrowingDataSource(const RequestTimeoutException()));
      await expectLater(repo.getHomeFeed(), throwsA(isA<TimeoutFailure>()));
    });

    test('ServerException -> ServerFailure with the status code', () async {
      final repo =
      FeedRepositoryImpl(ThrowingDataSource(const ServerException(503)));
      await expectLater(
        repo.getHomeFeed(),
        throwsA(isA<ServerFailure>().having((f) => f.statusCode, 'code', 503)),
      );
    });
  });

  group('Domain: GetHomeFeed use case', () {
    test('returns what the repository provides', () async {
      final useCase = GetHomeFeed(FakeFeedRepository());
      final feed = await useCase();
      expect(feed.planTitle, 'Learning Plan');
    });
  });

  group('Presentation: HomeCubit', () {
    test('ends in success with data', () async {
      final cubit = HomeCubit(GetHomeFeed(FakeFeedRepository()));
      addTearDown(cubit.close);

      await cubit.load();

      expect(cubit.state.status, HomeStatus.success);
      expect(cubit.state.data?.greeting, 'Hi, Kristin');
    });

    test('ends in error with the failure message', () async {
      final cubit = HomeCubit(
        GetHomeFeed(FakeFeedRepository(homeError: const NetworkFailure())),
      );
      addTearDown(cubit.close);

      await cubit.load();

      expect(cubit.state.status, HomeStatus.error);
      expect(cubit.state.message, const NetworkFailure().message);
    });
  });
}