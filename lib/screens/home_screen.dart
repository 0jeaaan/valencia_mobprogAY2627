import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:valencia_mobprogay2627/constants.dart';
import 'package:valencia_mobprogay2627/screens/newsfeed_screen.dart';
import 'package:valencia_mobprogay2627/screens/notification_screen.dart';
import 'package:valencia_mobprogay2627/screens/profile_screen.dart';
import 'package:valencia_mobprogay2627/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final PageController _pageController = PageController();

  // Enhancement 2: the AppBar title follows the selected page.
  final List<String> _titles = const [
    appName,
    'Notifications',
    profileName, // Lab 3A Enhancement 1: my name
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: fbDarkPrimary,
        shadowColor: fbTextColorWhite,
        elevation: 2,
        centerTitle: false,
        title: CustomText(
          text: _titles[_selectedIndex],
          fontSize: ScreenUtil().setSp(25),
          color: _selectedIndex == 0 ? fbLightPrimary : fbTextColorWhite,
          fontFamily: 'Klavika',
          fontWeight: FontWeight.w700,
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.account_circle, color: fbLightPrimary),
          ),
        ],
      ),
      body: PageView(
        controller: _pageController,
        children: const <Widget>[
          NewsfeedScreen(),
          NotificationScreen(),
          ProfileScreen(),
        ],
        onPageChanged: (page) {
          setState(() {
            _selectedIndex = page;
          });
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: fbDarkPrimary,
        showUnselectedLabels: false,
        showSelectedLabels: false,
        onTap: _onTappedBar,

        // Enhancement 3: one more BottomNavigationBarItem (Profile)
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
        selectedItemColor: fbLightPrimary,
        unselectedItemColor: fbSecondary,
        currentIndex: _selectedIndex,
      ),
    );
  }

  void _onTappedBar(int value) {
    setState(() {
      _selectedIndex = value;
    });
    _pageController.jumpToPage(value);
  }
}
