import 'package:flutter/material.dart';
import 'package:http/http.dart';
import '../models/app_state.dart';
import 'favorite_page.dart';
import 'generator_page.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  var selectedIndex = 0;

  @override
  Widget build(BuildContext context) {

    return Container(
      decoration: BoxDecoration(
        // gradient: LinearGradient(
        //     colors: [Colors.purple.shade100, Colors.blue.shade100],
        //   begin: Alignment.bottomLeft,
        //   end: Alignment.topRight,
        //   stops: [0.4,0.9],
        //   tileMode: TileMode.repeated,
        // ),
        image: DecorationImage(image: AssetImage('assets/images/BackgroundImage.jpg')),
      ),
    );
  }
}
