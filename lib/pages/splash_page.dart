import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:my_vocab/colors.dart';
import 'package:provider/provider.dart';
import '../models/app_state.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    var appState = context.watch<MyAppState>();
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/BackgroundImage2.jpg"),
            fit: BoxFit.cover,
          ),
        ),
       // color: Colors.white,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Your Daily English Partner",
                style: TextStyle(
                  color: brown,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 400,
              child: Image.asset('assets/images/english.png'), ),
              GestureDetector(
                onTap: () {
                  appState.getNext();
                  Navigator.pushNamed(context, '/basepage');
                },
                child: Image.asset(
                  'assets/images/play.png',
                  height: 200,
                  width: 1000,
                ),
              ),
              SizedBox(height: 80),
              Text("Made with 💖 by Rashid", style: TextStyle(fontSize: 20)),
            ],
          ),
        ),
      ),
    );
  }
}
