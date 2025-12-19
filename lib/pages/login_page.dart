import 'package:flutter/material.dart';
import '../utils/pref_helper.dart';
import 'home_page.dart';
import 'register_page.dart';
import '../widgets/form_widgets.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(elevation: 0, backgroundColor: Colors.white),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Image.asset('assets/images/ecopoin1.png', height: 120),
            const SizedBox(height: 32),

            input("Username"),
            const SizedBox(height: 16),
            input("Password", pass: true),

            Align(
              alignment: Alignment.centerRight,
              child: TextButton(onPressed: () {}, child: const Text("Forgot Password?")),
            ),

            button("Login", Colors.green, () async {
              await PrefHelper.saveName("Magot Jaya Bu Nunuk");
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const HomePage()),
              );
            }),

            const SizedBox(height: 24),
            const Text("Or Login with"),
            const SizedBox(height: 16),
            socialRow(),

            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Don’t have an account? "),
                GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const RegisterPage()),
                  ),
                  child: const Text("Register Now", style: TextStyle(color: Colors.green)),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
