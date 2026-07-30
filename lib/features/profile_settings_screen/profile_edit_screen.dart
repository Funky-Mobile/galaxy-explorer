import 'package:flutter/material.dart';
import 'package:galaxy_explorer/shared/galaxy_background.dart';

import '../../core/app_assets.dart';
import '../../shared/app_texts.dart';

class ProfileEditScreen extends StatefulWidget {
  const ProfileEditScreen({super.key});

  @override
  State<ProfileEditScreen> createState() => _ProfileEditScreenState();
}

class _ProfileEditScreenState extends State<ProfileEditScreen> {
  @override
  Widget build(BuildContext context) {
    return GalaxyBackground(
      body: Column(
        children: [
          //Appbar section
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
          SingleChildScrollView(
            child: Column(
              children: [
                // Profile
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
                            ///Todo: Change profile image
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

                const SizedBox(height: 14.0),
                _buildTextFormField(hint: "username"),
                _buildTextFormField(hint: "*********"),
                _buildTextFormField(hint: "email")
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextFormField({required String hint}) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextFormField(
        onTapOutside: (event) => FocusScope.of(context).unfocus(),
        style: TextStyle(
            color: Colors.white,
            fontSize: 20.0,
            fontWeight: FontWeight.w600
        ),
        decoration: InputDecoration(
          filled: true,
          fillColor: const Color(0xEEC4C4C4).withValues(alpha: .1),
          hint: AppTexts.medium(
              text: hint,
              fontSize: 12.0
          ),
          contentPadding: const EdgeInsets.all(16.0),
          border: InputBorder.none,
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20.0)
          ),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20.0)
          ),
          suffixIcon: Padding(
            padding: const EdgeInsets.all(8.0),
            child: IconButton(
                onPressed: () {
                  ///Todo: Focus filled
                },
                icon: ImageIcon(
                  AssetImage(AppAssets.pencilIcon),
                  color: Colors.white,
                )
            ),
          ),
        ),
      ),
    );
  }
}
