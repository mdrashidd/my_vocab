import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/app_state.dart';

class GuessField extends StatefulWidget {
  final String guess;
  const GuessField({super.key, required this.guess});

  @override
  State<GuessField> createState() => _GuessFieldState();
}

class _GuessFieldState extends State<GuessField> {
  final TextEditingController _controller = TextEditingController();
  String response = '';

  TextStyle style = const TextStyle(fontSize: 18, color: Colors.red);
  @override
  void initState() {
    super.initState();
    style = TextStyle(
      fontSize: 18,
      color: ColorScheme.fromSeed(seedColor: Colors.red).primary,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void saveInput() {
    final appState = context.read<MyAppState>();
    final userInput = _controller.text;
    if (userInput.toLowerCase() == widget.guess) {
      appState.incrementScore();
      setState(() {
        response = '${widget.guess} is correct answer';
        style = TextStyle(
          fontSize: 18,
          color: ColorScheme.fromSeed(seedColor: Colors.green).primary,
        );
      });
    } else {
      appState.resetScore();
      setState(() {
        response = "Wrong, correct answer is ${widget.guess}";
        style = TextStyle(
          fontSize: 18,
          color: ColorScheme.fromSeed(seedColor: Colors.red).primary,
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    var message= response;
    if(response=='') {
      message = 'Hint: This word has ${widget.guess.length} letters';
    }
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          TextField(
            controller: _controller,
            decoration: InputDecoration(
              labelText: 'Guess the word',
              border: OutlineInputBorder(),
            ),
          ),
          SizedBox(height: 16),
          ElevatedButton(onPressed: saveInput, child: Text('Save')),
          SizedBox(height: 16),
          Text(message, style: style),
        ],
      ),
    );
  }
}
