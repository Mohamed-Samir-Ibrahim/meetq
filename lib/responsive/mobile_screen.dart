import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:meetq/screens/add_post_screen.dart';
import 'package:meetq/screens/home_screen.dart';
import 'package:meetq/screens/profile_screen.dart';
import 'package:meetq/screens/search_screen.dart';

class MobileScreen extends StatefulWidget {
  const MobileScreen({super.key});

  @override
  State<MobileScreen> createState() => _MobileScreenState();
}

class _MobileScreenState extends State<MobileScreen> {
  final PageController pageController = PageController();
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        physics: NeverScrollableScrollPhysics(),
        controller: pageController,
        children: [
          HomeScreen(),
          SearchScreen(),
          AddPostScreen(),
          Center(child: Text('Favorites')),
          ProfileScreen(),
        ],
      ),
      bottomNavigationBar: CupertinoTabBar(
          currentIndex: currentIndex,
          activeColor: Colors.black,
          inactiveColor: Colors.grey,
          onTap: (value) {
            pageController.jumpToPage(value);
            setState(() {
              currentIndex = value;
            });
          },
          items: [
            BottomNavigationBarItem(
              icon: Icon(
                CupertinoIcons.home,
                color: currentIndex == 0 ? Colors.black : Colors.grey,
              ),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                CupertinoIcons.search,
                color: currentIndex == 1 ? Colors.black : Colors.grey,
              ),
              label: 'Search',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                CupertinoIcons.add_circled,
                color: currentIndex == 2 ? Colors.black : Colors.grey,
              ),
              label: 'Add Post',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                CupertinoIcons.heart,
                color: currentIndex == 3 ? Colors.black : Colors.grey,
              ),
              label: 'Favorites',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                CupertinoIcons.person,
                color: currentIndex == 4 ? Colors.black : Colors.grey,
              ),
              label: 'Profile',
            ),
          ],
        ),
      );
  }
}
