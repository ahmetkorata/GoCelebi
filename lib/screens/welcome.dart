import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  static final Color primary = const Color(0xFF13A4EC);
  static final Color bgLight = const Color(0xFFF6F7F8);
  static final Color bgDark = const Color(0xFF101C22);
  static final Color primaryTrack = primary.withAlpha((0.20 * 255).round());

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final titleColor = isDark ? Colors.white : const Color(0xFF1F2937); // gray-800
    final subtitleColor = isDark ? const Color(0xFFD1D5DB) : const Color(0xFF4B5563); // gray-300 / gray-600

    return Scaffold(
      backgroundColor: isDark ? bgDark : bgLight,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // SVG substitute: a clean Material icon in primary color
                      Icon(Icons.public, size: 96, color: primary),
                      const SizedBox(height: 16),
                      Text(
                        'GoCelebi',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 32, // ~text-4xl
                          fontWeight: FontWeight.bold,
                          color: titleColor,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Connecting travelers with local experts.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 18, // ~text-lg
                          color: subtitleColor,
                        ),
                      ),
                      const SizedBox(height: 48), // mt-12
                      const _PulseProgressBar(),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Text(
                'Powered by GoCelebi',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  color: isDark ? const Color(0xFF9CA3AF) : const Color(0xFF6B7280), // gray-400/500
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PulseProgressBar extends StatefulWidget {
  const _PulseProgressBar();

  @override
  State<_PulseProgressBar> createState() => _PulseProgressBarState();
}

class _PulseProgressBarState extends State<_PulseProgressBar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 2))
          ..repeat(reverse: true);
    _opacity = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Color track = SplashScreen.primaryTrack; // bg-primary/20
    final Color bar = SplashScreen.primary;

    return LayoutBuilder(
      builder: (context, constraints) {
        final double width = constraints.maxWidth;
        final double filled = width * 0.45; // ~45%

        return Container(
          width: double.infinity,
          constraints: const BoxConstraints(maxWidth: 320), // ~max-w-xs
          child: ClipRRect(
            borderRadius: BorderRadius.circular(9999),
            child: Container(
              height: 10, // ~h-2.5
              color: track,
              alignment: Alignment.centerLeft,
              child: FadeTransition(
                opacity: _opacity,
                child: Container(
                  width: filled,
                  height: 10,
                  color: bar,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
