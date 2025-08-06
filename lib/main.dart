// This is the main entry point of our Keyword Matcher app
// It sets up the app structure and connects all the pieces together
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/text_match_provider.dart';
import 'screens/text_match_screen.dart';

void main() {
  runApp(const MyApp());
}

// This is our main app widget - it wraps everything in a Provider
// so we can share data between different parts of the app
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Allows us update the UI whenever our data changes
    return ChangeNotifierProvider(
      create: (context) => TextMatchProvider(),
      child: MaterialApp(
        title: 'Keyword Matcher',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          useMaterial3: true,
        ),
        home: const TextMatchScreen(),
      ),
    );
  }
}
