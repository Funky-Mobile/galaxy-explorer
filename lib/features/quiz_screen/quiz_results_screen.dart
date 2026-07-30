import 'package:flutter/material.dart';
import 'package:galaxy_explorer/features/quiz_screen/models/question_model.dart';

import '../../core/app_assets.dart';
import '../../shared/app_texts.dart';
import '../../shared/galaxy_background.dart';

class QuizResultsScreen extends StatefulWidget {

  final List<QuestionModel> questions;

  const QuizResultsScreen({super.key, required this.questions});

  @override
  State<QuizResultsScreen> createState() => _QuizResultsScreenState();
}

class _QuizResultsScreenState extends State<QuizResultsScreen> {

  int getCorrectAnswers() {
    int count = 0;
    for (var q in widget.questions) {
      if (q.selectedAnswer == q.correctAnswer) {
        count += 1;
        continue;
      }
    }

    return count;
  }

  @override
  Widget build(BuildContext context) {
    return GalaxyBackground(
        background: AppAssets.quizPageBg,
        body: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [

            Container(),

            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xEECBCBCB).withValues(alpha: .15),
                borderRadius: BorderRadius.circular(30.0)
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 60),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppTexts.bold(
                      text: "Victory",
                      fontSize: 25.0
                    ),

                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 40.0),
                      child: Image.asset(
                        AppAssets.twoStarsRewardIcon,
                        height: 140.0,
                      ),
                    ),

                    Column(
                      children: [
                        AppTexts.regular(
                          text: "${getCorrectAnswers()}/${widget.questions.length} Points",
                          fontSize: 25.0
                        ),

                        ImageIcon(
                          AssetImage(AppAssets.rocketIcon),
                          color: Colors.white,
                          size: 40,
                        )
                      ],
                    )
                  ],
                ),
              ),
            ),

            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    FilledButton(
                        onPressed: () => Navigator.pop(context),
                        style: FilledButton.styleFrom(
                            backgroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20.0)
                            )
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 60.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              AppTexts.medium(
                                text: "Return to Home",
                                fontSize: 22.0,
                                color: Colors.black
                              ),

                              const SizedBox(width: 16.0),
                              ImageIcon(
                                AssetImage(AppAssets.navHomeIcon),
                                color: Colors.black,
                                size: 20.0,
                              )
                            ],
                          ),
                        )
                    ),
                  ],
                ),

                //Todo: Leave a space at the bottom
                const SizedBox(height: 40.0)
              ],
            ),
          ],
        )
    );
  }
}
