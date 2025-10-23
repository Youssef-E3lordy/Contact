import 'package:contact/Screens/home_screen.dart' show HomeScreen;
import 'package:flutter/material.dart';

class SplachScreen extends StatefulWidget {
  SplachScreen({super.key});

  @override
  State<SplachScreen> createState() => _SplachScreenState();
}

class _SplachScreenState extends State<SplachScreen> {
  void initState() {
    super.initState();

    Future.delayed(Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomeScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff29384D),
      body: Image(image: AssetImage("assets/images/Splash Screen.png")),
    );
  }
}
