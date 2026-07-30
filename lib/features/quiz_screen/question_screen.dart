import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:galaxy_explorer/features/quiz_screen/final_answers_screen.dart';
import 'package:galaxy_explorer/features/quiz_screen/models/question_model.dart';

import '../../core/app_assets.dart';
import '../../shared/app_texts.dart';
import '../../shared/galaxy_background.dart';

class QuestionScreen extends StatefulWidget {

  final int level;

  const QuestionScreen({super.key, required this.level});

  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> {

  final PageController _pageController = PageController();

  int _currentPageIndex = 0;

  List<QuestionModel> astronomyQuestions = [
    QuestionModel(
        id: 1,
        question: "Which planet is known as the Red Planet?",
        answers: [
          AnswerModel(id: 0, answer: "Mercury", isCorrect: false),
          AnswerModel(id: 1, answer: "Mars", isCorrect: true),
          AnswerModel(id: 2, answer: "Jupiter", isCorrect: false),
          AnswerModel(id: 3, answer: "Neptune", isCorrect: false),
        ],
        correctAnswer: 1
    ),
    QuestionModel(
        id: 2,
        question: "What is the hottest planet in our solar system?",
        answers: [
          AnswerModel(id: 0, answer: "Venus", isCorrect: true),
          AnswerModel(id: 1, answer: "Mercury", isCorrect: false),
          AnswerModel(id: 2, answer: "Mars", isCorrect: false),
          AnswerModel(id: 3, answer: "Jupiter", isCorrect: false),
        ],
        correctAnswer: 0
    ),
    QuestionModel(
        id: 3,
        question: "Which galaxy is home to our Solar System?",
        answers: [
          AnswerModel(id: 0, answer: "Andromeda", isCorrect: false),
          AnswerModel(id: 1, answer: "Milky Way", isCorrect: true),
          AnswerModel(id: 2, answer: "Triangulum", isCorrect: false),
          AnswerModel(id: 3, answer: "Sombrero", isCorrect: false),
        ],
        correctAnswer: 1
    ),
    QuestionModel(
        id: 4,
        question: "How many planets are in our solar system?",
        answers: [
          AnswerModel(id: 0, answer: "7", isCorrect: false),
          AnswerModel(id: 1, answer: "8", isCorrect: true),
          AnswerModel(id: 2, answer: "9", isCorrect: false),
          AnswerModel(id: 3, answer: "10", isCorrect: false),
        ],
        correctAnswer: 1
    ),
    QuestionModel(
        id: 5,
        question: "What is the approximate age of the universe in billions of years?",
        answers: [
          AnswerModel(id: 0, answer: "4.5", isCorrect: false),
          AnswerModel(id: 1, answer: "9.3", isCorrect: false),
          AnswerModel(id: 2, answer: "13.8", isCorrect: true),
          AnswerModel(id: 3, answer: "20.1", isCorrect: false),
        ],
        correctAnswer: 2
    ),
    // QuestionModel(
    //     id: 6,
    //     question: "Which planet is famous for its large, prominent ring system?",
    //     answers: [
    //       AnswerModel(id: 0, answer: "Uranus", isCorrect: false),
    //       AnswerModel(id: 1, answer: "Neptune", isCorrect: false),
    //       AnswerModel(id: 2, answer: "Saturn", isCorrect: true),
    //       AnswerModel(id: 3, answer: "Jupiter", isCorrect: false),
    //     ],
    //     correctAnswer: 2
    // ),
    // QuestionModel(
    //     id: 7,
    //     question: "What force keeps the planets in orbit around the Sun?",
    //     answers: [
    //       AnswerModel(id: 0, answer: "Gravity", isCorrect: true),
    //       AnswerModel(id: 1, answer: "Magnetism", isCorrect: false),
    //       AnswerModel(id: 2, answer: "Centrifugal force", isCorrect: false),
    //       AnswerModel(id: 3, answer: "Friction", isCorrect: false),
    //     ],
    //     correctAnswer: 0
    // ),
    // QuestionModel(
    //     id: 8,
    //     question: "What is the name of the largest moon of Saturn?",
    //     answers: [
    //       AnswerModel(id: 0, answer: "Europa", isCorrect: false),
    //       AnswerModel(id: 1, answer: "Ganymede", isCorrect: false),
    //       AnswerModel(id: 2, answer: "Titan", isCorrect: true),
    //       AnswerModel(id: 3, answer: "Io", isCorrect: false),
    //     ],
    //     correctAnswer: 2
    // ),
    // QuestionModel(
    //     id: 9,
    //     question: "Which type of celestial object is a 'failed star' that is too small to sustain nuclear fusion?",
    //     answers: [
    //       AnswerModel(id: 0, answer: "White Dwarf", isCorrect: false),
    //       AnswerModel(id: 1, answer: "Brown Dwarf", isCorrect: true),
    //       AnswerModel(id: 2, answer: "Red Giant", isCorrect: false),
    //       AnswerModel(id: 3, answer: "Neutron Star", isCorrect: false),
    //     ],
    //     correctAnswer: 1
    // ),
    // QuestionModel(
    //     id: 10,
    //     question: "What is the boundary surrounding a black hole from which nothing can escape?",
    //     answers: [
    //       AnswerModel(id: 0, answer: "Event Horizon", isCorrect: true),
    //       AnswerModel(id: 1, answer: "Singularity", isCorrect: false),
    //       AnswerModel(id: 2, answer: "Accretion Disk", isCorrect: false),
    //       AnswerModel(id: 3, answer: "Oort Cloud", isCorrect: false),
    //     ],
    //     correctAnswer: 0
    // ),
    // QuestionModel(
    //     id: 11,
    //     question: "Which space telescope was launched in December 2021 to succeed the Hubble Space Telescope?",
    //     answers: [
    //       AnswerModel(id: 0, answer: "Kepler", isCorrect: false),
    //       AnswerModel(id: 1, answer: "Chandra", isCorrect: false),
    //       AnswerModel(id: 2, answer: "James Webb", isCorrect: true),
    //       AnswerModel(id: 3, answer: "Nancy Grace Roman", isCorrect: false),
    //     ],
    //     correctAnswer: 2
    // ),
    // QuestionModel(
    //     id: 12,
    //     question: "What is the primary gas that makes up the Sun?",
    //     answers: [
    //       AnswerModel(id: 0, answer: "Helium", isCorrect: false),
    //       AnswerModel(id: 1, answer: "Oxygen", isCorrect: false),
    //       AnswerModel(id: 2, answer: "Hydrogen", isCorrect: true),
    //       AnswerModel(id: 3, answer: "Nitrogen", isCorrect: false),
    //     ],
    //     correctAnswer: 2
    // ),
    // QuestionModel(
    //     id: 13,
    //     question: "In which year was Pluto reclassified from a planet to a dwarf planet?",
    //     answers: [
    //       AnswerModel(id: 0, answer: "2001", isCorrect: false),
    //       AnswerModel(id: 1, answer: "2004", isCorrect: false),
    //       AnswerModel(id: 2, answer: "2006", isCorrect: true),
    //       AnswerModel(id: 3, answer: "2010", isCorrect: false),
    //     ],
    //     correctAnswer: 2
    // ),
  ];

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
            child: PageView(
              controller: _pageController,
              onPageChanged: (val) {
                setState(() {
                  _currentPageIndex = val;
                });
              },
              physics: const NeverScrollableScrollPhysics(),
              children: List.generate(astronomyQuestions.length, (index) {

                final QuestionModel question = astronomyQuestions[index];

                return SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppTexts.regular(
                        text: "Question ${index+=1}",
                        color: Color(0xEECBCBCB),
                        fontSize: 14.0
                      ),

                      AppTexts.bold(
                        text: question.question,
                        color: Colors.white,
                        fontSize: 30.0
                      ),

                      const SizedBox(height: 28.0),
                      Column(
                        children: List.generate(question.answers.length, (index) {

                          final answer = question.answers[index];

                          final isSelected = question.selectedAnswer == index;

                          return Container(
                            margin: const EdgeInsets.only(bottom: 10.0),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? Color(0xEECBCBCB).withValues(alpha: .8)
                                  : Color(0xEECBCBCB).withValues(alpha: .15),
                              borderRadius: BorderRadius.circular(20.0)
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: ListTile(
                                onTap: () {
                                  setState(() {
                                    question.selectedAnswer = index-=1;
                                  });

                                  log("SELECTED ANSWER: ${question.selectedAnswer}");
                                },
                                leading: AppTexts.semiBold(
                                  text: "${index+=1}.",
                                  fontSize: 20.0,
                                  color: isSelected ? Colors.black : Colors.white,
                                ),
                                title: AppTexts.semiBold(
                                  text: answer.answer,
                                  fontSize: 20.0,
                                  height: .8,
                                  color: isSelected ? Colors.black : Colors.white,
                                ),
                                trailing: Container(
                                  width: 24.0,
                                  height: 24.0,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: isSelected ? Colors.black : Colors.white,
                                      width: 2
                                    ),
                                    shape: BoxShape.circle
                                  ),
                                  child: Container(
                                    width: 16.0,
                                    height: 16.0,
                                    margin: EdgeInsets.all(2.0),
                                    decoration: BoxDecoration(
                                      color: isSelected ? Colors.black : null,
                                      border: Border.all(
                                          color: isSelected ? Colors.black : Colors.white,
                                          width: 2
                                      ),
                                      shape: BoxShape.circle
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        }),
                      )
                    ],
                  ),
                );
              }),
            ),
          ),

          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FilledButton(
                      onPressed: () {
                        ///Todo: Go To Next Question
                        if (_currentPageIndex >= astronomyQuestions.length) {
                          Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (route) => FinalAnswersScreen(level: widget.level, questions: astronomyQuestions)));
                          return;
                        }

                        setState(() {
                          _currentPageIndex += 1;
                        });

                        _pageController.animateToPage(
                          _currentPageIndex,
                          duration: Duration(milliseconds: 300),
                          curve: Curves.easeOut
                        );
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
                                text: "Next",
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
