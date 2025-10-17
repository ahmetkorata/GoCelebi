import 'package:flutter/material.dart';
import 'screens/login.dart';
import 'screens/explore.dart';
// Removed unused imports for now; add back when used.

void main() => runApp(const GoCelebiApp());

class GoCelebiApp extends StatelessWidget {
  const GoCelebiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GoCelebi',
      theme: ThemeData(primarySwatch: Colors.blue),
      debugShowCheckedModeBanner: false,
      home: const ExploreScreen(), // test için ana ekran
      routes: {
        '/login': (_) => const LoginScreen(),
        '/explore': (_) => const ExploreScreen(),
        '/profile': (_) => Scaffold(
          appBar: AppBar(title: const Text('Profile')),
          body: const Center(child: Text('Profile')),
        ),
      },
    );
  }
}
