import 'package:flutter/material.dart';
import '../controllers/auth_services.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("CONTACTS APP", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
            const SizedBox(height: 30),
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(labelText: "Email", border: OutlineInputBorder()),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: const InputDecoration(labelText: "Password", border: OutlineInputBorder()),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () async {
                  await AuthService().loginWithEmail(_emailController.text, _passwordController.text).then((value) {
                    if (value == "Login Successful") {
                      Navigator.pushReplacementNamed(context, "/home");
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(value)));
                    }
                  });
                },
                child: const Text("Login"),
              ),
            ),
            const SizedBox(height: 10),
            TextButton(onPressed: () => Navigator.pushNamed(context, "/signup"), child: const Text("Don't have an account? Sign Up")),
            const Divider(),
            // Nút đăng nhập Google
            OutlinedButton.icon(
              onPressed: () async {
                await AuthService().continueWithGoogle().then((value) {
                  if (value == "Google Login Successful") {
                    Navigator.pushReplacementNamed(context, "/home");
                  }
                });
              },
              icon: const Icon(Icons.login),
              label: const Text("Continue with Google"),
            ),
          ],
        ),
      ),
    );
  }
}