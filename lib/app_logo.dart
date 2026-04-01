import 'package:flutter/material.dart';

class AppLogo extends StatelessWidget {
  final double size;

  AppLogo({this.size = 100.0});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: [Colors.purple, Colors.blue],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Center(
        child: Icon(
          Icons.trending_up,
          color: Colors.white,
          size: size * 0.6,
        ),
      ),
    );
  }
}