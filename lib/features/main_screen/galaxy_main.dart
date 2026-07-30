import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:galaxy_explorer/core/app_assets.dart';
import 'package:galaxy_explorer/core/providers/current_page_index_provider.dart';
import 'package:galaxy_explorer/features/home_screen/home_screen.dart';
import 'package:galaxy_explorer/features/leaderboard_screen/leaderboard_screen.dart';
import 'package:galaxy_explorer/features/notifications_screen/notifications_screen.dart';
import 'package:galaxy_explorer/features/poll_screen/poll_screen.dart';
import 'package:galaxy_explorer/features/vr_shows_screen/vr_shows_screen.dart';
import 'package:galaxy_explorer/shared/app_texts.dart';
import 'package:galaxy_explorer/shared/galaxy_background.dart';

import '../settings_screen/settings_screen.dart';

class GalaxyMain extends ConsumerStatefulWidget {
  const GalaxyMain({super.key});

  @override
  ConsumerState<GalaxyMain> createState() => _GalaxyMainState();
}

class _GalaxyMainState extends ConsumerState<GalaxyMain> {

  final PageController _pageController = PageController();

  final List<Widget> _pages = [
    HomeScreen(),
    VrShowsScreen(),
    PollScreen(),
    LeaderboardScreen()
  ];

  @override
  Widget build(BuildContext context) {

    ref.listen(currentPageIndexProvider, (prev, next) {
      _pageController.jumpToPage(next);
    });

    final currentIndex = ref.watch(currentPageIndexProvider);

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: GalaxyBackground(
              background: AppAssets.homeScreenBg,
              body: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [

                      if (currentIndex == 0) ...[
                        _buildSalutation(label: "Welcome onboard,", title: "Space Voyager!", showNotificationIcon: false)
                      ],

                      if (currentIndex == 1) ...[
                        _buildSalutation(label: "Let's dive in", title: "!",  subtitle: " Shows", showNotificationIcon: true)
                      ],

                      if (currentIndex == 2) ...[
                        _buildSalutation(label: "Let's answer", title: "QA",  subtitle: " Polls", showNotificationIcon: true)
                      ],

                      if (currentIndex == 3) ...[
                        _buildSalutation(label: "Top Performers", title: "Leader",  subtitle: "board", showNotificationIcon: true)
                      ],
                    ],
                  ),
                  const SizedBox(height: 24.0),

                  Expanded(
                    child: PageView(
                      controller: _pageController,
                      onPageChanged: (val) {
                        ref.read(currentPageIndexProvider.notifier).state = val;
                        // setState(() {});
                      },
                      children: _pages,
                    ),
                  ),
                ],
              )
            )
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (val) {

          ref.read(currentPageIndexProvider.notifier).state = val;

          // setState(() => currentIndex = val);

          _pageController.jumpToPage(val);
        },
        backgroundColor: const Color(0xEE141414),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white.withValues(alpha: .5),
        iconSize: 32.0,
        items: <BottomNavigationBarItem>[
          _buildBottomVanBarItem(icon: AppAssets.navHomeIcon, activeIcon: AppAssets.activeNaHomeIcon),
          _buildBottomVanBarItem(icon: AppAssets.navVrIcon, activeIcon: AppAssets.activeNavVrIcon),
          _buildBottomVanBarItem(icon: AppAssets.navPlaylistIcon, activeIcon: AppAssets.activeNavPlaylistIcon),
          _buildBottomVanBarItem(icon: AppAssets.navTrophyIcon, activeIcon: AppAssets.activeNavTrophyIcon)
        ],
      ),
    );
  }

  Widget _buildSalutation({required String label, required String title, String? subtitle, required bool showNotificationIcon}) {
    return Expanded(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppTexts.medium(
                text: label,
                fontSize: 18.0
              ),
              Row(
                children: [
                  AppTexts.semiBold(
                    text: title,
                    fontSize: 30.0,
                    height: .8
                  ),

                  if (subtitle != null) ...[
                    AppTexts.regular(
                      text: subtitle,
                      fontSize: 30.0,
                    ),
                  ]
                ],
              ),
            ],
          ),

          Row(
            children: [
              if (showNotificationIcon) ...[
                IconButton(
                  onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (route) => const NotificationsScreen())),
                  icon: ImageIcon(
                    AssetImage(AppAssets.notificationIcon),
                    size: 40.0,
                    color: Colors.white,
                  )
                ),
              ],

              GestureDetector(
                onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (route) => const SettingsScreen())),
                child: CircleAvatar(
                  radius: 32.0,
                  backgroundColor: Colors.white.withValues(alpha: .16),
                  child: CircleAvatar(
                    radius: 28,
                    backgroundColor: Colors.white.withValues(alpha: .14),
                    child: CircleAvatar(
                      radius: 24.0,
                      backgroundImage: AssetImage(AppAssets.dummyUserProfile),
                    ),
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  BottomNavigationBarItem _buildBottomVanBarItem({required String icon, required String activeIcon}) {
    return BottomNavigationBarItem(
      icon: ImageIcon(AssetImage(icon)),
      activeIcon: Container(
        margin: EdgeInsets.symmetric(vertical: 16.0),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: .2),
          borderRadius: BorderRadius.circular(16.0)
        ),
        padding: const EdgeInsets.all(16.0),
        child: ImageIcon(AssetImage(activeIcon)),
      ),
      label: ""
    );
  }
}
