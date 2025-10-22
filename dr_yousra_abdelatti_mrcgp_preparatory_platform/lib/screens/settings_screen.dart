// lib/screens/settings_screen.dart
import 'package:flutter/material.dart';
import '../widgets/background_scaffold.dart';
import '../app.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _useDarkMode = false;

  @override
  Widget build(BuildContext context) {
    final platformIsDark = Theme.of(context).brightness == Brightness.dark;

    return BackgroundScaffold(
      appBar: AppBar(
        title: const Text(AppStrings.settings),
        backgroundColor: Colors.transparent,
      ),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(12, kToolbarHeight + 12, 12, 24),
        children: [
          Card(
            child: SwitchListTile.adaptive(
              title: const Text('Preview dark overlay'),
              subtitle: Text(
                'Current theme: ${platformIsDark ? 'Dark' : 'Light'}',
              ),
              value: _useDarkMode,
              onChanged: (v) => setState(() => _useDarkMode = v),
            ),
          ),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                'This toggle is a local preview only. The app follows the system theme. '
                'Dark mode uses a slightly stronger overlay for readability.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
