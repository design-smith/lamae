import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';
import 'package:salontreand/bottomnavigationbar.dart';

import '../Variables/dark_light_color.dart';

class VerifyCode extends StatefulWidget {
  final String? phoneNumber; // Make it nullable

  const VerifyCode({super.key, required this.phoneNumber});

  @override
  State<VerifyCode> createState() => _VerifyCodeState();
}

class _VerifyCodeState extends State<VerifyCode> {
  late ColorProvider notifier;

  late final FocusNode focusNode;
  final TextEditingController pinController = TextEditingController();
  double containerHeight = 500.0;
  bool isExpanded = false;

  final defaultPinTheme = PinTheme(
    width: 56,
    height: 56,
    decoration: BoxDecoration(
      border: Border.all(color: Colors.blueGrey),
      borderRadius: BorderRadius.circular(8),
    ),
  );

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
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Verify code!",
                style: GoogleFonts.manrope(
                  color: notifier.mainTextColor,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "Please enter the 4 digit security code we just sent you at ${widget.phoneNumber.toString()}",
                style: GoogleFonts.manrope(
                  color: notifier.descriptionText,
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 35),
              Center(
                child: Pinput(
                  animationCurve: Curves.bounceInOut,
                  controller: pinController,
                  defaultPinTheme: defaultPinTheme,
                  // obscureText: true,
                  closeKeyboardWhenCompleted: true,
                  onCompleted: (pin) {
                    FocusScope.of(context).unfocus(); // Hides the keyboard
                  },
                  onChanged: (value) {
                    if (value.length == 4) {
                      FocusScope.of(context)
                          .unfocus(); // Hide keyboard if full OTP is entered
                    }
                  },
                  onTap: () {
                    setState(() {
                      isExpanded = !isExpanded; // Toggle expansion state on tap
                    });
                  },
                  focusedPinTheme: defaultPinTheme.copyWith(
                    width: 70,
                    height: 70,
                    textStyle: GoogleFonts.manrope(
                      color: Colors.black,
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                    ),
                    decoration: defaultPinTheme.decoration!.copyWith(
                      borderRadius: BorderRadius.circular(50),
                      border: Border.all(
                        color: notifier.borderColor.withOpacity(0.30),
                        width: 0.5,
                      ),
                      color: notifier.borderColor.withOpacity(0.30),
                    ),
                  ),
                  submittedPinTheme: defaultPinTheme.copyWith(
                    height: 70,
                    width: 70,
                    textStyle: GoogleFonts.manrope(
                      color: Colors.black,
                      fontSize: 26,
                      fontWeight: FontWeight.w900,
                    ),
                    decoration: defaultPinTheme.decoration!.copyWith(
                      color: notifier.primaryColor,
                      borderRadius: BorderRadius.circular(50),
                      border: Border.all(
                        color: notifier.primaryColor,
                        width: 0.5,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 55),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Don't receive code? ",
                    style: GoogleFonts.manrope(
                      fontWeight: FontWeight.w400,
                      color: notifier.descriptionText,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    "Resend code",
                    style: GoogleFonts.manrope(
                      fontWeight: FontWeight.w500,
                      color: notifier.mainTextColor,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 25),
              Padding(
                padding: const EdgeInsets.only(left: 8, right: 8),
                child: GestureDetector(
                  onTap: () {
                    setState(
                      () {
                        pinController.length == 4
                            ? Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) {
                                    return const BottomBar();
                                  },
                                ),
                              )
                            : null;
                      },
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: pinController.length == 4
                          ? notifier.primaryColor
                          : notifier.descriptionText.withOpacity(0.10),
                      // Change button color
                      borderRadius: BorderRadius.circular(30),
                    ),
                    height: 60,
                    width: double.maxFinite,
                    child: Center(
                      child: Text(
                        "Sign up",
                        style: GoogleFonts.manrope(
                          color: pinController.length == 4
                              ? Colors.black
                              : Colors.grey, // Change text color
                          fontWeight: FontWeight.w700,
                          fontSize: 18,
                        ),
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
}
