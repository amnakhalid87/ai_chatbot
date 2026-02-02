import 'package:chatbot_app/screens/splash_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(ChatBot());
}

class ChatBot extends StatelessWidget {
  const ChatBot({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(scaffoldBackgroundColor: Colors.grey.shade900),
      home: SplashScreen(),
    );
  }
}
