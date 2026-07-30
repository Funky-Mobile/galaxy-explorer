import 'package:flutter/material.dart';
import 'package:galaxy_explorer/core/app_assets.dart';
import 'package:galaxy_explorer/features/auth_screen/screens/sign_up_screen.dart';
import 'package:galaxy_explorer/features/auth_screen/screens/login_screen.dart';
import 'package:galaxy_explorer/shared/galaxy_background.dart';

import '../../shared/app_texts.dart';

class AuthOptionScreen extends StatefulWidget {
  const AuthOptionScreen({super.key});

  @override
  State<AuthOptionScreen> createState() => _AuthOptionScreenState();
}

class _AuthOptionScreenState extends State<AuthOptionScreen> {
  @override
  Widget build(BuildContext context) {
    return GalaxyBackground(
      background: AppAssets.authOptionsBg,
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 40.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppTexts.medium(
                  text: "Let's float in",
                  fontSize: 40.0
                ),
                AppTexts.semiBold(
                  text: "Universe",
                  fontSize: 64.0,
                  height: .8
                ),
              ],
            ),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16.0),
                AppTexts.semiBold(
                  text: "Welcome",
                  fontSize: 40.0
                ),
                AppTexts.semiBold(
                  text: "Unlock a universe of\nknowledge and adventure\nwith your pass.",
                  fontSize: 16.0
                ),

                Center(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 28.0, bottom: 16.0),
                        child: FilledButton(
                          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (route) => const LoginScreen())),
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
                                    text: "Log In",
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
                        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (route) => const SignUpScreen())),
                        child: AppTexts.medium(
                          text: "Create new account",
                          fontSize: 20.0,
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
