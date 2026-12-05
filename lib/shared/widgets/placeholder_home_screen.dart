import 'package:flutter/material.dart';

import '../../core/config/app_config.dart';
import '../../core/constants/app_strings.dart';

/// Temporary landing screen for Phase 0.
///
/// Replaced by the real catalogue-driven dashboard in a later phase
/// (feature/catalog-browser-ui). This exists only to prove the app
/// shell — theme, router, mock-mode config — is wired up correctly.
class PlaceholderHomeScreen extends StatelessWidget {
  const PlaceholderHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.appName)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.school_outlined, size: 64),
              const SizedBox(height: 16),
              Text(
                'Phase 0 project setup complete.',
                style: Theme.of(context).textTheme.titleLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Mock mode: ${AppConfig.useMockData}',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 24),
              Text(
                AppStrings.complianceNotice,
                style: Theme.of(context).textTheme.bodySmall,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
