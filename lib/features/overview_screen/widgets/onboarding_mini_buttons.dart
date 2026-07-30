import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class OnboardingMiniButton extends StatelessWidget {

  final int pageIndex;
  final double size;
  final Function onTap;

  const OnboardingMiniButton({super.key, required this.pageIndex, required this.size, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onTap(),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: pageIndex == 0 || pageIndex == 4 ? 40.0 : 0.0),
        child: AnimatedContainer(
          width: size,
          height: size,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                  color: Colors.white,
                  width: 3
              )
          ),
        ),
      ),
    );
  }
}