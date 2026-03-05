import 'package:flutter/material.dart';
import 'package:mvc_project_datagroup/controller/auth_controller.dart';
import 'package:mvc_project_datagroup/views/register_screen.dart';
import 'package:mvc_project_datagroup/views/home_screen.dart'; 

class LoginScreen extends StatefulWidget {
  final AuthController controller;
  const LoginScreen({super.key, required this.controller});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailC = TextEditingController();
  final passwordC = TextEditingController();

  @override
  void dispose() {
    emailC.dispose();
    passwordC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: AnimatedBuilder(
          animation: widget.controller,
          builder: (context, child) {
            final c = widget.controller;

            return Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Login',
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),

                  TextField(
                    controller: emailC,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),

                  TextField(
                    controller: passwordC,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: 'Password',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),

                  if (c.error != null)
                    Text(
                      c.error!,
                      style: const TextStyle(color: Colors.red),
                    ),

                  const SizedBox(height: 8),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: c.isLoading
                          ? null
                          : () async {
                              await c.login(emailC.text, passwordC.text);

                              if (!mounted) return;

                           
                              if (c.error == null) {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => HomeScreen(
                                      controller: widget.controller,
                                    ),
                                  ),
                                );
                              }
                            },
                      child: c.isLoading
                          ? const SizedBox(
                              height: 18,
                              width: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Text('Login'),
                    ),
                  ),

                  TextButton(
                    onPressed: c.isLoading
                        ? null
                        : () {
                            c.clearError();
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => RegisterView(
                                  controller: widget.controller,
                                ),
                              ),
                            );
                          },
                    child: const Text('Create account'),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}