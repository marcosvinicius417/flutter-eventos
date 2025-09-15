import 'package:flutter/material.dart';

class AppIconWidget extends StatelessWidget {
  final IconData icon;
  final Color? color;
  final double size;

  const AppIconWidget(this.icon, {this.color, this.size = 18.0, super.key});

  @override
  Widget build(BuildContext context) {
    return Icon(icon, color: color, size: size);
  }
}
