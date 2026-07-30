import 'package:flutter/material.dart';
import 'package:galaxy_explorer/core/app_assets.dart';
import 'package:galaxy_explorer/features/auth_screen/widgets/galaxy_auth_text_form_field.dart';
import 'package:galaxy_explorer/shared/galaxy_background.dart';

import '../../../shared/app_texts.dart';
import '../../main_screen/galaxy_main.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  @override
  Widget build(BuildContext context) {
    return GalaxyBackground(
      background: AppAssets.authScreenBg,
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 40.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SafeArea(
                  child: IntrinsicWidth(
                    child: FilledButton(
                      onPressed: () => Navigator.pop(context),
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.white.withValues(alpha: .3),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16.0)
                        )
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Transform.flip(
                          flipX: true,
                          child: ImageIcon(
                            AssetImage(AppAssets.arrowForwardIcon),
                            color: Colors.white,
                            size: 16.0,
                          ),
                        ),
                      )
                    ),
                  ),
                ),

                AppTexts.medium(
                  text: "Let's",
                  fontSize: 40.0
                ),
                AppTexts.semiBold(
                  text: "Start",
                  fontSize: 64.0,
                  height: .8
                ),
              ],
            ),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Form(
                  child: Column(
                    children: [
                      GalaxyAuthTextFormField(hint: "Your Name", suffixIcon: AppAssets.email1Icon),

                      const SizedBox(height: 24.0),
                      GalaxyAuthTextFormField(hint: "Email Address", suffixIcon: AppAssets.emailIcon),

                      const SizedBox(height: 24.0),
                      GalaxyAuthTextFormField(hint: "Password", suffixIcon: AppAssets.lockIcon),
                    ],
                  ),
                ),

                const SizedBox(height: 32.0),
                Center(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 28.0, bottom: 16.0),
                        child: FilledButton(
                            onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (route) => const GalaxyMain())),
                            style: FilledButton.styleFrom(
                                backgroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20.0)
                                )
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(24.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  AppTexts.medium(
                                      text: "Sign Up",
                                      fontSize: 16.0,
                                      color: Colors.black
                                  ),

                                  const SizedBox(width: 8.0),
                                  ImageIcon(
                                    AssetImage(AppAssets.arrowForwardIcon),
                                    color: Colors.black,
                                    size: 16.0,
                                  )
                                ],
                              ),
                            )
                        ),
                      ),

                      TextButton(
                          onPressed: () => {
                            ///Todo: Navigate to Terms and Conditions
                          },
                          child: AppTexts.medium(
                            text: "Terms and Conditions",
                            fontSize: 14.0,
                            decoration: TextDecoration.underline
                          )
                      )
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      )
    );
  }
}
