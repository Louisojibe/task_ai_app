import 'package:flutter/material.dart';

import '../constrants/colors.dart';
import '../constrants/sizes.dart';

class EmptyStateWidget extends StatelessWidget {
  final IconData icon;
  final String message;

  const EmptyStateWidget({
    super.key,
    required this.icon,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 80, color: kColorTextSecondary.withOpacity(0.5)),
          const SizedBox(height: kSpacingM),
          Text(
            message,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(color: kColorTextSecondary),
          ),
        ],
      ),
    );
  }
}