import 'package:flutter/material.dart';
import 'package:photos_videos_app/Images.dart';
import 'package:photos_videos_app/VideoScreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: Scaffold(
          //bottomNavigationBar: BottomNavigationBar(items: items) ,
          body: ImagesScreen(),
        ));
  }
}
