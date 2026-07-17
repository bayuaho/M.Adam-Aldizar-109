import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_textfield.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final namaController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final konfirmasiController = TextEditingController();

  final auth = AuthService();

  Future<void> register() async {
    if (passwordController.text != konfirmasiController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Password tidak sama"),
        ),
      );
      return;
    }

    try {
      await auth.register(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Register Berhasil"),
        ),
      );

      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Register"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            const SizedBox(height: 20),

            const Icon(
              Icons.person_add,
              size: 100,
            ),

            const SizedBox(height: 20),

            CustomTextField(
              controller: namaController,
              label: "Nama",
            ),

            CustomTextField(
              controller: emailController,
              label: "Email",
            ),

            CustomTextField(
              controller: passwordController,
              label: "Password",
              obscure: true,
            ),

            CustomTextField(
              controller: konfirmasiController,
              label: "Konfirmasi Password",
              obscure: true,
            ),

            const SizedBox(height: 20),

            CustomButton(
              text: "REGISTER",
              onPressed: register,
            ),
          ],
        ),
      ),
    );
  }
}