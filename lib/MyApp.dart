import 'package:flutter/material.dart';
import 'package:flutter_personenverwaltung/pages/StartPage.dart';



class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
     home: StartPage(),
    );
  }
}