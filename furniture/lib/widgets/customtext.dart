import 'package:flutter/material.dart';

class Customtext extends StatelessWidget {
  final String text;
  final Color color;
  final double fontsize;
  const Customtext({
    super.key,
    required this.text,
    required this.color,
    required this.fontsize,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: fontsize,
        color: color,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
