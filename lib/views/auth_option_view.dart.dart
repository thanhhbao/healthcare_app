import 'package:flutter/material.dart';
import 'package:healthcare_app/components/app_logo.dart';
import 'package:healthcare_app/components/primary_button.dart';
import 'package:healthcare_app/views/signin_view.dart';
import 'package:healthcare_app/views/signup_view.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  bool isSignIn = true;

  void toggleForm() {
    setState(() {
      isSignIn = !isSignIn;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                AppLogo(),
                const SizedBox(height: 80),
                PrimaryButton(
                  label: 'Sign In',
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const SignIn()),
                    );
                  },
                ),
                const SizedBox(height: 30),
                PrimaryButton(
                  label: 'Sign Up',
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const SignUp()),
                    );
                  },
                  backgroundColor: const Color(0xFFE6F1FF),
                  textColor: Color(0xFF2371DF),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
