// lib/pages/farmer_dashboard.dart
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'language_selection_page.dart';
import '../language_config.dart';
import '../services/voice_service.dart';

class FarmerDashboard extends StatelessWidget {
  final String langCode;
  const FarmerDashboard({Key? key, required this.langCode}) : super(key: key);

  Future<void> _logout(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('uid');
    await prefs.remove('role');
    await FirebaseAuth.instance.signOut();
    // set voice to default 'en'
    VoiceService().setLanguage('en');
    Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => LanguageSelectionPage(onLanguageSelected: (_) {})), (r) => false);
  }

  @override
  Widget build(BuildContext context) {
    final text = (String key) => t(langCode, key) ?? key;
    return Scaffold(
      appBar: AppBar(title: Text(text('farmer_dashboard'))),
      body: Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text(text('welcome_farmer')!, style: const TextStyle(fontSize: 20)),
          const SizedBox(height: 12),
          ElevatedButton(onPressed: () => _logout(context), child: Text(text('logout')!)),
        ]),
      ),
    );
  }
}
