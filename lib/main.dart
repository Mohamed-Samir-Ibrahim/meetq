import 'package:flutter/material.dart';
import 'package:meetq/responsive/mobile_screen.dart';
import 'package:meetq/responsive/responsive.dart';
import 'package:meetq/responsive/web_screen.dart';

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
      title: 'MeetQ',
      home: Responsive(myWebScreen: WebScreen(), myMobileScreen: MobileScreen()),
    );
  }
}