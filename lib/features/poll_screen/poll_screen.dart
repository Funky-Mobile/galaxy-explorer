import 'package:flutter/material.dart';
import 'package:galaxy_explorer/features/quiz_screen/quiz_screen.dart';

import '../../core/app_assets.dart';
import '../../core/models/card_model.dart';
import '../../shared/app_texts.dart';

class PollScreen extends StatefulWidget {
  const PollScreen({super.key});

  @override
  State<PollScreen> createState() => _PollScreenState();
}

class _PollScreenState extends State<PollScreen> {
  bool _showInfoCard = false;

  final List<CardModel> _cards = [
    CardModel(id: 0, imageUrl: AppAssets.vrShowCardBg, label: "Adventurer", title: "Planets", totalTours: 8),
    CardModel(id: 1, imageUrl: AppAssets.vrShowCardBg1, label: "Discover", title: "Galaxies", totalTours: 32),
    CardModel(id: 2, imageUrl: AppAssets.vrShowCardBg2, label: "Pathfinder", title: "Stars", totalTours: 9),
    CardModel(id: 3, imageUrl: AppAssets.vrShowCardBg3, label: "Pioneero", title: "Satellites", totalTours: 23)
  ];

  @override
  void initState() {
    super.initState();

    _showInfoCard = true;
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [

          //Info. card
          if (_showInfoCard) ...[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(32.0),
              decoration: BoxDecoration(
                  color: Color(0xEEFFFFFF).withValues(alpha: .1),
                  borderRadius: BorderRadius.circular(36)
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ImageIcon(
                        AssetImage(AppAssets.playlistIcon),
                        size: 60.0,
                        color: Colors.white,
                      ),

                      IconButton(
                          onPressed: () => setState(() => _showInfoCard = false),
                          icon: Icon(
                            Icons.close,
                            size: 24.0,
                            color: Colors.white,
                          )
                      ),
                    ],
                  ),

                  const SizedBox(height: 10.0),
                  AppTexts.bold(
                      text: "What do you get here?",
                      color: Color(0xEECBCBCB)
                  ),

                  const SizedBox(height: 10.0),
                  AppTexts.regular(
                      text: "Here, you have the power to ask, answer, and voice your thoughts on a wide range of topics. Engage with our community and gain insights through collective wisdom.",
                      color: Color(0xEECBCBCB)
                  )
                ],
              ),
            )
          ],

          Column(
            children: List.generate(_cards.length, (index) {

              final card = _cards[index];

              return Column(
                children: [
                  const SizedBox(height: 30.0),
                  Container(
                    width: double.infinity,
                    height: 120.0,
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
                      padding: const EdgeInsets.all(24.0),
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
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AppTexts.regular(
                                text: "Questioners for"
                              ),

                              AppTexts.semiBold(
                                text: card.title,
                                fontSize: 30.0
                              ),
                            ],
                          ),

                          FilledButton(
                            onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (route) => QuizScreen(prevRoute: "Planets"))),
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
                    ),
                  )
                ],
              );
            }),
          ),

          ///Add space
          const SizedBox(height: 80.0)
        ],
      ),
    );
  }
}
