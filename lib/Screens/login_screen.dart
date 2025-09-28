import 'package:flutter/material.dart';
import 'package:nadermessenger_app/widgets/my_button.dart';
import 'package:nadermessenger_app/widgets/my_textfield.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(height: 180, child: Image.asset('images/logo.png')),
            SizedBox(height: 50.0),
            MyTextField(hintText: 'Enter your email'),
            SizedBox(height: 8.0),
            MyTextField(hintText: 'Enter your password'),
            SizedBox(height: 10.0),
            MyButton(
              color: Colors.yellow[900]!,
              title: 'Log In',
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}
