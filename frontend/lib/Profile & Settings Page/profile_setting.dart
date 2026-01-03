import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:salontreand/Profile%20&%20Settings%20Page/change_password.dart';
import 'package:salontreand/Profile%20&%20Settings%20Page/faq_page.dart';
import 'package:salontreand/Profile%20&%20Settings%20Page/favorites_page.dart';
import 'package:salontreand/Profile%20&%20Settings%20Page/notification_screen.dart';
import 'package:salontreand/Variables/dark_light_color.dart';
import 'package:salontreand/walkthrough01.dart';
import 'package:salontreand/services/api_service.dart';

import '../bottomnavigationbar.dart';
import '../business_bottom_navigation_bar.dart';
import 'about_us_page.dart';
import 'edit_profile.dart';
import 'invite_friends_page.dart';

class ProfileSettingPage extends StatefulWidget {
  const ProfileSettingPage({super.key});

  @override
  State<ProfileSettingPage> createState() => _ProfileSettingPageState();
}

class _ProfileSettingPageState extends State<ProfileSettingPage> {
  late ColorProvider notifier;
  bool switchValue = false;
  
  // User data from API
  String _userName = "User";
  String? _userImage;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    try {
      final response = await ApiService.getCurrentUser();
      if (response['user'] != null) {
        final user = response['user'];
        setState(() {
          _userName = user['first_name'] != null && user['last_name'] != null
              ? '${user['first_name']} ${user['last_name']}'
              : user['first_name'] ?? user['email'] ?? 'User';
          _userImage = user['profile_image_url'];
          _isLoading = false;
        });
      } else {
        setState(() => _isLoading = false);
      }
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    notifier = Provider.of<ColorProvider>(context, listen: true);
    return Scaffold(
      backgroundColor: notifier.getBackgroundColor,
      appBar: PreferredSize(
        preferredSize:
            Size.fromHeight(MediaQuery.of(context).size.height * 0.35),
        child: Column(
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.30,
              child: Stack(
                alignment: Alignment.topCenter,
                children: [
                  Stack(
                    children: [
                      Container(
                        width: double.maxFinite,
                        height: 210,
                        decoration: BoxDecoration(
                          color: notifier.primaryColor,
                          borderRadius: const BorderRadius.only(
                            bottomRight: Radius.circular(200),
                            bottomLeft: Radius.circular(200),
                          ),
                        ),
                      ),
                      Container(
                        width: double.maxFinite,
                        height: 205,
                        decoration: BoxDecoration(
                          color: notifier.primaryColor.withOpacity(0.50),
                          borderRadius: const BorderRadius.only(
                            bottomRight: Radius.circular(190),
                            bottomLeft: Radius.circular(190),
                          ),
                        ),
                      ),
                      Container(
                        width: double.maxFinite,
                        height: 200,
                        decoration: BoxDecoration(
                          color: notifier.primaryColor.withOpacity(0.70),
                          borderRadius: const BorderRadius.only(
                            bottomRight: Radius.circular(160),
                            bottomLeft: Radius.circular(160),
                          ),
                        ),
                      ),
                      Container(
                        width: double.maxFinite,
                        height: 205,
                        decoration: BoxDecoration(
                          color: notifier.primaryColor.withOpacity(0.30),
                          borderRadius: const BorderRadius.only(
                            bottomRight: Radius.circular(150),
                            bottomLeft: Radius.circular(150),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(9, 5, 9, 0),
                      child: Row(
                        children: [
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                Navigator.pushReplacement(context,
                                    MaterialPageRoute(
                                  builder: (context) {
                                    return const BottomBar();
                                  },
                                ));
                              });
                            },
                            child: Container(
                              height: 45,
                              width: 45,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color:
                                      const Color(0xff000000).withOpacity(0.50),
                                  width: 0.5,
                                ),
                              ),
                              child: Center(
                                child: SvgPicture.asset(
                                  'Assets/Svgs/arrow_left.svg',
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            "Settings",
                            style: GoogleFonts.manrope(
                              color: Colors.black,
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const Spacer(),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(context, MaterialPageRoute(
                                builder: (context) {
                                  return const NotificationScreen();
                                },
                              ));
                            },
                            child: Container(
                              height: 45,
                              width: 45,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color:
                                      const Color(0xff000000).withOpacity(0.50),
                                  width: 0.5,
                                ),
                              ),
                              child: Center(
                                child: SvgPicture.asset(
                                  'Assets/Svgs/bell_notification.svg',
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 00,
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          Navigator.push(context, MaterialPageRoute(
                            builder: (context) {
                              return const EditProfile();
                            },
                          ));
                        });
                      },
                      child: Container(
                        height: 140,
                        width: 140,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.green,
                          border: Border.all(
                            color:
                                notifier.isDark ? Colors.black : Colors.white,
                            width: 4,
                          ),
                          image: _userImage != null && _userImage!.startsWith('http')
                              ? DecorationImage(
                                  image: NetworkImage(_userImage!),
                                  fit: BoxFit.cover,
                                )
                              : const DecorationImage(
                                  image: AssetImage("Assets/Image/amelia_kerr.jpg"),
                                  fit: BoxFit.cover,
                                ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Padding(
                              padding: const EdgeInsets.fromLTRB(0, 00, 08, 0),
                              child: Container(
                                height: 35,
                                width: 35,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    width: 2.5,
                                    color: notifier.isDark
                                        ? Colors.black
                                        : Colors.white,
                                  ),
                                  color: notifier.isDark
                                      ? const Color(0xfff8f8f8)
                                          .withOpacity(0.95)
                                      : Colors.black,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(5.0),
                                  child: SvgPicture.asset(
                                    "Assets/Svgs/pen_edit.svg",
                                    colorFilter: ColorFilter.mode(
                                      notifier.isDark
                                          ? Colors.black
                                          : Colors.white,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 50,
              width: double.maxFinite,
              child: Column(
                children: [
                  _isLoading
                      ? const SizedBox(
                          height: 16,
                          width: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(
                          _userName,
                          style: GoogleFonts.manrope(
                            color: notifier.mainTextColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                ],
              ),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(12, 0, 12, 10),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              GestureDetector(
                onTap: () {
                  setState(() {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return const ChangePassword();
                        },
                      ),
                    );
                  });
                },
                child:
                    _buttonContainer("Assets/Svgs/Lock.svg", "Change Password"),
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return const InviteFriendsPage();
                        },
                      ),
                    );
                  });
                },
                child: _buttonContainer(
                    "Assets/Svgs/persontwo.svg", "Invites Friends"),
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return const FAndQPage();
                        },
                      ),
                    );
                  });
                },
                child:
                    _buttonContainer("Assets/Svgs/question_mark.svg", "FAQs"),
              ),
              GestureDetector(onTap: () {
                setState(() {
                  Navigator.push(context, MaterialPageRoute(builder: (context) {
                    return const AboutUsPage();
                  },));
                });
              },
                child: _buttonContainer(
                  "Assets/Svgs/information.svg",
                  "About Us",
                ),
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return const BusinessBottomBar();
                        },
                      ),
                    );
                  });
                },
                child: _buttonContainer(
                  "Assets/Svgs/persontwo.svg",
                  "Switch to Business",
                ),
              ),
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.96,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          Navigator.push(context, MaterialPageRoute(
                            builder: (context) {
                              return const BoardingPage();
                            },
                          ));
                        });
                      },
                      child:
                          _logOutContainer("Assets/Svgs/logout.svg", "Log out"),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 5.0),
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            switchValue = !switchValue;
                            notifier.isDark = !notifier.isDark;
                          });
                        },
                        child: Container(
                          height: 50,
                          width: MediaQuery.of(context).size.width * 0.45,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(
                              width: 0.5,
                              color: notifier.borderColor,
                            ),
                          ),
                          child: Row(
                            children: [
                              const SizedBox(width: 15),
                              SvgPicture.asset(
                                switchValue == true
                                    ? "Assets/Svgs/light_mode.svg"
                                    : "Assets/Svgs/dark_mode.svg",
                                colorFilter: ColorFilter.mode(
                                  switchValue == true
                                      ? Colors.orange
                                      : Colors.indigo.shade700,
                                  BlendMode.srcIn,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Center(
                                child: switchValue == true
                                    ? Padding(
                                        padding:
                                            const EdgeInsets.only(top: 2.0),
                                        child: Text(
                                          "Light Mode",
                                          style: GoogleFonts.manrope(
                                            color: notifier.mainTextColor,
                                            fontWeight: FontWeight.w700,
                                            fontSize: 14,
                                          ),
                                        ),
                                      )
                                    : Padding(
                                        padding:
                                            const EdgeInsets.only(top: 2.0),
                                        child: Text(
                                          "Dark Mode",
                                          style: GoogleFonts.manrope(
                                            color: notifier.mainTextColor,
                                            fontWeight: FontWeight.w700,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ),
                              ),
                              const Spacer(),
                              Transform.scale(
                                scale: 0.7,
                                child: CupertinoSwitch(
                                  activeColor: notifier.primaryColor,
                                  value: switchValue && notifier.isDark,
                                  onChanged: (bool value) {
                                    setState(() {
                                      switchValue = value;
                                      notifier.isDark = !notifier.isDark;
                                    });
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 75),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buttonContainer(String svg, String name) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Container(
        height: 55,
        width: double.maxFinite,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: notifier.borderColor,
            width: 0.5,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 0, 15, 0),
          child: Row(
            children: [
              SvgPicture.asset(
                svg,
                width: 23,
                height: 23,
                colorFilter: ColorFilter.mode(
                  notifier.mainTextColor,
                  BlendMode.srcIn,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                name,
                style: GoogleFonts.manrope(
                  color: notifier.descriptionText,
                  fontWeight: FontWeight.w500,
                  fontSize: 17,
                ),
              ),
              const Spacer(),
              SvgPicture.asset(
                "Assets/Svgs/arrow-right.svg",
                width: 21,
                height: 21,
                colorFilter: const ColorFilter.mode(
                  Colors.black,
                  BlendMode.srcIn,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _logOutContainer(String svg, String name) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: Container(
        height: 50,
        width: MediaQuery.of(context).size.width * 0.45,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: Colors.redAccent,
            width: 0.5,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 0, 15, 0),
          child: Row(
            children: [
              SvgPicture.asset(
                svg,
                width: 23,
                height: 23,
                colorFilter:
                    const ColorFilter.mode(Colors.red, BlendMode.srcIn),
              ),
              const SizedBox(width: 10),
              Text(
                name,
                style: GoogleFonts.manrope(
                  color: Colors.red,
                  fontWeight: FontWeight.w500,
                  fontSize: 17,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
