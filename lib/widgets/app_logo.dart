import 'package:flutter/material.dart';
import '../core/app_assets.dart';

class AppLogo extends StatelessWidget {
  final double height;

  const AppLogo({super.key, this.height = 40});

  @override
  Widget build(BuildContext context) {
    return Image.asset(AppAssets.logo, height: height);
  }
}