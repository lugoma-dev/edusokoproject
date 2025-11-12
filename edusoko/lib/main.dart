import 'package:edusoko/routes.dart';
import 'package:flutter/material.dart';

// import 'routes.dart';

void main() {
  runApp(const EduSokoApp());
}

class EduSokoApp extends StatelessWidget {
  const EduSokoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'EduSoko',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      onGenerateRoute: RouteGenerator.generateRoute,
      initialRoute: '/splash',
    );
  }
}
