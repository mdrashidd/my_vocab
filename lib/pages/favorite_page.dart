import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/app_state.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    var appState = context.watch<MyAppState>();
    if (appState.favorites.isEmpty) {
      return Center(child: Text('<--- Empty --->'));
    }
    return  ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Text('You have ${appState.favorites.length}  favorites'),
          ),
          ...appState.favorites.entries.map((entry) {
            final word = entry.key;
            final definition = entry.value;
      
            return ListTile(
              leading: IconButton(
                onPressed: () {
                  appState.favorites.remove(word);
                  appState.notifyListeners();
                },
                icon: Icon(Icons.favorite),
              ),
              title: Text(word.toLowerCase()),
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text(word),
                    content: Text(definition),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('close'),
                      ),
                    ],
                  ),
                );
              },
            );
          }).toList(),
        ],
      
    );
  }
}
