import 'package:flutter/material.dart';
import 'package:news_app/feature/home/data/api/api_app.dart';
import 'package:news_app/feature/home/data/presentation/screens/home_screen.dart';

void main() {
  ApiApp.getArticle();
  runApp(NewsApp());
}

class NewsApp extends StatelessWidget {
  const NewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: HomeScreen.routeName,
      routes: {HomeScreen.routeName: (context) => HomeScreen()},
     
    );
  }
}
