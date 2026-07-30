import 'package:flutter/material.dart';
import 'package:galaxy_explorer/core/app_assets.dart';
import 'package:galaxy_explorer/shared/galaxy_background.dart';

import '../../../shared/app_texts.dart';

class OnboardingScreen4 extends StatefulWidget {
  const OnboardingScreen4({super.key});

  @override
  State<OnboardingScreen4> createState() => _OnboardingScreen4State();
}

class _OnboardingScreen4State extends State<OnboardingScreen4> {
  @override
  Widget build(BuildContext context) {
    return GalaxyBackground(
        background: AppAssets.onboarding4,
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
                      text: "Planets",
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
                      text: "Embark on a celestial journey to explore the captivating realms of planets. From the fiery surface of Venus to the icy mysteries of Neptune, this section is your portal to unravel the diverse landscapes and enigmas",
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
