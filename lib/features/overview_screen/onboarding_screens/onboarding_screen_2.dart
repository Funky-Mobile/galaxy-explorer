import 'package:flutter/material.dart';
import 'package:galaxy_explorer/core/app_assets.dart';
import 'package:galaxy_explorer/shared/galaxy_background.dart';

import '../../../shared/app_texts.dart';

class OnboardingScreen2 extends StatefulWidget {
  const OnboardingScreen2({super.key});

  @override
  State<OnboardingScreen2> createState() => _OnboardingScreen2State();
}

class _OnboardingScreen2State extends State<OnboardingScreen2> {
  @override
  Widget build(BuildContext context) {
    return GalaxyBackground(
        background: AppAssets.onboarding2,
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
                    text: "Galaxies",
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
                    text: "Explore the Marvels of Galaxies: Dive into a cosmic journey to learn about the awe-inspiring galaxies that populate our universe.",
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
