import 'package:flutter/material.dart';
import 'package:nadermessenger_app/Screens/chat_screen.dart';
import 'package:nadermessenger_app/Screens/login_screen.dart';
import 'package:nadermessenger_app/Screens/registration_screen.dart';
import 'package:nadermessenger_app/firebase_options.dart';
import 'Screens/welcome_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'nader messengr',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: AuthWrapper(),
      routes: {
        WelcomeScreen.screenRoute: (context) => WelcomeScreen(),
        RegistrationScreen.screenRoute: (context) => RegistrationScreen(),
        ChatScreen.screenRoute: (context) => ChatScreen(),
        SignInScreen.screenRoute: (context) => SignInScreen(),
      },
    );
  }
}

class AuthWrapper extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        print("AuthWrapper - ConnectionState: ${snapshot.connectionState}");
        print("AuthWrapper - HasData: ${snapshot.hasData}");
        print("AuthWrapper - User: ${snapshot.data?.email}");

        if (snapshot.connectionState == ConnectionState.waiting) {
          return Scaffold(body: Center(child: CircularProgressIndicator()));
        }

        if (snapshot.hasData && snapshot.data != null) {
          print("Redirection vers ChatScreen");
          return ChatScreen();
        } else {
          print("Redirection vers WelcomeScreen");
          return WelcomeScreen();
        }
      },
    );
  }
}
