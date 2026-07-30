import 'package:flutter/material.dart';
import 'package:galaxy_explorer/core/app_assets.dart';
import 'package:galaxy_explorer/features/quiz_screen/quiz_level_selection_screen.dart';
import 'package:galaxy_explorer/shared/galaxy_background.dart';

import '../../shared/app_texts.dart';

class QuizScreen extends StatefulWidget {

  final String prevRoute;

  const QuizScreen({super.key, required this.prevRoute});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  @override
  Widget build(BuildContext context) {
    return GalaxyBackground(
      background: AppAssets.quizPageBg,
      body: Column(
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
                    text: "Questions",
                    fontSize: 18.0
                  ),
                  Row(
                    children: [
                      AppTexts.semiBold(
                        text: "From ",
                        fontSize: 30.0,
                        height: .8,
                      ),

                      AppTexts.regular(
                        text: widget.prevRoute,
                        fontSize: 30.0,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),

          Column(
            children: [
              Container(
                width: 380,
                padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 60),
                decoration: BoxDecoration(
                  color: Color(0xEECBCBCB).withValues(alpha: .10),
                  borderRadius: BorderRadius.circular(30.0)
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ImageIcon(
                      AssetImage(AppAssets.activeNavTrophyIcon),
                      color: Colors.white,
                      size: 100.0,
                    ),

                    AppTexts.bold(
                      text: "Let's Play!",
                      fontSize: 30.0,
                      color: Color(0xEECBCBCB)
                    ),

                    const SizedBox(height: 20.0),
                    AppTexts.semiBold(
                      text: "Play now and level up",
                      fontSize: 18.0,
                      color: Color(0xEECBCBCB)
                    ),

                    const SizedBox(height: 20.0),
                    AppTexts.regular(
                      text: "Test your planetary knowledge and challenge your intellect with our captivating quizzes. ",
                      color: Color(0xEECBCBCB),
                      align: TextAlign.center
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 50.0),
              Row(
                children: [
                  Expanded(
                    child: FilledButton(
                        onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (route) => QuizLevelSelectionScreen())),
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
                                text: "Start Play Now",
                                fontSize: 22.0,
                                color: Colors.black
                              ),

                              const SizedBox(width: 16.0),
                              ImageIcon(
                                AssetImage(AppAssets.arrowForwardIcon),
                                color: Colors.black,
                                size: 20.0,
                              )
                            ],
                          ),
                        )
                    ),
                  ),
                ],
              )
            ],
          ),

          ///Todo: Leave a space at the bottom
          const SizedBox(height: 120.0)
        ],
      )
    );
  }
}
