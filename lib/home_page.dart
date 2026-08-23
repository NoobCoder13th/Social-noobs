import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:social_noobs/core/const/icon_const.dart';
import 'package:social_noobs/features/post/views/pages/feed_page.dart';
import 'package:social_noobs/features/profile/views/pages/my_profile_page.dart';
import 'package:social_noobs/features/profile/views/pages/search_page.dart';
import 'package:social_noobs/themes/theme.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  int _selectedIndex = 0;

  final mainPages = [
    const FeedPage(),
    const SearchPage(),
    const MyProfilePage(),
  ];
  final double iconSize = 20;

  BottomNavigationBarItem myNavItem({
    required String label,
    required String icon,
    required String activeIcon,
  }) {
    return BottomNavigationBarItem(
      icon: Image(
        width: iconSize,
        image: AssetImage(icon),
        color: context.textColor,
      ),
      activeIcon: Image(
        width: iconSize,
        image: AssetImage(activeIcon),
        color: context.textColor,
      ),
      label: label,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        bottomNavigationBar: BottomNavigationBar(
          showSelectedLabels: false,
          showUnselectedLabels: false,
          type: BottomNavigationBarType.fixed,
          items: [
            myNavItem(
              label: 'Feed',
              icon: IconConst.feed,
              activeIcon: IconConst.feed_filled,
            ),
            myNavItem(
              label: 'Search',
              icon: IconConst.search,
              activeIcon: IconConst.search_filled,
            ),

            myNavItem(
              label: 'Account',
              icon: IconConst.deafultAvatar,
              activeIcon: IconConst.deafultAvatar_filled,
            ),
          ],
          backgroundColor: context.mainBg,
          currentIndex: _selectedIndex,
          onTap: (value) {
            setState(() {
              _selectedIndex = value;
            });
          },
        ),

        body: mainPages[_selectedIndex],
      ),
    );
  }
}
