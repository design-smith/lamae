import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:salontreand/Create%20New%20Account/sign_in.dart';

import '../Variables/dark_light_color.dart';

class ResetPasswordByEmail extends StatefulWidget {
  const ResetPasswordByEmail({super.key});

  @override
  State<ResetPasswordByEmail> createState() => _ResetPasswordByEmailState();
}

class _ResetPasswordByEmailState extends State<ResetPasswordByEmail> {
  late ColorProvider notifier;

  @override
  Widget build(BuildContext context) {
    notifier = Provider.of(context, listen: true);
    return Scaffold(
      backgroundColor: notifier.getBackgroundColor,
      appBar: PreferredSize(
        preferredSize:
        Size.fromHeight(MediaQuery.of(context).size.height * 0.06),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(8, 5, 8, 0),
          child: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () {
                    setState(() {
                      Navigator.pop(context);
                    });
                  },
                  child: Container(
                    width: 45,
                    height: 45,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      color: notifier.getBackgroundColor,
                      border: Border.all(color: notifier.borderColor, width: 0.5),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SvgPicture.asset(
                        "Assets/Svgs/arrow_left.svg",
                        colorFilter: ColorFilter.mode(
                            notifier.mainTextColor, BlendMode.srcIn),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Reset Password",
                style: GoogleFonts.manrope(
                  color: notifier.mainTextColor,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "Please enter a new password",
                style: GoogleFonts.manrope(
                  color: notifier.descriptionText,
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 35),
              //-------------- Email Text Field --------------------------
              Padding(
                padding: const EdgeInsets.only(left: 8, right: 8),
                child: TextField(
                  style: GoogleFonts.manrope(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: notifier.mainTextColor,
                  ),
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsetsDirectional.symmetric(
                        horizontal: 20, vertical: 20),
                    border: InputBorder.none,
                    hintText: "Current Password",
                    hintStyle: GoogleFonts.manrope(
                      color: notifier.descriptionText,
                      fontWeight: FontWeight.w400,
                      fontSize: 16,
                    ),
                    prefixIcon: Padding(
                      padding: const EdgeInsets.only(left: 20, right: 10),
                      child: SvgPicture.asset(
                        "Assets/Svgs/lock-password.svg",
                        colorFilter: ColorFilter.mode(
                            notifier.mainTextColor, BlendMode.srcIn),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide(
                        color: notifier.borderColor,
                        width: 0.5,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide(
                        color: notifier.borderColor,
                        width: 0.5,
                      ),
                    ),
                    disabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide(
                        color: notifier.borderColor,
                        width: 0.5,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.only(left: 8, right: 8),
                child: TextField(
                  style: GoogleFonts.manrope(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: notifier.mainTextColor,
                  ),
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsetsDirectional.symmetric(
                        horizontal: 20, vertical: 20),
                    border: InputBorder.none,
                    hintText: "New Password",
                    hintStyle: GoogleFonts.manrope(
                      color: notifier.descriptionText,
                      fontWeight: FontWeight.w400,
                      fontSize: 16,
                    ),
                    prefixIcon: Padding(
                      padding: const EdgeInsets.only(left: 20, right: 10),
                      child: SvgPicture.asset(
                        "Assets/Svgs/lock-password.svg",
                        colorFilter: ColorFilter.mode(
                            notifier.mainTextColor, BlendMode.srcIn),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide(
                        color: notifier.borderColor,
                        width: 0.5,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide(
                        color: notifier.borderColor,
                        width: 0.5,
                      ),
                    ),
                    disabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide(
                        color: notifier.borderColor,
                        width: 0.5,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.only(left: 8, right: 8),
                child: TextField(
                  style: GoogleFonts.manrope(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: notifier.mainTextColor,
                  ),
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsetsDirectional.symmetric(
                        horizontal: 20, vertical: 20),
                    border: InputBorder.none,
                    hintText: "Confirm Password",
                    hintStyle: GoogleFonts.manrope(
                      color: notifier.descriptionText,
                      fontWeight: FontWeight.w400,
                      fontSize: 16,
                    ),
                    prefixIcon: Padding(
                      padding: const EdgeInsets.only(left: 20, right: 10),
                      child: SvgPicture.asset(
                        "Assets/Svgs/lock-password.svg",
                        colorFilter: ColorFilter.mode(
                          notifier.mainTextColor,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide(
                        color: notifier.borderColor,
                        width: 0.5,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide(
                        color: notifier.borderColor,
                        width: 0.5,
                      ),
                    ),
                    disabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide(
                        color: notifier.borderColor,
                        width: 0.5,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),

            ],
          ),
        ),
      ),
      floatingActionButton:   Padding(
        padding: const EdgeInsets.only(bottom: 20,right: 10,left: 10),
        child: GestureDetector(
          onTap: () {
            setState(() {
              openDilougeForConfirmReset();
            });
          },
          child: Container(
            height: 55,
            width: double.maxFinite,
            decoration: BoxDecoration(
              color: notifier.primaryColor,
              borderRadius: BorderRadius.circular(50),
            ),
            child: Center(
                child: Text(
                  "Continue",
                  style: GoogleFonts.manrope(
                      color: Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.w600),
                )),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  Future openDilougeForConfirmReset() {
    return showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Padding(
              padding: const EdgeInsets.all(12.0),
              child: AlertDialog(
                contentPadding: EdgeInsets.zero,
                insetPadding: EdgeInsets.zero,
                backgroundColor: notifier.getBackgroundColor,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
                actions: [
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          GestureDetector(
                            onTap: () {
                              Navigator.pop(context);
                            },
                            child: const Align(
                              alignment: Alignment.topRight,
                              child: Icon(Icons.close),
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              color: notifier.primaryColor,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: notifier.primaryColor.withOpacity(0.50),
                                width: 10,
                                strokeAlign: 0.5,
                              ),
                            ),
                            padding: const EdgeInsets.all(25),
                            child: SvgPicture.asset(
                              "Assets/Svgs/verify-icon.svg",
                              colorFilter: const ColorFilter.mode(
                                Colors.black,
                                BlendMode
                                    .srcIn, // Use srcIn to apply the color effectively
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            "Password Reset",
                            style: GoogleFonts.manrope(
                              color: notifier.mainTextColor,
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "Your password has been reset successfully",
                            style: GoogleFonts.manrope(
                              color: notifier.descriptionText,
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                            ),
                            textAlign: TextAlign.center,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 2,
                          ),
                          const SizedBox(height: 25),
                          GestureDetector(
                            onTap: () {
                              openDilougeForLocation();
                            },
                            child: Container(
                              height: 55,
                              width: double.maxFinite,
                              decoration: BoxDecoration(
                                color: notifier.primaryColor,
                                borderRadius: BorderRadius.circular(50),
                              ),
                              child: Center(
                                child: Text(
                                  "Done",
                                  style: GoogleFonts.manrope(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 18,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 5),
                        ],
                      ),
                    ),
                  )
                ],
              ),
            );
          },
        );
      },
    );
  }

  Future openDilougeForLocation() {
    return showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Padding(
              padding: const EdgeInsets.all(12.0),
              child: AlertDialog(
                contentPadding: EdgeInsets.zero,
                insetPadding: EdgeInsets.zero,
                backgroundColor: notifier.getBackgroundColor,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
                actions: [
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          GestureDetector(
                            onTap: () {
                              Navigator.pop(context);
                            },
                            child: const Align(
                              alignment: Alignment.topRight,
                              child: Icon(Icons.close),
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              color: notifier.primaryColor,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: notifier.primaryColor.withOpacity(0.50),
                                width: 10,
                                strokeAlign: 0.5,
                              ),
                            ),
                            padding: const EdgeInsets.all(25),
                            child: SvgPicture.asset(
                              "Assets/Svgs/location-icon.svg",
                              colorFilter: const ColorFilter.mode(
                                Colors.black,
                                BlendMode
                                    .srcIn, // Use srcIn to apply the color effectively
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            "Enable Location",
                            style: GoogleFonts.manrope(
                              color: notifier.mainTextColor,
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "We need to know your location in order to suggest nearby services.",
                            style: GoogleFonts.manrope(
                              color: notifier.descriptionText,
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                            ),
                            textAlign: TextAlign.center,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 2,
                          ),
                          const SizedBox(height: 25),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  Navigator.push(context, MaterialPageRoute(
                                    builder: (context) {
                                      return const SignInPage();
                                    },
                                  ));
                                },
                                child: Container(
                                  height: 55,
                                  width:
                                      MediaQuery.of(context).size.width * 0.42,
                                  decoration: BoxDecoration(
                                    color: notifier.isDark ? const Color(0XFFF8F8F8).withOpacity(0.30) : const Color(0XFFF8F8F8),
                                    borderRadius: BorderRadius.circular(50),
                                  ),
                                  child: Center(
                                    child: Text(
                                      "Later",
                                      style: GoogleFonts.manrope(
                                        color: notifier.descriptionText,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 18,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  Navigator.push(context, MaterialPageRoute(
                                    builder: (context) {
                                      return const SignInPage();
                                    },
                                  ));
                                },
                                child: Container(
                                  height: 55,
                                  width:
                                      MediaQuery.of(context).size.width * 0.42,
                                  decoration: BoxDecoration(
                                    color: notifier.primaryColor,
                                    borderRadius: BorderRadius.circular(50),
                                  ),
                                  child: Center(
                                    child: Text(
                                      "Enable",
                                      style: GoogleFonts.manrope(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 18,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),
                        ],
                      ),
                    ),
                  )
                ],
              ),
            );
          },
        );
      },
    );
  }
}
