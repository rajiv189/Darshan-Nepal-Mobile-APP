// ignore_for_file: use_build_context_synchronously, unused_import, duplicate_import

import 'package:darshannepal/consts/colors.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:get/get.dart';

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class ManualResetPasswordScreen extends StatefulWidget {
  const ManualResetPasswordScreen({super.key});

  @override
  State<ManualResetPasswordScreen> createState() =>
      _ManualResetPasswordScreenState();
}

class _ManualResetPasswordScreenState extends State<ManualResetPasswordScreen> {
  final uidController = TextEditingController();
  final tokenController = TextEditingController();
  final passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool loading = false;

  Future<void> resetPassword() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => loading = true);

    final response = await http.post(
      Uri.parse('http://192.168.18.12:8000/auth/users/reset_password_confirm/'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        "uid": uidController.text.trim(),
        "token": tokenController.text.trim(),
        "new_password": passwordController.text.trim(),
      }),
    );

    setState(() => loading = false);

    if (response.statusCode == 204) {
      Get.snackbar("Success", "Password has been reset successfully.");
      Navigator.of(context).popUntil((route) => route.isFirst);
    } else {
      Get.snackbar("Error", "Failed to reset password.\n${response.body}");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D6EFD),
        title: const Text("Reset Password Manually"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: uidController,
                decoration: const InputDecoration(
                  labelText: "UID (from email)",
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Enter UID' : null,
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: tokenController,
                decoration: const InputDecoration(
                  labelText: "Token (from email)",
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Enter token' : null,
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: "New Password",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Enter new password';
                  }
                  if (value.length < 6) {
                    return 'Password must be at least 6 characters';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: loading ? null : resetPassword,
                child: loading
                    ? const CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      )
                    : const Text("Reset Password"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
