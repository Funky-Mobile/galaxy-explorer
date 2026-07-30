import 'package:flutter/material.dart';
import 'package:galaxy_explorer/features/quiz_screen/models/question_model.dart';
import 'package:galaxy_explorer/features/quiz_screen/quiz_results_screen.dart';

import '../../core/app_assets.dart';
import '../../shared/app_texts.dart';
import '../../shared/galaxy_background.dart';

class FinalAnswersScreen extends StatefulWidget {

  final int level;
  final List<QuestionModel> questions;

  const FinalAnswersScreen({super.key, required this.level, required this.questions});

  @override
  State<FinalAnswersScreen> createState() => _FinalAnswersScreenState();
}

class _FinalAnswersScreenState extends State<FinalAnswersScreen> {

  @override
  Widget build(BuildContext context) {
    return GalaxyBackground(
        background: AppAssets.quizPageBg,
        body: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      AppTexts.semiBold(
                        text: "Q",
                        fontSize: 25.0,
                        height: .8,
                      ),
                      AppTexts.semiBold(
                        text: "&",
                        fontSize: 15.0,
                        height: .8,
                      ),
                      AppTexts.semiBold(
                        text: "A",
                        fontSize: 25.0,
                        height: .8,
                      ),
                      AppTexts.semiBold(
                        text: " Level ${widget.level}",
                        fontSize: 25.0,
                        height: .8,
                      ),
                    ],
                  ),
                ),

                IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(
                      Icons.close,
                      size: 40.0,
                      color: Colors.white,
                    )
                ),
              ],
            ),

            const SizedBox(height: 32.0),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: List.generate(widget.questions.length, (index) {

                    final QuestionModel question = widget.questions[index];

                    final isCorrect = question.selectedAnswer == question.correctAnswer;

                    return Container(
                      margin: const EdgeInsets.only(bottom: 10.0),
                      decoration: BoxDecoration(
                          color: isCorrect
                              ? Color(0xEECBCBCB).withValues(alpha: .15)
                              : Color(0xEEFF7171).withValues(alpha: .8),
                          borderRadius: BorderRadius.circular(20.0)
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ListTile(
                          leading: AppTexts.semiBold(
                            text: "${index+=1}.",
                            fontSize: 20.0,
                            color: isCorrect ? Colors.white : Colors.black
                          ),
                          title: AppTexts.semiBold(
                            text: "Question ${index+=1}.",
                            fontSize: 20.0,
                            height: .8,
                            color: isCorrect ? Colors.white : Colors.black
                          ),
                          trailing: isCorrect
                              ? Icon(
                              Icons.check,
                              color: Colors.white
                          )
                              : ImageIcon(AssetImage(AppAssets.sadFaceIcon), color: Colors.black)
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ),

            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    FilledButton(
                        onPressed: () {
                          Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (route) => QuizResultsScreen(questions: widget.questions)));
                        },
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
                                  text: "Marks",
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
