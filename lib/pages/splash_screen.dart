// lib/pages/splash_screen.dart
import 'dart:async';
import 'package:flutter/material.dart';
import '../language_config.dart';

class SplashScreen extends StatefulWidget {
  final Future<void> Function(BuildContext) onFinish;
  const SplashScreen({Key? key, required this.onFinish}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  int _step = 0;
  Timer? _ticker;
  final int _toggleMs = 800;
  final int _totalMs = 2000;

  @override
  void initState() {
    super.initState();

    // cycle the display text between English and Hindi every 800ms for ~2s
    int elapsed = 0;
    _ticker = Timer.periodic(Duration(milliseconds: _toggleMs), (t) {
      elapsed += _toggleMs;
      setState(() {
        _step = (_step + 1) % 2; // 0 -> english, 1 -> hindi
      });
      if (elapsed >= _totalMs) {
        _ticker?.cancel();
        // ensure a small delay to show final state then call onFinish
        Future.delayed(const Duration(milliseconds: 150), () {
          widget.onFinish(context);
        });
      }
    });
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // _step 0 => English, 1 => Hindi
    final text = _step == 0 ? 'KrishiMitra' : 'कृषि मित्र';
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // background image (ensure asset exists)
          Image.asset(
            'assets/farmer_bg.jpg',
            fit: BoxFit.cover,
          ),
          Container(
            color: Colors.black.withOpacity(0.25),
          ),
          SafeArea(
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // circular logo above text
                  CircleAvatar(
                    radius: 64,
                    backgroundColor: Colors.white,
                    backgroundImage: const AssetImage('assets/logo.jpg'),
                  ),
                  const SizedBox(height: 20),
                  // animated/fading text
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    transitionBuilder: (child, anim) => FadeTransition(opacity: anim, child: child),
                    child: Text(
                      text,
                      key: ValueKey(text),
                      style: const TextStyle(
                        fontSize: 36,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        shadows: [
                          Shadow(blurRadius: 8, color: Colors.black45, offset: Offset(0, 2))
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    t('en', 'app_tagline') ?? '',
                    style: const TextStyle(color: Colors.white70),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
