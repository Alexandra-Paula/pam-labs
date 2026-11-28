import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'cubits/course/course_cubit.dart';
import 'cubits/home/home_cubit.dart';
import 'data/repositories/course_repository.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (_) => const CourseRepository(),
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (c) => HomeCubit(c.read<CourseRepository>())..load(),
          ),
          BlocProvider(
            create: (c) => CourseCubit(c.read<CourseRepository>())..load(),
          ),
        ],
        child: MaterialApp(
          title: 'Learning App',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(useMaterial3: true, fontFamily: 'Poppins'),
          home: const HomeScreen(),
        ),
      ),
    );
  }
}
