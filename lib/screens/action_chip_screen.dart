import 'package:flutter/material.dart';

class ActionChipScreen extends StatelessWidget {
  const ActionChipScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Chef Profile')),
      body: Center(
        child: ActionChip(
          avatar: const Icon(Icons.message, size: 20),
          label: const Text('Message Chef'),
          onPressed: () {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(const SnackBar(content: Text('Opening Chat...')));
          },
        ),
      ),
    );
  }
}
