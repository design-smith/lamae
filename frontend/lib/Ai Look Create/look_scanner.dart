/*
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:salontreand/Ai%20Look%20Create/create_man_look.dart';
import 'package:salontreand/Ai%20Look%20Create/create_your_look.dart';

import '../Variables/variables.dart';

class LookScanner extends StatefulWidget {
  const LookScanner({super.key});

  @override
  State<LookScanner> createState() => _LookScannerState();
}

class _LookScannerState extends State<LookScanner> {
  bool _isManChecked = false;
  bool _isWomenChecked = false;
  bool _isOtherChecked = false;

  @override
  Widget build(BuildContext context) {
    notifier = Provider.of(context, listen: true);
    return Scaffold(
      backgroundColor: notifier.getBackgroundColor,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: notifier.getBackgroundColor,
        leading: GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: Container(
              width: 45,
              height: 45,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.transparent,
                border: Border.all(
                  width: 0.5,
                  color: notifier.borderColor,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: SvgPicture.asset(
                  "Assets/Svgs/arrow_left.svg",
                  colorFilter: ColorFilter.mode(
                    notifier.mainTextColor,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
          ),
        ),
        actions: [
          GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: Container(
                width: 45,
                height: 45,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.transparent,
                  border: Border.all(
                    width: 0.5,
                    color: notifier.borderColor,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: SvgPicture.asset(
                    "Assets/Svgs/three_dot.svg",
                    colorFilter: ColorFilter.mode(
                      notifier.mainTextColor,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            width: double.maxFinite,
            height: MediaQuery.of(context).size.height * 0.45,
            // color: Colors.red,
            child: SvgPicture.asset("Assets/Svgs/face_1.svg"),
          ),
          const Spacer(),
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.15,
            width: MediaQuery.of(context).size.width * 0.95,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Start shooting under bright light!",
                  style: GoogleFonts.manrope(
                    color: notifier.mainTextColor,
                    fontSize: 28,
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 5),
                Text(
                  "But that you may see whence all this error is born of those who accuse pleasure and praise pain",
                  style: GoogleFonts.manrope(
                    color: notifier.descriptionText,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                ),
                const SizedBox(height: 15),
              ],
            ),
          )
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(6, 6, 6, 2),
        child: Container(
          height: MediaQuery.of(context).size.height * 0.20,
          width: double.maxFinite,
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.only(
                topRight: Radius.circular(35), topLeft: Radius.circular(35)),
            color: Color(0xfff8f8f8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 25),
              Padding(
                padding: const EdgeInsets.only(left: 15.0),
                child: Text(
                  "Identity",
                  style: GoogleFonts.manrope(
                    color: notifier.mainTextColor,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                  maxLines: 1,
                ),
              ),
              SizedBox(
                child: Row(
                  children: [
                    Checkbox(
                      activeColor: notifier.primaryColor,
                      side: BorderSide(
                        color: notifier.borderColor,
                        width: 1,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                      splashRadius: 10,
                      value: _isManChecked,
                      onChanged: (bool? value) {
                        setState(
                          () {
                            _isManChecked = value!;
                            if (_isManChecked) {
                              _isOtherChecked = false;
                              _isWomenChecked = false;
                            }
                          },
                        );
                      },
                    ),
                    Text(
                      "Man",
                      style: GoogleFonts.manrope(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: _isManChecked
                            ? notifier.mainTextColor
                            : notifier.borderColor,
                      ),
                    ),

                    // "Women" Checkbox
                    Checkbox(
                      activeColor: notifier.primaryColor,
                      side: BorderSide(
                        color: notifier.borderColor,
                        width: 1,
                      ),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4)),
                      value: _isWomenChecked,
                      onChanged: (bool? value) {
                        setState(
                          () {
                            _isWomenChecked = value!;
                            if (_isWomenChecked) {
                              _isOtherChecked = false;
                              _isManChecked = false;
                            }
                          },
                        );
                      },
                    ),
                    Text(
                      "Women",
                      style: GoogleFonts.manrope(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: _isWomenChecked
                            ? notifier.mainTextColor
                            : notifier.borderColor,
                      ),
                    ),

                    Checkbox(
                      activeColor: notifier.primaryColor,
                      side: BorderSide(
                        color: notifier.borderColor,
                        width: 1,
                      ),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4)),
                      value: _isOtherChecked,
                      onChanged: (bool? value) {
                        setState(
                          () {
                            _isOtherChecked = value!;
                            if (_isOtherChecked) {
                              _isManChecked = false;
                              _isWomenChecked = false;
                            }
                          },
                        );
                      },
                    ),
                    Text(
                      "Other",
                      style: GoogleFonts.manrope(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: _isOtherChecked
                            ? notifier.mainTextColor
                            : notifier.borderColor,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.fromLTRB(4, 0, 4, 10),
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      if (_isWomenChecked == true) {
                        Navigator.push(context, MaterialPageRoute(
                          builder: (context) {
                            return const CreateYourLook();
                          },
                        ));
                      } else if (_isManChecked) {
                        Navigator.push(context, MaterialPageRoute(
                          builder: (context) {
                            return const CreateManLook();
                          },
                        ));
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            duration: const Duration(seconds: 2),
                            elevation: 0,
                            backgroundColor: Colors.transparent,
                            padding: const EdgeInsets.fromLTRB(20, 5, 20, 5),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(50),
                            ),
                            content: Center(
                              child: Text(
                                'Please select at least one option to proceed.',
                                style: GoogleFonts.manrope(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.red,
                                ),
                              ),
                            ),
                          ),
                        );
                      }
                    });
                  },
                  child: Container(
                    height: 60,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      color: notifier.primaryColor,
                    ),
                    child: Center(
                      child: Text(
                        "Continue styling",
                        style: GoogleFonts.manrope(
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
*/
