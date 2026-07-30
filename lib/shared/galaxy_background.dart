import 'package:flutter/material.dart';

class GalaxyBackground extends StatelessWidget {

  final String? background;
  final Widget body;

  const GalaxyBackground({super.key, this.background, required this.body});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: background != null
            ? BoxDecoration(
          image: DecorationImage(
            image: AssetImage(background!),
            fit: BoxFit.cover
          )
        )
            : null,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: body,
          ),
        )
      ),
    );
  }
}
