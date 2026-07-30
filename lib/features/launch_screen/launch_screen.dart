import 'package:flutter/material.dart';
import 'package:galaxy_explorer/core/app_assets.dart';
import 'package:galaxy_explorer/features/overview_screen/overview_screen.dart';
import 'package:galaxy_explorer/shared/app_texts.dart';
import 'package:galaxy_explorer/shared/galaxy_background.dart';

class LaunchScreen extends StatelessWidget {
  const LaunchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GalaxyBackground(
        background: AppAssets.launchScreenBg,
        body: Padding(
          padding: const EdgeInsets.symmetric(vertical: 56.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppTexts.medium(
                      text: "Virtual",
                      fontSize: 40.0
                  ),

                  AppTexts.semiBold(
                      text: "Galaxy Explorer",
                      height: 1
                  ),

                  const SizedBox(height: 16.0),
                  AppTexts.semiBold(
                      text: "We will learn all of the scientific\ndisciplines that involve.",
                      fontSize: 16.0
                  ),
                ],
              ),

              FilledButton(
                  onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (route) => const OverviewScreen())),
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
                            text: "Start Learning",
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
              )
            ],
          ),
        )
    );
  }
}
