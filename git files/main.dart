import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(  // #1 root material app, dito naka set up ang theme, title, at unang screen ng app
    title: 'Week 1 - All 8 Widgets',
    theme: ThemeData(primarySwatch: Colors.teal),
    home: const HomeScreen(),
  );
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(  // #2 Scaffold: Provides the basic page layout (app bar and body)
    appBar: AppBar(title: const Text('All Widgets')), // #3 AppBar: Top navigation bar of the app
    body: Center(  // #7 Center: inilalagay sa gitna ng screen ang child widget
      child: Container(  // #8 Container: ginagamit para sa padding, layout, at styling
        padding: const EdgeInsets.all(20),
        child: Column(  // #6 Column: inaayos ang mga widget nang patayo (vertical)
          children: [
            Row(  // #5 Row: inaayos ang mga widget nang pa halang (horizontal)
              children: [
                const Icon(Icons.star),
                const Text('Flutter'),  // #4 Text: nag didisplay ng text na "Flutter"
              ],
            ),
          ],
        ),
      ),
    ),
  );
}