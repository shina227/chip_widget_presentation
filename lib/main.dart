import 'package:flutter/material.dart';
import 'screens/filter_chip_screen.dart';
import 'screens/choice_chip_screen.dart';
import 'screens/input_chip_screen.dart';
import 'screens/action_chip_screen.dart';

void main() {
  runApp(const RecipeApp());
}

class RecipeApp extends StatelessWidget {
  const RecipeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chip Widget Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.green),
      home: const MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const FilterChipScreen(),
    const ChoiceChipScreen(),
    const InputChipScreen(),
    const ActionChipScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.tune), label: 'Filter'),
          BottomNavigationBarItem(
            icon: Icon(Icons.check_circle),
            label: 'Choice',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.add_box), label: 'Input'),
          BottomNavigationBarItem(icon: Icon(Icons.touch_app), label: 'Action'),
        ],
      ),
    );
  }
}
