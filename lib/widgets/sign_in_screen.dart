import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'signup_screen.dart';
import 'reset_password_screen.dart';

String? savedEmail;
String? savedPassword;

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  Future<void> sendLogin(String email, String password) async {
    final url = Uri.parse("https://lab12.requestcatcher.com/test");

    await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: json.encode({
        "action": "login",
        "email": email,
        "password": password,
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

  void _checkLogin() async {
    String email = emailController.text.trim();
    String password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      _showMsg("Помилка", "Усі поля повинні бути заповнені");
      return;
    }

    await sendLogin(email, password);

    if (email != savedEmail || password != savedPassword) {
      _showMsg("Помилка", "Невірний email або пароль");
      return;
    }

    _showMsg("Успішно", "Ви увійшли в систему!");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Вхід")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Авторизація",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              TextField(
                controller: emailController,
                decoration: const InputDecoration(
                  labelText: "Email",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 12),

              TextField(
                controller: passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: "Пароль",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: _checkLogin,
                child: const Text("Увійти"),
              ),

              const SizedBox(height: 8),

              OutlinedButton(
                onPressed: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const SignupScreen()));
                },
                child: const Text("Зареєструватися"),
              ),

              TextButton(
                onPressed: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const ResetPasswordScreen()));
                },
                child: const Text("Забули пароль?"),
              )
            ],
          ),
        ),
      ),
    );
  }
}
