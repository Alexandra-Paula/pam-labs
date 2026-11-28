# Lab 4 - ce se copiaza si ce se modifica

1. Proiect nou lab4 (copie a lab3, dupa `flutter clean`). In `lib/` creeaza folderul `presentation/`
   si muta in el: `screens/`, `widgets/`, `theme/` (din lab3).
2. Sterge din lab4: `lib/cubits/`, `lib/data/` (vechi), `assets/data/lab_v4.json` si linia din pubspec.
3. Copiaza din arhiva peste `lib/`: `core/`, `domain/`, `data/`, `presentation/cubits/` si `main.dart`.
4. Schimba aceste importuri (3 fisiere):
   - presentation/screens/course_overview_screen.dart:
       '../data/models/course.dart'  ->  '../../domain/entities/course.dart'
   - presentation/widgets/learning_plan_section.dart:
       '../data/models/home_data.dart'  ->  '../../domain/entities/home_feed.dart'
   - presentation/widgets/lesson_tile.dart:
       '../data/models/lesson.dart'  ->  '../../domain/entities/lesson.dart'
   (si '../screens/...', '../cubits/...', '../theme/...' raman valide.)
5. pubspec.yaml: `flutter pub add http`
6. android/app/src/main/AndroidManifest.xml: in <manifest>, inainte de <application>:
       <uses-permission android:name="android.permission.INTERNET"/>
7. flutter pub get && flutter run
