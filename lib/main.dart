import 'package:flutter/material.dart';
import 'package:pablo_intern/providers/story_provider.dart';
import 'package:provider/provider.dart';
import 'screens/story_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => StoryProvider(),
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: StoryScreen(),
      ),
    );
  }
}
