import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:salontreand/Create%20New%20Account/resetpasswordbyemail.dart';

import '../Variables/dark_light_color.dart';

class ForgetByEmail extends StatefulWidget {
  const ForgetByEmail({super.key});

  @override
  State<ForgetByEmail> createState() => _ForgetByEmailState();
}

class _ForgetByEmailState extends State<ForgetByEmail> {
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
                      border:
                          Border.all(color: notifier.borderColor, width: 0.5),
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
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Forgot password",
                style: GoogleFonts.manrope(
                  color: notifier.mainTextColor,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "Please enter your email address to reset your password instruction",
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
                      horizontal: 20,
                      vertical: 20,
                    ),
                    border: InputBorder.none,
                    hintText: "Email",
                    hintStyle: GoogleFonts.manrope(
                      color: notifier.descriptionText,
                      fontWeight: FontWeight.w400,
                      fontSize: 16,
                    ),
                    prefixIcon: Padding(
                      padding: const EdgeInsets.only(left: 20, right: 10),
                      child: SvgPicture.asset(
                        "Assets/Svgs/Email.svg",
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
              const SizedBox(height: 30),
              GestureDetector(
                onTap: () {
                  setState(() {
                    openDilougeForCodeSend();
                  });
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: notifier.primaryColor,
                    // Change button color
                    borderRadius: BorderRadius.circular(30),
                  ),
                  height: 60,
                  width: double.maxFinite,
                  child: Center(
                    child: Text(
                      "Continue",
                      style: GoogleFonts.manrope(
                        color: Colors.black, // Change text color
                        fontWeight: FontWeight.w700,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future openDilougeForCodeSend() {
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
                              "Assets/Svgs/Email_Icons.svg",
                              colorFilter: const ColorFilter.mode(
                                Colors.black,
                                BlendMode
                                    .srcIn, // Use srcIn to apply the color effectively
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            "Code has been sent",
                            style: GoogleFonts.manrope(
                              color: notifier.mainTextColor,
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "You'll shortly receive an email with a code to setup a new password.",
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
                              Navigator.push(context, MaterialPageRoute(
                                builder: (context) {
                                  return const ResetPasswordByEmail();
                                },
                              ));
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
}
