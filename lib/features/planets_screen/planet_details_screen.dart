import 'package:flutter/material.dart';
import 'package:galaxy_explorer/core/models/card_model.dart';
import 'package:galaxy_explorer/features/planets_screen/planet_vr_screen.dart';
import 'package:galaxy_explorer/shared/galaxy_background.dart';

import '../../core/app_assets.dart';
import '../../shared/app_texts.dart';

class PlanetDetailsScreen extends StatefulWidget {

  final CardModel planet;

  const PlanetDetailsScreen({super.key, required this.planet});

  @override
  State<PlanetDetailsScreen> createState() => _PlanetDetailsScreenState();
}

class _PlanetDetailsScreenState extends State<PlanetDetailsScreen> {

  String get getTitle => widget.planet.title.toLowerCase() == "earth" ? "Planetary data for Earth" : "Planetary data for Mars";
  String get getDescription => widget.planet.title.toLowerCase() == "earth"
      ? "Planet Earth is the third planet from the Sun in our solar system. It is a unique and diverse world, home to a wide variety of life, including humans. Earth has a rich atmosphere that sustains life, vast oceans covering much of its surface, and a diverse range of ecosystems, making it a remarkable and beautiful planet."
      : "Mars, often called the 'Red Planet,' is the fourth planet from the Sun in our solar system. It's a world of stark, otherworldly beauty, characterized by its rust-colored surface. Mars has fascinated astronomers and space enthusiasts for generations. It's a planet with a thin atmosphere, a history of possible liquid water, and it's a prime target for future exploration, including the search for signs of past or present life.";

  @override
  Widget build(BuildContext context) {
    return GalaxyBackground(
      background: widget.planet.subtitle,
      body: Column(
        children: [
          Row(
            children: [
              Row(
                children: [
                  IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: Icon(
                        Icons.keyboard_arrow_left_outlined,
                        size: 40.0,
                        color: Colors.white,
                      )
                  ),
                ],
              ),

              const SizedBox(width: 16.0),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppTexts.medium(
                      text: widget.planet.label,
                      fontSize: 18.0
                  ),
                  Row(
                    children: [
                      AppTexts.semiBold(
                        text: "Planet ",
                        fontSize: 30.0,
                        height: .8,
                      ),

                      AppTexts.regular(
                        text: widget.planet.title,
                        fontSize: 30.0,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 280.0),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppTexts.semiBold(
                  text: getTitle,
                  fontSize: 24.0
                ),

                const SizedBox(height: 16.0),
                AppTexts.regular(
                  text: getDescription,
                  fontSize: 16.0,
                  color: Color(0xEECBCBCB)
                ),

                const SizedBox(height: 50.0),
                FilledButton(
                  onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (route) => PlanetVrScreen(planet: widget.planet))),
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
                          text: "View in VR",
                          fontSize: 22.0,
                          color: Colors.black
                        ),

                        const SizedBox(width: 16.0),
                        ImageIcon(
                          AssetImage(AppAssets.blackVrIcon),
                          color: Colors.black,
                          size: 40.0,
                        )
                      ],
                    ),
                  )
                )
              ],
            ),
          )
        ],
      )
    );
  }
}
