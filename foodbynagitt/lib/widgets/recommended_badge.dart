import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class RecommendedBadge extends StatelessWidget {
  const RecommendedBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppTheme.purpleDark,
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Text(
        'Rekomendasi',
        style: TextStyle(color: Colors.white, fontSize: 12),
      ),
    );
  }
}
