import 'package:flutter/material.dart';
import 'package:my_vocab/pages/base_page.dart';
import 'package:my_vocab/pages/favorite_page.dart';
import 'package:my_vocab/pages/generator_page.dart';
import 'package:my_vocab/pages/home_page.dart';
import 'package:my_vocab/pages/splash_page.dart';
import 'package:provider/provider.dart';
import 'models/app_state.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return ChangeNotifierProvider(
      create: (context) => MyAppState(),
      child: MaterialApp(
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrangeAccent),
        ),
        home : SplashPage(),// MyHomePage(),
        routes: {
          '/homepage': (context)=> HomePage(),
          '/splashpage': (context)=> SplashPage(),
          '/generatorpage': (context)=> GeneratorPage(),
          '/favoritepage': (context)=> FavoritePage(),
          '/basepage':(context)=> BasePage(),
      },
      ),
    );
  }
}













