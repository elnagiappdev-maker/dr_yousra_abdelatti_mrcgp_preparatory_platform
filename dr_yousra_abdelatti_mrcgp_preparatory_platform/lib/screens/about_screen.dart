// lib/screens/about_screen.dart
import 'package:flutter/material.dart';
import '../widgets/background_scaffold.dart';
import '../app.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BackgroundScaffold(
      appBar: AppBar(
        title: const Text(AppStrings.about),
        backgroundColor: Colors.transparent,
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(12, kToolbarHeight + 12, 12, 24),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: DefaultTextStyle(
              style: Theme.of(context).textTheme.bodyMedium!,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'About This App',
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'A polished, minimal multi-screen Flutter app demonstrating a reusable wallpaper background '
                    'that stays fully visible (full head and lab-coat pocket text) across devices and orientations.',
                  ),
                  SizedBox(height: 8),
                  Text(
                    'All screens share the same BackgroundScaffold to ensure consistent behavior and performance.',
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
