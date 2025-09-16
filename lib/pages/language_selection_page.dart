// lib/pages/language_selection_page.dart
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/voice_service.dart';
import '../language_config.dart';

class LanguageSelectionPage extends StatefulWidget {
  final void Function(String) onLanguageSelected;
  const LanguageSelectionPage({Key? key, required this.onLanguageSelected}) : super(key: key);

  @override
  State<LanguageSelectionPage> createState() => _LanguageSelectionPageState();
}

class _LanguageSelectionPageState extends State<LanguageSelectionPage> with SingleTickerProviderStateMixin {
  final List<String> _langs = ['en', 'hi', 'mr'];
  int _highlight = 0;
  Timer? _autoCycle;
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200))
      ..repeat(reverse: true);

    // speak initial prompt
    VoiceService().speak(t(_langs[_highlight], 'select_language'));

    // cycle highlight for attention
    _autoCycle = Timer.periodic(const Duration(seconds: 2), (_) {
      setState(() {
        _highlight = (_highlight + 1) % _langs.length;
      });
      VoiceService().speak(t(_langs[_highlight], 'select_language'));
    });
  }

  @override
  void dispose() {
    _autoCycle?.cancel();
    _pulseController.dispose();
    super.dispose();
  }

  Future<void> _choose(String code) async {
    // save language locally and set TTS
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('lang', code);
    VoiceService().setLanguage(code);
    widget.onLanguageSelected(code);
  }

  Widget _langButton(String code, String label, bool active) {
    return ScaleTransition(
      scale: active ? Tween(begin: 1.0, end: 1.05).animate(CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut)) : const AlwaysStoppedAnimation(1.0),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 18),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: active ? 8 : 2,
          backgroundColor: active ? Colors.white : Colors.white70,
        ),
        onPressed: () => _choose(code),
        child: Text(label, style: TextStyle(fontSize: 16, color: active ? Colors.green.shade900 : Colors.green.shade800, fontWeight: FontWeight.w600)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final curr = _langs[_highlight];
    return Scaffold(
      backgroundColor: Colors.green.shade900,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // logo top center
              Align(
                alignment: Alignment.topCenter,
                child: CircleAvatar(
                  radius: 48,
                  backgroundColor: Colors.white,
                  backgroundImage: const AssetImage('assets/logo.jpg'),
                ),
              ),
              const SizedBox(height: 18),
              Text(t(curr, 'app_name'), style: const TextStyle(fontSize: 28, color: Colors.white, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text(t(curr, 'select_language'), style: const TextStyle(color: Colors.white70)),
              const SizedBox(height: 24),
              Expanded(
                child: Center(
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white24),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(t(curr, 'choose_from_below') ?? '', style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600)),
                        const SizedBox(height: 18),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _langButton('en', 'English', _highlight == 0),
                            _langButton('hi', 'हिन्दी', _highlight == 1),
                            _langButton('mr', 'मराठी', _highlight == 2),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Text(t(curr, 'hint_select_language') ?? '', style: const TextStyle(color: Colors.white70, fontSize: 13)),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text('© ${DateTime.now().year} KrishiMitra', style: const TextStyle(color: Colors.white60, fontSize: 12)),
            ],
          ),
        ),
      ),
    );
  }
}
