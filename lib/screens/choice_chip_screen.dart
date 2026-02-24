import 'package:flutter/material.dart';

class ChoiceChipScreen extends StatefulWidget {
  const ChoiceChipScreen({super.key});

  @override
  State<ChoiceChipScreen> createState() => _ChoiceChipScreenState();
}

class _ChoiceChipScreenState extends State<ChoiceChipScreen> {
  String _choice = 'Easy';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cooking Level')),
      body: Center(
        child: Wrap(
          spacing: 12.0,
          children: ['Easy', 'Medium', 'Hard'].map((level) {
            return ChoiceChip(
              label: Text(level),
              selected: _choice == level,
              onSelected: (bool selected) {
                if (selected) setState(() => _choice = level);
              },
            );
          }).toList(),
        ),
      ),
    );
  }
}
