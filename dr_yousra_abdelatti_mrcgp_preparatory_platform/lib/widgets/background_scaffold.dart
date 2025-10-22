// lib/widgets/background_scaffold.dart
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// A reusable scaffold that paints the wallpaper once behind the content.
/// Rules enforced:
/// - BoxFit.contain (entire portrait always visible)
/// - Alignment.center
/// - Maintain aspect ratio; never stretched
/// - SafeArea guards top/bottom so no notch/home-indicator clipping
/// - Semi-transparent overlay adapts to theme brightness
class BackgroundScaffold extends StatelessWidget {
  const BackgroundScaffold({
    super.key,
    required this.appBar,
    required this.child,
  });

  final PreferredSizeWidget? appBar;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final overlay = AppTheme.overlayColor(context);

    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBodyBehindAppBar: true,
      appBar: appBar,
      body: Stack(
        children: [
          // Wallpaper layer (never scrolls, never crops)
          Positioned.fill(
            child: FittedBox(
              fit: BoxFit.contain,
              alignment: Alignment.center,
              child: Image.asset(
                'assets/images/wallpaper.png',
                filterQuality: FilterQuality.high,
              ),
            ),
          ),
          // Readability overlay
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(color: overlay),
            ),
          ),
          // Foreground content within safe areas
          Positioned.fill(
            child: SafeArea(
              top: true,
              bottom: true,
              child: child,
            ),
          ),
        ],
      ),
    );
  }
}
