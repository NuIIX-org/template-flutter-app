import 'package:flutter/material.dart';

void main() {
  runApp(const ProjectApp());
}

/// Root Material 3 application widget for `<PROJECT_NAME>`.
class ProjectApp extends StatelessWidget {
  /// Creates a [ProjectApp] instance.
  const ProjectApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '<PROJECT_NAME>',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6366F1)),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

/// Initial placeholder landing screen.
class HomePage extends StatelessWidget {
  /// Creates a [HomePage] widget.
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('<PROJECT_NAME>')),
      body: const Center(
        child: Text('<PROJECT_NAME> Ready'),
      ),
    );
  }
}
