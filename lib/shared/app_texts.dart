import 'package:flutter/material.dart';

class AppTexts {

  static Text regular({required String text, double? fontSize, Color? color, TextDecoration? decoration, TextAlign? align}) {
    return Text(
      text,
      style: TextStyle(
        fontSize: fontSize ?? 16.0,
        color: color ?? Colors.white,
        fontWeight: FontWeight.w400,
        decoration: decoration,
        decorationColor: Colors.white
      ),
      textAlign: align,
    );
  }

  static Text medium({required String text, double? fontSize, Color? color, TextDecoration? decoration}) {
    return Text(
      text,
      style: TextStyle(
        fontSize: fontSize ?? 16.0,
        color: color ?? Colors.white,
        fontWeight: FontWeight.w500,
        decoration: decoration,
        decorationColor: Colors.white
      ),
    );
  }

  static Text semiBold({required String text, double? fontSize, Color? color, double? height}) {
    return Text(
      text,
      style: TextStyle(
        fontSize: fontSize ?? 80.0,
        color: color ?? Colors.white,
        fontWeight: FontWeight.w600,
        height: height
      ),
    );
  }

  static Text bold({required String text, Color? color, double? fontSize, double? height}) {
    return Text(
      text,
      style: TextStyle(
        fontSize: fontSize ?? 16.0,
        color: color ?? Colors.white,
        fontWeight: FontWeight.bold,
        height: height
      ),
    );
  }
}