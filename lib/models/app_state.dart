import 'dart:math';

import 'package:english_words/english_words.dart';
import 'package:flutter/cupertino.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class MyAppState extends ChangeNotifier {

  var current = WordPair.random().first;
  var favorites = <String, String>{};
  var synonyms = <String>[];
  var score=0;
  var maxScore=0;

  Future<void> fetchDefinition(String word) async {
    final url = Uri.parse("https://api.dictionaryapi.dev/api/v2/entries/en/$word");

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);

        final List<String> extractedDefinitions = [];

        final firstMeaning = data[0]['meanings'][0];
        final firstDefinition = firstMeaning['definitions'][0]['definition'];

        synonyms = [firstDefinition]; // reuse your list to store just one line
        // print("Definition of '$word': $firstDefinition");

      } else {
        throw Exception("Failed to load definitions: ${response.statusCode}");
      }
    } catch (e) {
      print("Error fetching definitions: $e");
      synonyms = [];
    }
  }


  Future<void> getNext() async {
    current= WordPair.random().first;
    await fetchDefinition(current);
    notifyListeners();
  }

  void toggleFavorite(){
    if(favorites.containsKey(current)){
      favorites.remove(current);
    }else{
      final definition = synonyms.isNotEmpty? synonyms.first : 'No definition available';
      favorites[current]= definition;
    }
    notifyListeners();
  }

  void incrementScore(){
    score++;
    maxScore=max(score,maxScore);
    notifyListeners();
  }

  void resetScore(){
    score=0;
    notifyListeners();
  }



}