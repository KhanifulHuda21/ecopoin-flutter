import 'package:flutter/material.dart';
import '../widgets/form_widgets.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(elevation: 0, backgroundColor: Colors.white),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Image.asset('assets/images/ecopoin1.png', height: 120),
              const SizedBox(height: 32),

              input("Username"),
              const SizedBox(height: 16),
              input("Email"),
              const SizedBox(height: 16),
              input("Password", pass: true),
              const SizedBox(height: 16),
              input("Confirm Password", pass: true),

              const SizedBox(height: 24),
              button("Register", Colors.green, () {}),

              const SizedBox(height: 24),
              const Text("Or Register with"),
              const SizedBox(height: 16),
              socialRow(),
            ],
          ),
        ),
      ),
    );
  }
}
