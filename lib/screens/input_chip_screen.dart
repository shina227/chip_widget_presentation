import 'package:flutter/material.dart';

class InputChipScreen extends StatefulWidget {
  const InputChipScreen({super.key});

  @override
  State<InputChipScreen> createState() => _InputChipScreenState();
}

class _InputChipScreenState extends State<InputChipScreen> {
  final List<String> _ingredients = ['Garlic', 'Olive Oil'];

  void _addIngredient(String name) {
    if (name.isNotEmpty) setState(() => _ingredients.add(name));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Ingredients')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Wrap(
              spacing: 8.0,
              children: _ingredients.map((item) {
                return InputChip(
                  label: Text(item),
                  onDeleted: () => setState(() => _ingredients.remove(item)),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
            TextField(
              onSubmitted: _addIngredient,
              decoration: const InputDecoration(
                hintText: 'Type ingredient and press Enter',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
