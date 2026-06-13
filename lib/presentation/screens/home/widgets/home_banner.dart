import 'package:flutter/material.dart';
import 'package:uz_travel_app/core/theme/app_theme.dart';
import 'package:uz_travel_app/core/l10n/app_localizations.dart';

class HomeBanner extends StatelessWidget {
  const HomeBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      height: 160,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primary, AppColors.primaryLight],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('🌍', style: TextStyle(fontSize: 32)),
            const SizedBox(height: 8),
            Text(
              "O'zbekiston",
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                color: Colors.white, fontWeight: FontWeight.w800,
              ),
            ),
            Text(
              l10n.tapToExplore,
              style: const TextStyle(color: Colors.white70, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}
