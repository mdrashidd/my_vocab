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
    final width=MediaQuery.of(context).size.width;
    final height=MediaQuery.of(context).size.height;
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
          image: DecorationImage(image: AssetImage('assets/images/BackgroundImage.jpg'),fit: BoxFit.cover,),
        ),
        child: Center(
          child:SingleChildScrollView(
                child: Column(
                children: [
                  SizedBox(height: 0.025*height),
                  Image.asset('assets/images/guess.png', height: 0.2*height, fit: BoxFit.contain),
                  SizedBox(height: 0.025*height),
                  ScoreCard(),
                  SizedBox(height: 0.005*height),
                  GuessField(key: ValueKey(pair), guess: pair),
                  SizedBox(height: 0.025*height),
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
                
                  SizedBox(height: 0.025*height),
                  Container(
                    height: height*0.4,
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
                      child: DefinitionBox(definition: definition,),
                    ),

                ],
                            ),
              ),
          ),
        ),

    );
  }
}

