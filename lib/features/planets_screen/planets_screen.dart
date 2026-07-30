import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:galaxy_explorer/core/app_assets.dart';
import 'package:galaxy_explorer/core/models/card_model.dart';
import 'package:galaxy_explorer/features/planets_screen/planet_details_screen.dart';
import 'package:galaxy_explorer/shared/galaxy_background.dart';

import '../../shared/app_texts.dart';

class PlanetsScreen extends StatefulWidget {

  final CardModel cardModel;

  const PlanetsScreen({super.key, required this.cardModel});

  @override
  State<PlanetsScreen> createState() => _PlanetsScreenState();
}

class _PlanetsScreenState extends State<PlanetsScreen> {

  final List<CardModel> _cards = [
    CardModel(id: 0, imageUrl: AppAssets.planetEarth, label: "Our Home", title: "Earth",  subtitle: AppAssets.planetEarthScreenBg, totalTours: 8),
    CardModel(id: 1, imageUrl: AppAssets.planetMars, label: "Red Land", title: "Mars", subtitle: AppAssets.planetMarsScreenBg, totalTours: 32),
    CardModel(id: 2, imageUrl: AppAssets.planetSaturn, label: "Beautiful Planet", title: "Saturn", totalTours: 9),
    CardModel(id: 3, imageUrl: AppAssets.planetJupiter, label: "Giant Planet", title: "Jupiter", totalTours: 23)
  ];

  @override
  Widget build(BuildContext context) {
    return GalaxyBackground(
      background: AppAssets.planetsScreenBg,
      body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                        text: widget.cardModel.label,
                        fontSize: 18.0
                      ),
                      Row(
                        children: [
                          AppTexts.semiBold(
                            text: "VR ",
                            fontSize: 30.0,
                            height: .8,
                          ),

                          AppTexts.regular(
                            text: widget.cardModel.title,
                            fontSize: 30.0,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),

              Row(
                children: [
                  IconButton(
                    onPressed: () => {
                      ///Todo:
                    },
                    icon: Icon(
                      CupertinoIcons.search,
                      size: 40.0,
                      color: Colors.white,
                    )
                  ),
                ],
              )
            ],
          ),

          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.only(top: 40.0),
                child: Column(
                  children: List.generate(_cards.length, (index) {

                    final card = _cards[index];

                    return Column(
                      children: [
                        const SizedBox(height: 30.0),
                        Container(
                          width: double.infinity,
                          height: 190.0,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20.0),
                              image: DecorationImage(
                                  image: AssetImage(card.imageUrl),
                                  fit: BoxFit.cover
                              )
                          ),
                          child: Container(
                            height: double.infinity,
                            width: double.infinity,
                            decoration: BoxDecoration(
                                gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Colors.black.withValues(alpha: 0),
                                      Colors.black.withValues(alpha: .9)
                                    ]
                                ),
                                borderRadius: BorderRadius.circular(20.0)
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(24.0),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          AppTexts.regular(
                                              text: card.label
                                          ),

                                          Row(
                                            children: [
                                              AppTexts.semiBold(
                                                  text: card.title,
                                                  fontSize: 30.0,
                                                  height: .8
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),

                                      FilledButton(
                                        onPressed: () {
                                          ///Todo: Navigate to the planet details
                                          Navigator.of(context).push(MaterialPageRoute(builder: (route) => PlanetDetailsScreen(planet: card)));
                                        },
                                        style: FilledButton.styleFrom(
                                            backgroundColor: Colors.white.withValues(alpha: .3),
                                            shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(16.0)
                                            )
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(vertical: 20.0),
                                          child: ImageIcon(
                                            AssetImage(AppAssets.arrowForwardIcon),
                                            color: Colors.white,
                                            size: 16.0,
                                          ),
                                        )
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                        )
                      ],
                    );
                  }),
                ),
              ),
            ),
          ),

          ///Add space
          const SizedBox(height: 80.0)
        ],
      )
    );
  }
}
