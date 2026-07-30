import 'package:flutter/material.dart';
import 'package:galaxy_explorer/core/app_assets.dart';
import 'package:galaxy_explorer/shared/app_texts.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24.0),
              decoration: BoxDecoration(
                color: Color(0xEEC4C4C4).withValues(alpha: .1),
                borderRadius: BorderRadius.circular(34.0)
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppTexts.bold(
                    text: "Top Space Voyager",
                    fontSize: 22.0
                  ),

                  const SizedBox(height: 20.0),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      _buildRank(username: "Elorm", userProfileUrl: AppAssets.onboarding5, rank: 2, points: 156),
                      _buildRank(username: "Setsofia", userProfileUrl: AppAssets.launchScreenBg, rank: 1, points: 235),
                      _buildRank(username: "Mawuli", userProfileUrl: AppAssets.onboarding3, rank: 3, points: 116),
                    ],
                  )
                ],
              ),
            ),

            const SizedBox(height: 30.0),
            Column(
              children: List.generate(8, (index) {

                final points = (index+=1) * 5;

                final bool isYou = index == 4;

                return Padding(
                  padding: const EdgeInsets.only(bottom: 16.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: isYou ? Colors.white : Color(0xEEC4C4C4).withValues(alpha: .1),
                      borderRadius: BorderRadius.circular(20.0)
                    ),
                    child: ListTile(
                      leading: AppTexts.bold(
                        text: "$index",
                        color: isYou ? Colors.black : null
                      ),
                      title: Row(
                        children: [
                          CircleAvatar(
                            radius: 32.0,
                            backgroundImage: AssetImage(AppAssets.dummyUserProfile),
                          ),

                          const SizedBox(width: 12.0),
                          AppTexts.bold(
                            text: "Tamara Schmidt",
                            color: isYou ? Colors.black : null
                          )
                        ],
                      ),
                      trailing: AppTexts.regular(
                        text: points.toStringAsFixed(2),
                        color: isYou ? Colors.black : null
                      ),
                      horizontalTitleGap: 0,
                    ),
                  ),
                );
              }),
            ),

            ///Leave a space at the bottom
            const SizedBox(height: 40.0)
          ],
        ),
      ),
    );
  }

  Column _buildRank({required String username, required String userProfileUrl, required int rank, required int points}) {

    final bool isFirst = rank == 1;

    return Column(
      children: [
        SizedBox(
          height: isFirst ? 120.0 : 90,
          width: isFirst ? 120.0 : 90,
          child: Stack(
            children: [
              Center(
                child: CircleAvatar(
                  radius: isFirst ? 50 : 40,
                  backgroundColor: Colors.white.withValues(alpha: .14),
                  child: Container(
                    width: double.infinity,
                    margin: EdgeInsets.symmetric(horizontal: isFirst ? 5.0 : 4),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: .13),
                      borderRadius: BorderRadius.circular(100)
                    ),
                    child: CircleAvatar(
                      radius: isFirst ? 40 : 32,
                      backgroundImage: AssetImage(userProfileUrl),
                    ),
                  ),
                ),
              ),

              if (isFirst) ...[
                Align(
                  alignment: Alignment.topCenter,
                  child: ImageIcon(
                    AssetImage(AppAssets.crownIcon),
                    color: Colors.yellow,
                    size: 40,
                  ),
                ),
              ],

              Align(
                alignment: Alignment.bottomCenter,
                child: CircleAvatar(
                  radius: isFirst ? null : 16.0,
                  backgroundColor: Colors.white,
                  child: Center(
                    child: AppTexts.bold(
                      text: "$rank",
                      color: Colors.black
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        AppTexts.bold(
          text: username
        ),

        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Container(
            height: 1,
            width: 40.0,
            color: const Color(0xEEECECEC).withValues(alpha: .47),
          ),
        ),

        Row(
          children: [
            ImageIcon(
              AssetImage(AppAssets.rocketIcon),
              color: Colors.white,
              size: 24.0,
            ),

            AppTexts.regular(
              text: "$points pts"
            )
          ],
        )
      ],
    );
  }
}
