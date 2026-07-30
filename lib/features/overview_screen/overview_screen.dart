import 'package:flutter/material.dart';
import 'package:galaxy_explorer/features/auth_screen/auth_option_screen.dart';
import 'package:galaxy_explorer/features/overview_screen/onboarding_screens/onboarding_screen_2.dart';
import 'package:galaxy_explorer/features/overview_screen/onboarding_screens/onboarding_screen_3.dart';
import 'package:galaxy_explorer/features/overview_screen/onboarding_screens/onboarding_screen_4.dart';
import 'package:galaxy_explorer/features/overview_screen/onboarding_screens/onboarding_screen_5.dart';
import 'package:galaxy_explorer/features/overview_screen/widgets/onboarding_mini_buttons.dart';

import '../../core/app_assets.dart';
import '../../shared/app_texts.dart';
import 'onboarding_screens/onboarding_screen_1.dart';

class OverviewScreen extends StatefulWidget {
  const OverviewScreen({super.key});

  @override
  State<OverviewScreen> createState() => _OverviewScreenState();
}

class _OverviewScreenState extends State<OverviewScreen> {

  final PageController _pageController = PageController();

  int _currentPageIndex = 0;

  void _navigateToPage(int index) {
    setState(() {
      _currentPageIndex = index;
    });

    _pageController.jumpToPage(
      _currentPageIndex,
      // duration: Duration(milliseconds: 300),
      // curve: Curves.easeInOut
    );
  }

  final List<Widget> _pages = [
    OnboardingScreen1(),
    OnboardingScreen2(),
    OnboardingScreen3(),
    OnboardingScreen4(),
    OnboardingScreen5()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: PageView(
              controller: _pageController,
              onPageChanged: (val) {
                setState(() {
                  _currentPageIndex = val;
                });
              },
              children: _pages,
            ),
          ),

          if (_currentPageIndex == 0)...[
            Positioned(
              right: 24.0,
              child: SafeArea(
                child: IntrinsicWidth(
                  child: FilledButton(
                      onPressed: () => _navigateToPage(4),
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.white.withValues(alpha: .3),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          AppTexts.medium(
                              text: "Skip",
                              fontSize: 16.0
                          ),

                          const SizedBox(width: 8.0),
                          ImageIcon(
                            AssetImage(AppAssets.arrowForwardIcon),
                            color: Colors.white,
                            size: 16.0,
                          )
                        ],
                      )
                  ),
                ),
              ),
            ),
          ],
          
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 80.0),
              child: _currentPageIndex != 4
                  ? Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  Row(
                    children: [
                      if (_currentPageIndex == 0 || _currentPageIndex == 1)...[
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 40.0),
                          child: SizedBox(
                            width: 14.0,
                            height: 14.0,
                          ),
                        )
                      ],

                      if (_currentPageIndex == 0)...[
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 0.0),
                          child: SizedBox(
                            width: 22.0,
                            height: 22.0,
                          ),
                        )
                      ],
                    ],
                  ),

                  if (_currentPageIndex >= 2)...[
                    OnboardingMiniButton(
                      pageIndex: 0,
                      size: 14.0,
                      onTap: () => _navigateToPage(0),
                    ),
                  ],

                  if (_currentPageIndex >= 1)...[
                    OnboardingMiniButton(
                      pageIndex: 1,
                      size: 22.0,
                      onTap: () => _navigateToPage(1),
                    ),
                  ],

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40.0),
                    child: AnimatedContainer(
                      duration: Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                      child: IconButton(
                          onPressed: () {
                            if (_currentPageIndex < 4) {
                              setState(() {
                                _currentPageIndex += 1;
                              });

                              _pageController.animateToPage(
                                  _currentPageIndex,
                                  duration: Duration(milliseconds: 300),
                                  curve: Curves.easeInOut
                              );
                            }
                          },
                          style: IconButton.styleFrom(
                              backgroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(100.0)
                              )
                          ),
                          icon: Padding(
                            padding: const EdgeInsets.all(32.0),
                            child: ImageIcon(
                              AssetImage(AppAssets.arrowForwardIcon),
                              color: Colors.black,
                              size: 16.0,
                            ),
                          )
                      ),
                    ),
                  ),

                  OnboardingMiniButton(
                    pageIndex: 3,
                    size: 22.0,
                    onTap: () => _navigateToPage(3),
                  ),

                  if (_currentPageIndex != 4) ...[
                    OnboardingMiniButton(
                      pageIndex: 4,
                      size: 14.0,
                      onTap: () => _navigateToPage(4),
                    ),
                  ],

                  if (_currentPageIndex == 4)...[
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40.0),
                      child: SizedBox(
                        width: 14.0,
                        height: 14.0,
                      ),
                    )
                  ]
                ],
              )
                  : Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: FilledButton(
                    onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (route) => const AuthOptionScreen())),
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
                              text: "Get Started",
                              fontSize: 16.0,
                              color: Colors.black
                          ),

                          const SizedBox(width: 8.0),
                          ImageIcon(
                            AssetImage(AppAssets.arrowForwardIcon),
                            color: Colors.black,
                            size: 16.0,
                          )
                        ],
                      ),
                    )
                                  ),
                  )
            ),
          )
        ],
      ),
    );
  }
}
