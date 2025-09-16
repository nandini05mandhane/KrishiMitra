// lib/pages/registration_page.dart
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'farmer_dashboard.dart';
import 'consumer_dashboard.dart';
import '../language_config.dart';

class RegistrationPage extends StatefulWidget {
  final String langCode;
  final String role;
  const RegistrationPage({Key? key, required this.langCode, required this.role}) : super(key: key);

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _otpCtrl = TextEditingController();
  bool _codeSent = false;
  bool _loading = false;
  String? _verificationId;

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _fs = FirebaseFirestore.instance;

  Future<void> _sendOtp() async {
    final phone = _phoneCtrl.text.trim();
    if (phone.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t(widget.langCode, 'phone_required')!)));
      return;
    }
    setState(() => _loading = true);

    await _auth.verifyPhoneNumber(
      phoneNumber: phone.startsWith('+') ? phone : '+91$phone',
      verificationCompleted: (cred) async {
        // automatic on some devices
        await _auth.signInWithCredential(cred);
      },
      verificationFailed: (e) {
        setState(() => _loading = false);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${t(widget.langCode, 'verification_failed')}: ${e.message}'))); // localized prefix
      },
      codeSent: (verId, token) {
        setState(() {
          _verificationId = verId;
          _codeSent = true;
          _loading = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t(widget.langCode, 'otp_sent')!)));
      },
      codeAutoRetrievalTimeout: (verId) {
        _verificationId = verId;
      },
      timeout: const Duration(seconds: 60),
    );
  }

  Future<void> _submitRegistration() async {
    final name = _nameCtrl.text.trim();
    final phone = _phoneCtrl.text.trim();
    final otp = _otpCtrl.text.trim();
    if (name.isEmpty || phone.isEmpty || otp.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t(widget.langCode, 'all_fields_required')!)));
      return;
    }
    setState(() => _loading = true);
    try {
      final cred = PhoneAuthProvider.credential(verificationId: _verificationId!, smsCode: otp);
      final result = await _auth.signInWithCredential(cred);
      final uid = result.user!.uid;
      final doc = _fs.collection('users').doc(uid);
      await doc.set({
        'name': name,
        'phone': phone.startsWith('+') ? phone : '+91$phone',
        'role': widget.role,
        'lang': widget.langCode,
        'createdAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('uid', uid);
      await prefs.setString('lang', widget.langCode);
      await prefs.setString('role', widget.role);

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => widget.role == 'farmer' ? FarmerDashboard(langCode: widget.langCode) : ConsumerDashboard(langCode: widget.langCode)),
        (route) => false,
      );
    } catch (e) {
      setState(() => _loading = false);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${t(widget.langCode, 'registration_failed')}: $e')));
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _otpCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final text = (String key) => t(widget.langCode, key) ?? key;
    return Scaffold(
      appBar: AppBar(title: Text(text('register'))),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(children: [
          TextField(controller: _nameCtrl, decoration: InputDecoration(labelText: text('enter_name'))),
          TextField(controller: _phoneCtrl, decoration: InputDecoration(labelText: text('phone_number')), keyboardType: TextInputType.phone),
          const SizedBox(height: 12),
          if (!_codeSent) ElevatedButton(onPressed: _loading ? null : _sendOtp, child: Text(text('send_otp'))),
          if (_codeSent) ...[
            TextField(controller: _otpCtrl, decoration: InputDecoration(labelText: text('enter_otp'))),
            const SizedBox(height: 12),
            ElevatedButton(onPressed: _loading ? null : _submitRegistration, child: Text(text('submit'))),
          ],
          if (_loading) const Padding(padding: EdgeInsets.all(8), child: CircularProgressIndicator())
        ]),
      ),
    );
  }
}
