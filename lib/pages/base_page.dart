import 'package:flutter/material.dart';
import 'package:my_vocab/colors.dart';
import 'package:my_vocab/pages/favorite_page.dart';
import 'package:my_vocab/pages/generator_page.dart';
import 'package:my_vocab/pages/home_page.dart';
import 'package:provider/provider.dart';
import '../models/app_state.dart';
import '../widgets/guess_field.dart';

class BasePage extends StatefulWidget {
  const BasePage({super.key});

  @override
  State<BasePage> createState() => _BasePageState();
}

class _BasePageState extends State<BasePage> {
  var selectedIndex = 1;
  final List<Widget> pages= [FavoritePage(), GeneratorPage(),HomePage()];
  void changeIndex(index){
    setState(() {
      selectedIndex=index;
    });
  }

  @override
  Widget build(BuildContext context) {
    var appState = context.watch<MyAppState>();
    var score = appState.score;
    var maxScore = appState.maxScore;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        title: Text(
          "Play & Learn",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        backgroundColor: green,
        leading: Icon(Icons.videogame_asset),
      ),

      body:Container(child:pages[selectedIndex],
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage('assets/images/BackgroundImage.jpg'))
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap:(index){
          if(index==0){
            appState.resetScore();
        }
          setState(() {
            selectedIndex=index;
          });
        },
        items: const [BottomNavigationBarItem(icon: Icon(Icons.favorite,),label: "Favorite"),
          BottomNavigationBarItem(icon: Icon(Icons.home_filled, ),label: "Home", ),
          BottomNavigationBarItem(icon: Icon(Icons.label_rounded,),label: "Learn"),],
        backgroundColor: green,
        selectedItemColor: Colors.brown,

      ),
    );
  }
}
