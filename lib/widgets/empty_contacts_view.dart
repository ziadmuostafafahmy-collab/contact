import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../core/app_assets.dart';

class EmptyContactsView extends StatelessWidget {
  const EmptyContactsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Lottie.asset(AppAssets.emptyAnimation, width: 220),
        const SizedBox(height: 16),
        Text(
          'There is No Contacts Added Here',
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ],
    );
  }
}