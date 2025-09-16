// lib/pages/role_selection_page.dart
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'auth_landing.dart';
import '../language_config.dart';
import '../services/voice_service.dart';

class RoleSelectionPage extends StatelessWidget {
  final String langCode;
  const RoleSelectionPage({Key? key, required this.langCode}) : super(key: key);

  Future<void> _selectRole(BuildContext ctx, String role) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('role', role);
    // speak role chosen
    VoiceService().speak(t(langCode, role == 'farmer' ? 'farmer' : 'consumer'));
    Navigator.pushReplacement(ctx, MaterialPageRoute(builder: (_) => AuthLandingPage(langCode: langCode, role: role)));
  }

  @override
  Widget build(BuildContext context) {
    final tText = (String key) => t(langCode, key);
    return Scaffold(
      appBar: AppBar(title: Text(tText('select_role'))),
      body: Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 12),
            CircleAvatar(radius: 48, backgroundColor: Colors.brown[50], backgroundImage: const AssetImage('assets/images/logo.png')),
            const SizedBox(height: 16),
            Text(tText('who_are_you'), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                GestureDetector(
                  onTap: () => _selectRole(context, 'farmer'),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(color: Colors.brown[200], borderRadius: BorderRadius.circular(12)),
                        child: const Icon(Icons.agriculture, size: 36),
                      ),
                      const SizedBox(height: 8),
                      Text(tText('farmer'))
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () => _selectRole(context, 'consumer'),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(color: Colors.orange[200], borderRadius: BorderRadius.circular(12)),
                        child: const Icon(Icons.shopping_cart, size: 36),
                      ),
                      const SizedBox(height: 8),
                      Text(tText('consumer'))
                    ],
                  ),
                ),
              ],
            ),
            const Spacer(),
            Text(tText('need_help') ?? '', style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
