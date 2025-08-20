import 'package:flutter/material.dart';

class Responsive extends StatefulWidget {
  const Responsive({
    super.key,
    required this.myWebScreen,
    required this.myMobileScreen,
  });
  final myWebScreen;
  final myMobileScreen;

  @override
  State<Responsive> createState() => _ResponsiveState();
}

class _ResponsiveState extends State<Responsive> {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth > 600) {
          return widget.myWebScreen;
        } else {
          return widget.myMobileScreen;
        }
      },
    );
  }
}
