// lib/screens/home_screen.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../widgets/background_scaffold.dart';
import '../app.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BackgroundScaffold(
      appBar: AppBar(
        title: const Text(AppStrings.home),
        backgroundColor: Colors.transparent,
      ),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(12, kToolbarHeight + 12, 12, 24),
        children: [
          const _HeroCard(),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Navigation',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      ElevatedButton.icon(
                        onPressed: () => context.goNamed('details'),
                        icon: const Icon(Icons.info_outline),
                        label: const Text(AppStrings.details),
                      ),
                      ElevatedButton.icon(
                        onPressed: () => context.goNamed('settings'),
                        icon: const Icon(Icons.settings_outlined),
                        label: const Text(AppStrings.settings),
                      ),
                      ElevatedButton.icon(
                        onPressed: () => context.goNamed('about'),
                        icon: const Icon(Icons.help_outline),
                        label: const Text(AppStrings.about),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                'Tip: The wallpaper is rendered with BoxFit.contain and SafeArea on all screens. '
                'Resize the window or rotate your device—the full head and pocket name remain visible.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Welcome to ${AppStrings.appTitle}',
                style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            const Text(
              'This minimal multi-screen app demonstrates a single reusable background '
              'that keeps the portrait fully visible across devices.',
            ),
          ],
        ),
      ),
    );
  }
}
