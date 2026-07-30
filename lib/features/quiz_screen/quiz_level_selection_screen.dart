import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:galaxy_explorer/features/quiz_screen/question_screen.dart';

import '../../core/app_assets.dart';
import '../../shared/app_texts.dart';
import '../../shared/galaxy_background.dart';

class QuizLevelSelectionScreen extends StatefulWidget {
  const QuizLevelSelectionScreen({super.key});

  @override
  State<QuizLevelSelectionScreen> createState() => _QuizLevelSelectionScreenState();
}

class _QuizLevelSelectionScreenState extends State<QuizLevelSelectionScreen> {

  final List<String> _dummyIcons = [
    AppAssets.noStarRewardIcon,
    AppAssets.noStarRewardIcon,
    AppAssets.threeStarsRewardIcon,
    AppAssets.oneStarRewardIcon,
    AppAssets.threeStarsRewardIcon,
    AppAssets.twoStarsRewardIcon,
    AppAssets.lockedQuizIcon,
    AppAssets.lockedQuizIcon
  ];

  @override
  Widget build(BuildContext context) {
    return GalaxyBackground(
      background: AppAssets.quizPageBg,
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
                    text: "Select a",
                    fontSize: 18.0
                  ),
                  AppTexts.semiBold(
                    text: "Level",
                    fontSize: 30.0,
                    height: .8,
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 35.0),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  StaggeredGrid.count(
                    crossAxisCount: 2,
                    crossAxisSpacing: 32.0,
                    children: List.generate(_dummyIcons.length, (index) {
                      final icon = _dummyIcons[index];

                      final bool isLocked = _dummyIcons[index] == AppAssets.lockedQuizIcon;

                      final bool isEndItem = index % 2 != 0;

                      return StaggeredGridTile.extent(
                        crossAxisCellCount: 1,
                        mainAxisExtent: isEndItem ? 230 : 220,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            SizedBox(
                              width: 212.0,
                              child: GestureDetector(
                                onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (route) => QuestionScreen(level: index))),
                                child: Container(
                                  width: 212.0,
                                  padding: const EdgeInsets.all(16.0),
                                  decoration: BoxDecoration(
                                    color: Color(0xEECBCBCB).withValues(alpha: .10),
                                    borderRadius: BorderRadius.circular(35.0),
                                    border: isLocked
                                        ? Border.all(
                                        color: Color(0xEECBCBCB).withValues(alpha: .25),
                                        width: 2
                                    )
                                        : null
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.only(top: 24.0),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        ImageIcon(
                                          AssetImage(icon),
                                          color: Colors.white,
                                          size: 100.0,
                                        ),

                                        const SizedBox(height: 8.0),

                                        if (!isLocked) ...[
                                          AppTexts.bold(
                                            text: "Level $index",
                                            fontSize: 18.0,
                                            color: Color(0xEECBCBCB)
                                          )
                                        ]
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        )
                      );
                    }),
                  ),

                  ///Todo: Leave a space at the bottom
                  const SizedBox(height: 120.0)
                ],
              )
            ),
          ),
        ],
      )
    );
  }
}
