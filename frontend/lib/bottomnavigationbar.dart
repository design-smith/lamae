import 'package:blur/blur.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:salontreand/Appointment%20Pages/appointment_main.dart';
import 'package:salontreand/Home%20Screen/homescreen01.dart';
import 'package:salontreand/Home%20Screen/search_page.dart';
import 'package:salontreand/Profile%20&%20Settings%20Page/favorites_page.dart';
import 'package:salontreand/Profile%20&%20Settings%20Page/profile_setting.dart';

import 'Location Screens/active_search01.dart';
import 'Variables/dark_light_color.dart';

// Tab icons - UI constant (not from database)
const List<String> _tabIcons = [
  "Assets/Svgs/tab-1.svg",
  "Assets/Svgs/Search.svg",
  "Assets/Svgs/tab-3.svg",
  "Assets/Svgs/heart-icon.svg",
  "Assets/Svgs/tab-5.svg",
];

class BottomBar extends StatefulWidget {
  const BottomBar({super.key});

  @override
  State<BottomBar> createState() => _BottomBarState();
}

class _BottomBarState extends State<BottomBar> {
  var selectIndex = 0;
  late ColorProvider notifier;

  // List of pages for navigation, and we can pass parameters if needed
  List<Widget> pages = [
    const HomeScreen01(), // Page 0
    const SearchClass(), // Page 1 - Changed from LocationMain to SearchClass
    const AppointmentMain(), // Page 2
    const FavoritesPage(), // Page 3 - Replaced MassageMain with FavoritesPage
    const ProfileSettingPage(), // Page 4
  ];

  // Method to navigate based on selected index
  void _onTabTapped(int index) {
    setState(() {
      selectIndex = index; // Update the selected tab index
    });
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    notifier =
        Provider.of<ColorProvider>(context, listen: true); // ColorNotifier

    return Scaffold(
      body: Center(
        // Display the selected page based on index
        child: pages[selectIndex],
      ),
      extendBody: true,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SizedBox(
          width: double.maxFinite,
          height: 80,
          child: Blur(
            borderRadius: BorderRadius.circular(50),
            colorOpacity: 0.50,
            blurColor: notifier.isDark
                ? Colors.grey.shade900
                : Colors.blueGrey.shade100,
            overlay: Padding(
              padding: const EdgeInsets.only(top: 2.0, bottom: 2.0),
              child: BottomNavigationBar(
                unselectedItemColor: Colors.grey,
                type: BottomNavigationBarType.fixed,
                selectedFontSize: 0,
                unselectedFontSize: 0,
                backgroundColor: Colors.transparent,
                elevation: 0,
                enableFeedback: false,
                items: <BottomNavigationBarItem>[
                  for (var i = 0; i < _tabIcons.length; i++)
                    BottomNavigationBarItem(
                      icon: Transform.translate(
                        offset: const Offset(0, 0),
                        child: Container(
                          alignment: Alignment.center,
                          height: height / 13,
                          decoration: BoxDecoration(
                            color: selectIndex == i
                                ? notifier.primaryColor

                                : notifier.isDark
                                    ? Colors.grey.shade800
                                    : Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: SvgPicture.asset(
                            _tabIcons[i],
                            colorFilter: ColorFilter.mode(
                              selectIndex == i
                                  ? Colors.black
                                  : notifier.isDark
                                      ? Colors.white
                                      : Colors.black,
                              BlendMode.srcIn,
                            ), // Assuming tabIcons is a list of icon paths
                          ),
                        ),
                      ),
                      label: '',
                    ),
                ],
                currentIndex: selectIndex,
                onTap:
                    _onTabTapped, // Use the method to update the selected index
              ),
            ),
            child: const Text(''),
          ),
        ),
      ),
    );
  }
}
