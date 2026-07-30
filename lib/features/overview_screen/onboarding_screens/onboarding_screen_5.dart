import 'package:flutter/material.dart';
import 'package:galaxy_explorer/core/app_assets.dart';
import 'package:galaxy_explorer/shared/galaxy_background.dart';

import '../../../shared/app_texts.dart';

class OnboardingScreen5 extends StatefulWidget {
  const OnboardingScreen5({super.key});

  @override
  State<OnboardingScreen5> createState() => _OnboardingScreen5State();
}

class _OnboardingScreen5State extends State<OnboardingScreen5> {
  @override
  Widget build(BuildContext context) {
    return GalaxyBackground(
        background: AppAssets.onboarding5,
        body: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 40.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppTexts.medium(
                      text: "Learn about",
                      fontSize: 40.0
                  ),
                  AppTexts.semiBold(
                      text: "Satellites",
                      fontSize: 64.0,
                      height: .8
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(bottom: 160.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16.0),
                  AppTexts.semiBold(
                      text: "Venture into the realm of man-made wonders that orbit our planet. In this section, you'll uncover the ingenuity behind satellites, from communication satellites linking the world to Earth",
                      fontSize: 16.0
                  ),

                  const SizedBox(height: 36.0),
                ],
              ),
            ),
          ],
        )
    );
  }
}
