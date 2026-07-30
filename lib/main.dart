import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:galaxy_explorer/features/launch_screen/launch_screen.dart';

void main() {
  runApp(
    ProviderScope(child: const Galaxy())
  );
}

class Galaxy extends StatelessWidget {
  const Galaxy({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: "Poppins",
        scaffoldBackgroundColor: Colors.black
      ),
      home: const LaunchScreen()
    );
  }
}
