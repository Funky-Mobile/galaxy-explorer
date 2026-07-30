import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:galaxy_explorer/core/models/card_model.dart';
import 'package:galaxy_explorer/core/providers/current_page_index_provider.dart';

import '../../core/app_assets.dart';
import '../../shared/app_texts.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {


  final List<CardModel> _cards = [
    CardModel(id: 0, imageUrl: AppAssets.adventureCardBg, label: "Adventure", title: "VR", subtitle: " Shows"),
    CardModel(id: 1, imageUrl: AppAssets.insightsCardBg, label: "Insightful", title: "QA", subtitle: " Polls"),
    CardModel(id: 2, imageUrl: AppAssets.leaderboardCardBg, label: "Cheering", title: "Leader", subtitle: "board")
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          SearchBar(
            onTap: () => {
              ///Todo: Do nothing
            },
            onTapOutside: (event) => FocusScope.of(context).unfocus(),
            hintText: "Search your favorite place...",
            hintStyle: WidgetStatePropertyAll(TextStyle(
                color: Color(0xEECBCBCB)
            )),
            trailing: [
              IconButton(
                onPressed: () => {
                  ///Todo: Search for place
                },
                icon: Icon(
                  CupertinoIcons.search
                )
              )
            ],
            backgroundColor: WidgetStatePropertyAll(Color(0xEECBCBCB).withValues(alpha: .15)),
            shape: WidgetStatePropertyAll(RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.0)
            )),
          ),

          const SizedBox(height: 30.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppTexts.semiBold(
                    text: "Top picks",
                    fontSize: 24.0
                  ),
                  Row(
                    children: [
                      AppTexts.medium(
                        text: "Let's explore our programs",
                        fontSize: 16.0
                      ),
                    ],
                  ),
                ],
              ),

              IconButton(
                onPressed: () => {
                  ///Todo:
                },
                icon: ImageIcon(
                  AssetImage(AppAssets.notificationIcon),
                  size: 40.0,
                  color: Colors.white,
                )
              ),
            ],
          ),

          Column(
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

                                        AppTexts.regular(
                                          text: card.subtitle ?? '',
                                          fontSize: 30.0,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),

                                FilledButton(
                                    onPressed: () {
                                      ref.read(currentPageIndexProvider.notifier).state = index+1;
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

          ///Add space
          const SizedBox(height: 80.0)
        ],
      ),
    );
  }
}