// lib/screens/details_screen.dart
import 'package:flutter/material.dart';
import '../widgets/background_scaffold.dart';
import '../app.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BackgroundScaffold(
      appBar: AppBar(
        title: const Text(AppStrings.details),
        backgroundColor: Colors.transparent,
      ),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(12, kToolbarHeight + 12, 12, 24),
        children: const [
          _InfoCard(
            title: 'Background Rendering',
            body:
                'The wallpaper uses FittedBox + BoxFit.contain + Alignment.center. '
                'It never stretches or crops. Foreground content scrolls independently.',
          ),
          _InfoCard(
            title: 'Safe Areas',
            body:
                'Content is wrapped in SafeArea(top: true, bottom: true) to avoid '
                'clipping by notches, status bars, and home indicators.',
          ),
          _InfoCard(
            title: 'Overlay',
            body:
                'A subtle theme-aware overlay keeps text readable while preserving the portrait.',
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            Text(body),
          ],
        ),
      ),
    );
  }
}
