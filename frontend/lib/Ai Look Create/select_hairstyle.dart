/*
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:provider/provider.dart';
import 'package:salontreand/Ai%20Look%20Create/create_your_look.dart';
import 'package:salontreand/Variables/variables.dart';

class SelectHairstyle extends StatefulWidget {
  const SelectHairstyle({super.key});

  @override
  State<SelectHairstyle> createState() => _SelectHairstyleState();
}

class _SelectHairstyleState extends State<SelectHairstyle> {
  double _percent = 0.0;

  @override
  void initState() {
    super.initState();

    Timer.periodic(
      const Duration(milliseconds: 100),
      (timer) {
        if (_percent < 1.0) {
          setState(
            () {
              _percent = (_percent + 0.01).clamp(0.0, 1.0);
            },
          );
        } else {
          timer.cancel();
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    notifier = Provider.of(context, listen: true);
    return Scaffold(
      body: Stack(
        alignment: AlignmentDirectional.bottomEnd,
        children: [
          Container(
            height: MediaQuery.of(context).size.height * 0.950,
            width: double.maxFinite,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("Assets/Png/scanner_girl.jpg"),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                SizedBox(
                  width: double.maxFinite,
                  height: 55,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(8, 0, 8, 0),
                    child: Row(
                      children: [
                        Container(
                          width: 45,
                          height: 45,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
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
                        const Spacer(),
                        Container(
                          width: 45,
                          height: 45,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                            color: Colors.transparent,
                            border: Border.all(
                              width: 0.5,
                              color: notifier.borderColor,
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: SvgPicture.asset(
                              "Assets/Svgs/share.svg",
                              colorFilter: ColorFilter.mode(
                                notifier.mainTextColor,
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding:
                      const EdgeInsets.only(top: 10.0, right: 15, left: 15),
                  child: Container(
                    height: MediaQuery.of(context).size.height * 0.35,
                    width: double.maxFinite,
                    decoration: BoxDecoration(
                      // color: Colors.red.withOpacity(0.40),
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Column(
                          children: [
                            Row(
                              children: [
                                SvgPicture.asset("Assets/Svgs/Vector 9.svg"),
                                const Spacer(),
                                SvgPicture.asset("Assets/Svgs/Vector 10.svg"),
                              ],
                            ),
                            const Spacer(),
                            Row(
                              children: [
                                SvgPicture.asset("Assets/Svgs/Vector 11.svg"),
                                const Spacer(),
                                SvgPicture.asset("Assets/Svgs/Vector 12.svg"),
                              ],
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(0, 0, 50, 30),
                          child: SvgPicture.asset("Assets/Svgs/Scnning.svg"),
                        ),
                      ],
                    ),
                  ),
                ),
                const Spacer(),
                Container(
                  height: MediaQuery.of(context).size.height * 0.23,
                  width: double.maxFinite,
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: notifier.getBackgroundColor,
                        blurRadius: 80,
                        spreadRadius: 80,
                        offset: const Offset(0, 50),
                        blurStyle: BlurStyle.normal,
                      ),
                    ],
                  ),
                  child: SizedBox(
                    child: Stack(
                      alignment: AlignmentDirectional.bottomEnd,
                      children: [
                        Center(
                          child: Padding(
                            padding: const EdgeInsets.only(top: 12.0),
                            child: CircularPercentIndicator(
                              arcType: ArcType.HALF,
                              // Semi-circle progress
                              radius: 100.0,
                              lineWidth: 13.0,
                              animation: false,
                              // Disable built-in animation as we're manually updating
                              startAngle: 45,
                              percent: _percent,
                              // The dynamic percent value
                              animationDuration: 4000,
                              onAnimationEnd: () {},
                              center: Padding(
                                padding: const EdgeInsets.only(bottom: 15.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      "${(_percent * 100).toStringAsFixed(0)}%",
                                      // Show live percentage
                                      style: GoogleFonts.manrope(
                                        fontWeight: FontWeight.bold,
                                        color: notifier.mainTextColor,
                                        fontSize: 20.0,
                                      ),
                                    ),
                                    _percent == 1.0
                                        ? Text(
                                            "Complete",
                                            // Display message when progress reaches 100%
                                            style: GoogleFonts.manrope(
                                              color: notifier.mainTextColor,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 15.0,
                                            ),
                                          )
                                        : Text(
                                            "Scanning ....",
                                            // Display "Complete" if it's not 100%
                                            style: GoogleFonts.manrope(
                                              color: notifier.mainTextColor,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 15.0,
                                            ),
                                          ),
                                  ],
                                ),
                              ),
                              circularStrokeCap: CircularStrokeCap.round,
                              progressColor: notifier.primaryColor,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(8, 0, 10, 15),
                          child: GestureDetector(
                            onTap: () {
                              _percent == 1.0
                                  ? setState(() {
                                      Navigator.push(context, MaterialPageRoute(
                                        builder: (context) {
                                          return const CreateYourLook();
                                        },
                                      ));
                                    })
                                  : const Text("");
                            },
                            child: Container(
                              width: double.maxFinite,
                              height: 60,
                              decoration: BoxDecoration(
                                color: _percent == 1.0
                                    ? notifier.primaryColor
                                    : notifier.isDark
                                        ? const Color(0xfff8f8f8)
                                            .withOpacity(0.10)
                                        : const Color(0xfff8f8f8)
                                            .withOpacity(0.80),
                                borderRadius: BorderRadius.circular(30),
                              ),
                              child: Center(
                                child: Text(
                                  "Continue",
                                  style: GoogleFonts.manrope(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 16,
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
              ],
            ),
          ),
        ],
      ),
    );
  }
}
*/
