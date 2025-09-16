// lib/pages/auth_landing.dart
import 'package:flutter/material.dart';
import 'login_page.dart';
import 'registration_page.dart';
import '../language_config.dart';

class AuthLandingPage extends StatelessWidget {
  final String langCode;
  final String role;
  const AuthLandingPage({Key? key, required this.langCode, required this.role}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final tText = (String key) => t(langCode, key);
    return Scaffold(
      appBar: AppBar(title: Text(tText('auth_landing_title'))),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),
            CircleAvatar(radius: 48, backgroundImage: const AssetImage('assets/images/logo.png')),
            const SizedBox(height: 18),
            Text(tText('welcome_to')! + ' ${tText('app_name')}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(tText('choose_auth') ?? '', style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              icon: const Icon(Icons.person_add),
              label: Text(tText('register')),
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => RegistrationPage(langCode: langCode, role: role)));
              },
              style: ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(48)),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              icon: const Icon(Icons.login),
              label: Text(tText('login')),
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => LoginPage(langCode: langCode, role: role)));
              },
              style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(48)),
            ),
            const SizedBox(height: 20),
            const Spacer(),
            Text(tText('auth_hint') ?? '', style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
