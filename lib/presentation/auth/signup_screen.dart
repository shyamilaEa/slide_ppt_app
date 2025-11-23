import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../core/widgets/custom_text_field.dart';
import '../../core/widgets/custom_button.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final email = TextEditingController();
  final password = TextEditingController();

  void signup() async {
    final auth = context.read<AuthProvider>();

    final ok = await auth.signUp(
      email.text.trim(),
      password.text.trim(),
    );

    if (!mounted) return;

    if (ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Account created! Please login.")),
      );
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(auth.error ?? 'Signup failed')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text("Create Account")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            CustomTextField(
              controller: email,
              label: "Email",
            ),
            const SizedBox(height: 16),
            CustomTextField(
              controller: password,
              label: "Password",
              obscureText: true,
            ),
            const SizedBox(height: 24),
            CustomButton(
              text: auth.isLoading ? "Creating..." : "Create Account",
              onPressed: auth.isLoading ? () {} : signup,
            ),
          ],
        ),
      ),
    );
  }
}
