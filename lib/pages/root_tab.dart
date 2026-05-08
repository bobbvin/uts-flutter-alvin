import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

import 'beranda_page.dart';
import 'list_page.dart';
import 'profile_page.dart';

class RootTab extends StatefulWidget {
  const RootTab({super.key});

  @override
  State<RootTab> createState() => _RootTabState();
}

class _RootTabState extends State<RootTab> {
  int currentIndex = 0;

  final List<Widget> pages = const [
    BerandaPage(),
    ListPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F7),

      body: pages[currentIndex],

      bottomNavigationBar: ClipRRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: 20,
            sigmaY: 20,
          ),
          child: Container(
            decoration: BoxDecoration(
              color: CupertinoColors.systemBackground.withOpacity(0.85),
              border: const Border(
                top: BorderSide(
                  color: Color(0x22000000),
                  width: 0.4,
                ),
              ),
            ),

            child: SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 6,
                ),
                child: SalomonBottomBar(
                  currentIndex: currentIndex,

                  onTap: (i) {
                    setState(() {
                      currentIndex = i;
                    });
                  },

                  margin: EdgeInsets.zero,

                  itemPadding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 10,
                  ),

                  items: [
                    SalomonBottomBarItem(
                      icon: const Icon(
                        CupertinoIcons.house_fill,
                        size: 23,
                      ),
                      title: const Text(
                        "Home",
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      selectedColor: const Color.fromRGBO(0, 122, 255, 1),
                    ),

                    SalomonBottomBarItem(
                      icon: const Icon(
                        CupertinoIcons.list_bullet,
                        size: 23,
                      ),
                      title: const Text(
                        "List",
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      selectedColor: const Color.fromARGB(255, 199, 125, 52),
                    ),

                    SalomonBottomBarItem(
                      icon: const Icon(
                        CupertinoIcons.person_fill,
                        size: 23,
                      ),
                      title: const Text(
                        "Profile",
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      selectedColor: const Color.fromARGB(255, 0, 94, 255),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}