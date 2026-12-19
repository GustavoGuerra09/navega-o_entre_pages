import 'package:flutter/material.dart';
import 'package:navegacao_entre_pages/one_page.dart';
import 'package:navegacao_entre_pages/two_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Colors.green,
      ),
      initialRoute: '/',
      routes: {
        '/': (_) =>const OnePage(),
        '/twoPage':(_) => const TwoPage(),
      }
    );
  }
}
