import 'package:flutter/material.dart';
import 'package:galaxy_explorer/core/app_assets.dart';
import 'package:galaxy_explorer/shared/galaxy_background.dart';

import '../../../shared/app_texts.dart';

class OnboardingScreen1 extends StatefulWidget {
  const OnboardingScreen1({super.key});

  @override
  State<OnboardingScreen1> createState() => _OnboardingScreen1State();
}

class _OnboardingScreen1State extends State<OnboardingScreen1> {
  @override
  Widget build(BuildContext context) {
    return GalaxyBackground(
        background: AppAssets.overviewScreenBg,
        body: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 40.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppTexts.semiBold(
                    text: "Insights",
                    fontSize: 64.0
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
                    text: "\"Embark on an interstellar voyage like  never before. Explore distant galaxies,  uncover cosmic secrets, and witness the majesty of the universe. Your cosmic  adventure begins here.\"",
                    fontSize: 16.0
                  ),

                  const SizedBox(height: 36.0),
                  // Center(
                  //   child: IconButton(
                  //       onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (route) => const OnboardingScreen())),
                  //       style: IconButton.styleFrom(
                  //           backgroundColor: Colors.white,
                  //           shape: RoundedRectangleBorder(
                  //               borderRadius: BorderRadius.circular(100.0)
                  //           )
                  //       ),
                  //       icon: Padding(
                  //         padding: const EdgeInsets.all(32.0),
                  //         child: ImageIcon(
                  //           AssetImage(AppAssets.arrowForwardIcon),
                  //           color: Colors.black,
                  //           size: 16.0,
                  //         ),
                  //       )
                  //   ),
                  // )
                ],
              ),
            ),
          ],
        )
    );
  }
}
