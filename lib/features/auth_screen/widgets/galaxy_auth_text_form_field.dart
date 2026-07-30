import 'package:flutter/material.dart';

import '../../../shared/app_texts.dart';

class GalaxyAuthTextFormField extends StatelessWidget {

  final String hint;
  final String suffixIcon;

  const GalaxyAuthTextFormField({super.key, required this.hint, required this.suffixIcon});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      cursorColor: Colors.white,
      onTapOutside: (event) => FocusScope.of(context).unfocus(),
      style: TextStyle(
          color: Colors.white
      ),
      decoration: InputDecoration(
        hint: AppTexts.medium(
            text: hint
        ),
        suffixIcon: ImageIcon(AssetImage(suffixIcon)),
        suffixIconColor: Colors.white,
        suffixIconConstraints: BoxConstraints(maxWidth: 24),
        border: UnderlineInputBorder(
            borderSide: BorderSide(
                color: Colors.white
            )
        ),
        enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(
                color: Colors.white
            )
        ),
        focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(
                color: Colors.white
            )
        ),
      ),
    );
  }
}
