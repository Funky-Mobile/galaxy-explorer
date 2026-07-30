import 'package:flutter/material.dart';
import 'package:galaxy_explorer/core/app_assets.dart';
import 'package:galaxy_explorer/shared/galaxy_background.dart';

import '../../core/models/card_model.dart';

class PlanetVrScreen extends StatefulWidget {

  final CardModel planet;

  const PlanetVrScreen({super.key, required this.planet});

  @override
  State<PlanetVrScreen> createState() => _PlanetVrScreenState();
}

class _PlanetVrScreenState extends State<PlanetVrScreen> {



  @override
  Widget build(BuildContext context) {
    return GalaxyBackground(
      body: Column(
        children: List.generate(2, (index) {
          return Container(
            width: double.infinity,
            height: 370,
            padding: const EdgeInsets.all(16.0),
            margin: const EdgeInsets.only(top: 50.0),
            decoration: BoxDecoration(
              color: Colors.white,
              image: DecorationImage(
                image: AssetImage(widget.planet.title.toLowerCase() == "earth"
                    ? AppAssets.planetEarth3DImage
                    : AppAssets.planetMars3DImage
                ),
                fit: BoxFit.cover
              ),
              borderRadius: BorderRadius.circular(40.0)
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    IconButton(
                      onPressed: () {
                        ///Todo: Zoom Image
                      },
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.white.withValues(alpha: .15)
                      ),
                      icon: Transform.flip(
                        flipX: true,
                        child: Icon(
                          Icons.zoom_in_outlined,
                          color: Colors.white,
                        ),
                      )
                    ),

                    const SizedBox(width: 10.0),
                    IconButton(
                      onPressed: () {
                        ///Todo: Zoom Image
                      },
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.white.withValues(alpha: .15)
                      ),
                      icon: Transform.flip(
                        flipX: true,
                        child: Icon(
                          Icons.zoom_out,
                          color: Colors.white,
                        ),
                      )
                    )
                  ],
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    IconButton(
                      onPressed: () {
                        ///Todo: Zoom Image
                      },
                      style: IconButton.styleFrom(
                          backgroundColor: Colors.white.withValues(alpha: .15)
                      ),
                      icon: ImageIcon(
                        AssetImage(AppAssets.vrGlasses),
                        color: Colors.white,
                      )
                    ),

                    const SizedBox(width: 10.0),
                    IconButton(
                      onPressed: () {
                        ///Todo: Zoom Image
                      },
                      style: IconButton.styleFrom(
                          backgroundColor: Colors.white.withValues(alpha: .15)
                      ),
                      icon: ImageIcon(
                        AssetImage(AppAssets.muteIcon),
                        color: Colors.white,
                      )
                    ),

                    const SizedBox(width: 10.0),
                    IconButton(
                      onPressed: () {
                        ///Todo: Zoom Image
                      },
                      style: IconButton.styleFrom(
                          backgroundColor: Colors.white.withValues(alpha: .15)
                      ),
                      icon: Transform.flip(
                        flipX: true,
                        child: Icon(
                          Icons.screen_rotation,
                          color: Colors.white,
                        ),
                      )
                    )
                  ],
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
