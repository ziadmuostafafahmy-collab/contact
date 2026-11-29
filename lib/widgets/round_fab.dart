import 'package:flutter/material.dart';

class RoundFab extends StatelessWidget {
  final IconData icon;
  final Color backgroundColor;
  final Color iconColor;
  final VoidCallback onPressed;

  const RoundFab({
    super.key,
    required this.icon,
    required this.backgroundColor,
    required this.iconColor,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      heroTag: null,
      onPressed: onPressed,
      backgroundColor: backgroundColor,
      foregroundColor: iconColor,
      elevation: 0,
      shape:  CircleBorder(),
      child: Icon(icon),
    );
  }
}