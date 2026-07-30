import 'package:flutter/material.dart';
import 'package:galaxy_explorer/core/app_assets.dart';
import 'package:galaxy_explorer/shared/galaxy_background.dart';

import '../../shared/app_texts.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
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
                    text: "Notifications",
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
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24.0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    color: const Color(0xEEC4C4C4).withValues(alpha: .1)
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    AppTexts.semiBold(
                                      text: "New Update - ",
                                      color: Colors.white,
                                      fontSize: 18.0
                                    ),

                                    AppTexts.regular(
                                      text: "Version 2.0.5",
                                      color: Colors.white,
                                      fontSize: 18.0
                                    )
                                  ],
                                ),
                                Wrap(
                                  children: [
                                    AppTexts.semiBold(
                                        text: "New space rockets lessons available in our learning section.",
                                        color: const Color(0xEEA8A8A8),
                                        fontSize: 14.0
                                    )
                                  ],
                                )
                              ],
                            ),
                          ),
                          
                          AppTexts.medium(
                            text: "now",
                            fontSize: 14.0,
                            color: Colors.white
                          )
                        ],
                      ),

                      const SizedBox(height: 16.0),
                      Container(
                        height: 220.0,
                        width: double.infinity,
                        padding: const EdgeInsets.all(24.0),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30.0),
                          image: DecorationImage(
                            image: AssetImage(AppAssets.launchScreenBg),
                            fit: BoxFit.cover
                          )
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppTexts.semiBold(
                              text: "Learn\nAbout\nRockets",
                              color: Colors.white,
                              fontSize: 26.0
                            )
                          ],
                        ),
                      ),

                      const SizedBox(height: 26.0),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          TextButton(
                            onPressed: () {
                              ///Todo: Update now
                            },
                            child: AppTexts.regular(
                              text: "Update",
                              color: Colors.white,
                              fontSize: 14
                            )
                          ),

                          Container(
                            width: 1,
                            height: 26.0,
                            margin: const EdgeInsets.symmetric(horizontal: 16.0),
                            color: const Color(0xEE8D83FC),
                          ),

                          TextButton(
                            onPressed: () {
                              ///Todo: Update now
                            },
                            child: AppTexts.regular(
                              text: "Clear",
                              color: Colors.white,
                              fontSize: 14
                            )
                          )
                        ],
                      )
                    ],
                  ),
                ),

                const SizedBox(height: 16.0),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24.0),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      color: const Color(0xEEC4C4C4).withValues(alpha: .1)
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    AppTexts.semiBold(
                                      text: "News",
                                      color: Colors.white,
                                      fontSize: 18.0
                                    ),

                                    AppTexts.regular(
                                      text: "",
                                      color: Colors.white,
                                      fontSize: 18.0
                                    )
                                  ],
                                ),
                                Wrap(
                                  children: [
                                    AppTexts.semiBold(
                                      text: "Explore the wonders of the Andromeda Galaxy in our latest VR tour!",
                                      color: const Color(0xEEA8A8A8),
                                      fontSize: 14.0
                                    )
                                  ],
                                )
                              ],
                            ),
                          ),

                          AppTexts.medium(
                              text: "now",
                              fontSize: 14.0,
                              color: Colors.white
                          )
                        ],
                      ),

                      const SizedBox(height: 30.0),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          TextButton(
                            onPressed: () {
                              ///Todo: Update now
                            },
                            child: AppTexts.regular(
                              text: "Update",
                              color: Colors.white,
                              fontSize: 14
                            )
                          ),

                          Container(
                            width: 1,
                            height: 26.0,
                            margin: const EdgeInsets.symmetric(horizontal: 16.0),
                            color: const Color(0xEE8D83FC),
                          ),

                          TextButton(
                            onPressed: () {
                              ///Todo: Update now
                            },
                            child: AppTexts.regular(
                              text: "Clear",
                              color: Colors.white,
                              fontSize: 14
                            )
                          )
                        ],
                      )
                    ],
                  ),
                )
              ],
            ),
          ),

          const Spacer(),
          IconButton(
            onPressed: () {},
            style: IconButton.styleFrom(
              backgroundColor: Colors.white
            ),
            icon: Icon(
              Icons.close,
              color: Colors.black
            ),
          )
        ],
      ),
    );
  }
}
