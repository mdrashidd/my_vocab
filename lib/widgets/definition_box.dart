import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:my_vocab/colors.dart';

class DefinitionBox extends StatefulWidget {
  final List<String> definition;

  const DefinitionBox({super.key, required this.definition});

  @override
  State<DefinitionBox> createState() => _DefinitionBoxState();
}

class _DefinitionBoxState extends State<DefinitionBox> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose(); // always dispose controllers
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // final style = theme.textTheme.bodyLarge?.copyWith(
    //   color:Colors.brown,
    //
    // );

    final String text = widget.definition.isNotEmpty
        ? widget.definition.first
        : 'No definition found.';

    return Container(
      decoration: BoxDecoration(
        color: Colors.transparent,

      //   gradient: LinearGradient(
      //     colors: [peach, olive],
      //     begin: Alignment.bottomLeft,
      //     end: Alignment.topRight,
      //    // stops: [0.4,0.9],
      //    // tileMode: TileMode.repeated,
      //   ),
      ),
      width: 300,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Scrollbar(
          thumbVisibility: true,
          controller: _scrollController, // attach to Scrollbar
          child: SingleChildScrollView(
            controller: _scrollController, // attach to scrollable
            child: Text(text, style: TextStyle(fontWeight: FontWeight.w800, color: Colors.brown, fontSize: 20 ), textAlign: TextAlign.center,),
          ),
        ),
      ),
    );
  }
}
