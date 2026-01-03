import 'package:blur/blur.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:salontreand/Business%20Appointment%20Pages/business_appointment_main.dart';
import 'package:salontreand/Business%20Home%20Screen/business_home_screen.dart';
import 'package:salontreand/Business%20Profile%20&%20Settings%20Page/business_profile_page.dart';
import 'package:salontreand/Business%20Profile%20&%20Settings%20Page/business_personal_profile_page.dart';
import 'package:salontreand/Variables/dark_light_color.dart';

/// Business Bottom Navigation Bar
/// Navigation bar for business/professional accounts with 4 options:
/// 1. Home
/// 2. Appointments
/// 3. Business (Business Profile)
/// 4. Settings (3 dots - opens personal profile)
class BusinessBottomBar extends StatefulWidget {
  const BusinessBottomBar({super.key});

  @override
  State<BusinessBottomBar> createState() => _BusinessBottomBarState();
}

class _BusinessBottomBarState extends State<BusinessBottomBar> {
  var selectIndex = 0;
  late ColorProvider notifier;

  // Business tab icons: Home, Appointments, Business, Settings (3 dots)
  final List<String> businessTabIcons = [
    "Assets/Svgs/tab-1.svg", // Home
    "Assets/Svgs/tab-3.svg", // Appointments
    "Assets/Svgs/persontwo.svg", // Business Profile
    "Assets/Svgs/three_dot.svg", // Settings (3 dots)
  ];

  // List of pages for navigation
  List<Widget> pages = [
    const BusinessHomeScreen(), // Page 0 - Home
    const BusinessAppointmentMain(), // Page 1 - Appointments (Business view)
    const BusinessProfilePage(), // Page 2 - Business Profile
    const BusinessPersonalProfilePage(), // Page 3 - Settings (Personal Profile)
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
                  for (var i = 0; i < businessTabIcons.length; i++)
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
                          child: i == 2 // Business tab - use briefcase icon
                              ? Icon(
                                  Icons.business,
                                  size: 22,
                                  color: selectIndex == i
                                      ? Colors.black
                                      : notifier.isDark
                                          ? Colors.white
                                          : Colors.black,
                                )
                              : SvgPicture.asset(
                                  businessTabIcons[i],
                                  colorFilter: ColorFilter.mode(
                                    selectIndex == i
                                        ? Colors.black
                                        : notifier.isDark
                                            ? Colors.white
                                            : Colors.black,
                                    BlendMode.srcIn,
                                  ),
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

