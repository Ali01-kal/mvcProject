import 'dart:async';
import 'package:flutter/material.dart';
import 'package:mvc_project_datagroup/controller/auth_controller.dart';
import 'package:mvc_project_datagroup/views/login_screen.dart';

class SplashScreen extends StatefulWidget {
  final AuthController controller;

  const SplashScreen({super.key, required this.controller});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => LoginScreen(controller: widget.controller),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/images/logo.png"),

          ],
        ),
      ),
    );
  }
}