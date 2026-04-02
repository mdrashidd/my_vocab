import 'dart:math';
import 'package:flutter/material.dart';
import 'package:my_vocab/widgets/score_card.dart';
import 'package:provider/provider.dart';
import '../models/app_state.dart';
import '../widgets/definition_box.dart';
import '../widgets/guess_field.dart';

class GeneratorPage extends StatefulWidget {
  const GeneratorPage({super.key});

  @override
  State<GeneratorPage> createState() => _GeneratorPageState();
}

class _GeneratorPageState extends State<GeneratorPage> {
  @override
  Widget build(BuildContext context) {
    var appState = context.watch<MyAppState>();
    var pair = appState.current;
    var definition = appState.synonyms;
    var score = appState.score;
    var maxScore = appState.maxScore;
    IconData icon;
    if (appState.favorites.containsKey(pair)) {
      icon = Icons.favorite;
    } else {
      icon = Icons.favorite_border;
    }
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          // gradient: LinearGradient(
          //   colors: [Colors.purple.shade100, Colors.blue.shade100],
          //   begin: Alignment.bottomLeft,
          //   end: Alignment.topRight,
          //   stops: [0.4,0.9],
          //   tileMode: TileMode.repeated,
          // ),
          image: DecorationImage(image: AssetImage('assets/images/BackgroundImage.jpg')),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 30),
              Image.asset('assets/images/guess.png', height: 150, fit: BoxFit.contain),
              SizedBox(height: 20),
              ScoreCard(),
              SizedBox(height: 10),
              GuessField(key: ValueKey(pair), guess: pair),
              SizedBox(height: 30),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ElevatedButton.icon(
                    onPressed: () {
                      appState.toggleFavorite();
                    },
                    icon: Icon(icon),
                    label: Text('Like'),
                  ),
                  SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: () {
                      appState.getNext();
                      setState(() {});
                    },
                    child: Text('Next'),
                  ),
                ],
              ),

              SizedBox(height: 30),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: DefinitionBox(definition: definition),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

