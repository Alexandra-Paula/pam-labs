import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

import 'data/datasources/feed_remote_data_source.dart';
import 'data/repositories/feed_repository_impl.dart';
import 'domain/usecases/get_course_details.dart';
import 'domain/usecases/get_home_feed.dart';
import 'presentation/cubits/course/course_cubit.dart';
import 'presentation/cubits/home/home_cubit.dart';
import 'presentation/screens/home_screen.dart';

void main() {
  // Dependency injection manual: Data -> Domain -> Presentation
  final dataSource = FeedRemoteDataSourceImpl(http.Client());
  final repository = FeedRepositoryImpl(dataSource);

  runApp(MyApp(
    getHomeFeed: GetHomeFeed(repository),
    getCourseDetails: GetCourseDetails(repository),
  ));
}

class MyApp extends StatelessWidget {
  final GetHomeFeed getHomeFeed;
  final GetCourseDetails getCourseDetails;

  const MyApp({
    super.key,
    required this.getHomeFeed,
    required this.getCourseDetails,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => HomeCubit(getHomeFeed)..load()),
        BlocProvider(create: (_) => CourseCubit(getCourseDetails)..load()),
      ],
      child: MaterialApp(
        title: 'Learning App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(useMaterial3: true, fontFamily: 'Poppins'),
        home: const HomeScreen(),
      ),
    );
  }
}
