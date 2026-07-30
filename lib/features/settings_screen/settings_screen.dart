import 'package:flutter/material.dart';
import 'package:galaxy_explorer/features/profile_settings_screen/profile_edit_screen.dart';
import 'package:galaxy_explorer/shared/galaxy_background.dart';

import '../../core/app_assets.dart';
import '../../shared/app_texts.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    return GalaxyBackground(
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
                    text: "App",
                    fontSize: 18.0
                  ),

                  AppTexts.semiBold(
                    text: "Settings",
                    fontSize: 30.0,
                    height: .8,
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 30.0),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40),
                    decoration: BoxDecoration(
                      color: Color(0xEEC4C4C4).withValues(alpha: .1),
                      borderRadius: BorderRadius.circular(34.0)
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AppTexts.medium(
                          text: "Edit profile",
                          fontSize: 18.0
                        ),

                        Column(
                          children: [
                            SizedBox(
                              height: 120.0,
                              width: 120.0,
                              child: Stack(
                                children: [
                                  Center(
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                                      child: CircleAvatar(
                                        radius: 50,
                                        backgroundColor: Colors.white.withValues(alpha: .14),
                                        child: CircleAvatar(
                                          radius: 45,
                                          backgroundColor: Colors.white.withValues(alpha: .13),
                                          child: CircleAvatar(
                                            radius: 40,
                                            backgroundImage: AssetImage(AppAssets.dummyUserProfile),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),

                                  Positioned(
                                    right: 8,
                                    bottom: 8,
                                    child: IconButton(
                                      onPressed: () => {
                                        ///Todo: Navigate to the profile edit screen
                                        Navigator.of(context).push(MaterialPageRoute(builder: (route) => const ProfileEditScreen()))
                                      },
                                      style: IconButton.styleFrom(
                                          backgroundColor: Colors.white
                                      ),
                                      icon: Center(
                                        child: ImageIcon(
                                          AssetImage(AppAssets.pencilIcon),
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            AppTexts.bold(
                                text: "Bryan Wolf"
                            ),

                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8.0),
                              child: Container(
                                height: 1,
                                width: 40.0,
                                color: const Color(0xEEECECEC).withValues(alpha: .47),
                              ),
                            ),

                            AppTexts.regular(
                                text: "nusetor.setsofia.kojo@gmail.com",
                                fontSize: 14.0
                            )
                          ],
                        )
                      ],
                    ),
                  ),

                  const SizedBox(height: 20.0),
                  Column(
                    children: [
                      _buildTile(icon: AppAssets.adjustIcon, label: "App preferences"),
                      _buildTile(icon: AppAssets.notifIcon, label: "App notifications"),
                      _buildTile(icon: AppAssets.helpIcon, label: "Help and Support"),
                      _buildTile(icon: AppAssets.thumbsUpDownIcon, label: "Give a feedback"),
                      _buildTile(icon: AppAssets.logoutIcon, label: "Logout")
                    ],
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Padding _buildTile({required String icon, required String label}) {

    final bool isLogout = label.toLowerCase() == "logout";

    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Container(
        decoration: BoxDecoration(
            color: isLogout ? Colors.white : Color(0xEEC4C4C4).withValues(alpha: .1),
            borderRadius: BorderRadius.circular(20)
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: ListTile(
            onTap: () {
              ///Todo: Navigate to screen
            },
            leading: ImageIcon(
              AssetImage(icon),
              color: isLogout? Colors.black : Colors.white,
              size: 32,
            ),
            title: AppTexts.medium(
              text: label,
              fontSize: 18.0,
              color: isLogout ? Colors.black : Colors.white
            ),
          ),
        ),
      ),
    );
  }
}
