import 'package:flutter/material.dart';

class FilterChipScreen extends StatefulWidget {
  const FilterChipScreen({super.key});

  @override
  State<FilterChipScreen> createState() => _FilterChipScreenState();
}

class _FilterChipScreenState extends State<FilterChipScreen> {
  final List<String> _options = ['Vegan', 'Gluten-Free', 'Dairy-Free'];
  final List<String> _selected = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dietary Filters')),
      body: Center(
        child: Wrap(
          spacing: 8.0,
          children: _options.map((option) {
            return FilterChip(
              label: Text(option),
              selected: _selected.contains(option),
              onSelected: (bool value) {
                setState(() {
                  value ? _selected.add(option) : _selected.remove(option);
                });
              },
            );
          }).toList(),
        ),
      ),
    );
  }
}
