import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'sign_in_screen.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final emailController = TextEditingController();

  bool _isValidEmail(String email) {
    return RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$').hasMatch(email);
  }

  Future<void> sendReset(String email) async {
    final url = Uri.parse("https://lab12.requestcatcher.com/test");

    await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: json.encode({
        "action": "reset_password",
        "email": email,
      }),
    );
  }

  void _showMsg(String t, String m) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(t),
        content: Text(m),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text("OK"))
        ],
      ),
    );
  }

  void _sendReset() async {
    String email = emailController.text.trim();

    if (email.isEmpty) {
      _showMsg("Помилка", "Поле email не може бути пустим");
      return;
    }

    if (!_isValidEmail(email)) {
      _showMsg("Помилка", "Невірний формат email");
      return;
    }

    await sendReset(email);

    if (savedEmail != email) {
      _showMsg("Помилка", "Користувача з таким email не існує");
      return;
    }

    _showMsg("Готово", "Інструкції з відновлення пароля надіслано!");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Скидання пароля")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: "Введіть ваш email",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: _sendReset,
              child: const Text("Надіслати"),
            ),

            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Назад"),
            )
          ],
        ),
      ),
    );
  }
}
