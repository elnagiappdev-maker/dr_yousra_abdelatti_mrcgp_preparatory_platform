// lib/main.dart
// Entry point: boots the app. We warm the image cache right after first frame
// inside MyApp (see app.dart) to avoid any visible pop/flicker when the
// BackgroundScaffold first paints.

import 'package:flutter/material.dart';
import 'app.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

/*
README / MANUAL CHECKLIST (Acceptance)
--------------------------------------
[ ] App builds: flutter pub get && flutter run
[ ] Wallpaper fully visible (full head + "Dr. Yousra Abdelatti" pocket name) on all screens and orientations
[ ] No cropping on iPhone notch/Dynamic Island and Android cutouts (SafeArea top/bottom enabled)
[ ] Hot reload works; no exceptions in debug console
[ ] Dark mode readable (overlay adapts to brightness)

Swap the image:
1) Replace assets/images/wallpaper.png with your provided photo.
2) Run: flutter pub get
3) Rebuild: flutter run

This project uses:
- One reusable BackgroundScaffold that paints the wallpaper once with BoxFit.contain and Alignment.center.
- SafeArea prevents clipping by device cutouts.
- Overlay adapts to theme brightness for readability.
- go_router for consistent Navigator 2.0 routing.
*/
