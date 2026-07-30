import 'package:flutter/material.dart';
import 'package:galaxy_explorer/core/app_assets.dart';
import 'package:galaxy_explorer/shared/galaxy_background.dart';

import '../../../shared/app_texts.dart';

class OnboardingScreen3 extends StatefulWidget {
  const OnboardingScreen3({super.key});

  @override
  State<OnboardingScreen3> createState() => _OnboardingScreen3State();
}

class _OnboardingScreen3State extends State<OnboardingScreen3> {
  @override
  Widget build(BuildContext context) {
    return GalaxyBackground(
        background: AppAssets.onboarding3,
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
                      text: "Stars",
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
                      text: "Stellar Discoveries: Embark on an illuminating voyage to uncover the secrets of stars. From the blazing birth of stars to the enchanting constellations that adorn our night sky",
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
