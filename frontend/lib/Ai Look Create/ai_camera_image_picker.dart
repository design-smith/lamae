import 'dart:async';
import 'dart:io';
import 'package:face_camera/face_camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:provider/provider.dart';
import 'package:salontreand/Variables/dark_light_color.dart';
import 'package:salontreand/bottomnavigationbar.dart';

import 'create_man_look.dart';
import 'create_your_look.dart';

class AiCameraImagePicker extends StatefulWidget {
  const AiCameraImagePicker({super.key});

  @override
  State<AiCameraImagePicker> createState() => _AiCameraImagePickerState();
}

class _AiCameraImagePickerState extends State<AiCameraImagePicker> {
  late ColorProvider notifier;
  bool _isManChecked = false;
  bool _isWomenChecked = false;
  bool _isOtherChecked = false;

  File? _capturedImage;
  late FaceCameraController controller;
  double _percent = 0.0;

  @override
  void initState() {
    super.initState();

    controller = FaceCameraController(
      autoCapture: true,
      defaultCameraLens: CameraLens.front,
      imageResolution: ImageResolution.max,
      performanceMode: FaceDetectorMode.fast,
      onCapture: (File? image) {
        setState(() {
          _capturedImage = image;
        });
      },
      onFaceDetected: (Face? face) {
        if (face != null && face.wellPositioned) {}
      },
    );

    Timer.periodic(
      const Duration(milliseconds: 100),
      (timer) {
        if (_percent < 1.0) {
          setState(() {
            _percent = (_percent + 0.01).clamp(0.0, 1.0);
          });
        } else {
          timer.cancel();
        }
      },
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    notifier = Provider.of<ColorProvider>(context, listen: true);
    return Scaffold(
      appBar: _capturedImage == null
          ? PreferredSize(
        preferredSize: const Size.fromHeight(50),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(top: 5),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () {
                    setState(() {
                      Navigator.pop(context);
                    });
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
                const Spacer(),
                Padding(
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
              ],
            ),
          ),
        ),
      )
          : null,
      backgroundColor: notifier.getBackgroundColor,
      body: Builder(builder: (context) {
        if (_capturedImage != null) {
          return Center(
            child: Stack(
              alignment: Alignment.bottomCenter,
              children: [
                Image.file(
                  _capturedImage!,
                  width: double.infinity,
                  height: double.maxFinite,
                  fit: BoxFit.cover,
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
                              InkWell(
                                onTap: () {
                                  setState(() {
                                      // Navigator.push(context, MaterialPageRoute(builder: (context) => BottomBar(),));
                                      //
                                      // Get.offAll(BottomBar());
                                      Navigator.pushReplacement(context,
                                          MaterialPageRoute(
                                        builder: (context) {
                                          return const BottomBar();
                                        },
                                      ));
                                    },
                                  );
                                },
                                child: Container(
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
                                      colorFilter: const ColorFilter.mode(
                                        Colors.white,
                                        BlendMode.srcIn,
                                      ),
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
                                    colorFilter: const ColorFilter.mode(
                                      Colors.white,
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
                        padding: const EdgeInsets.only(
                            top: 50.0, right: 15, left: 15),
                        child: Container(
                          height: MediaQuery.of(context).size.height * 0.35,
                          width: double.maxFinite,
                          decoration: BoxDecoration(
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
                            ],
                          ),
                        ),
                      ),
                      const Spacer(),
                      Container(
                        height: MediaQuery.of(context).size.height * 0.24,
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
                                  padding: const EdgeInsets.only(top: 15.0),
                                  child: CircularPercentIndicator(
                                    arcType: ArcType.HALF,
                                    radius: 100.0,
                                    lineWidth: 13.0,
                                    animation: false,
                                    startAngle: 45,
                                    percent: _percent,
                                    animationDuration: 4000,
                                    onAnimationEnd: () {},
                                    center: Padding(
                                      padding:
                                      const EdgeInsets.only(bottom: 15.0),
                                      child: Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                        mainAxisAlignment:
                                        MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            "${(_percent * 100).toStringAsFixed(0)}%",
                                            style: GoogleFonts.manrope(
                                              fontWeight: FontWeight.bold,
                                              color: notifier.mainTextColor,
                                              fontSize: 20.0,
                                            ),
                                          ),
                                          _percent == 1.0
                                              ? Text(
                                            "Complete",
                                            style: GoogleFonts.manrope(
                                              color: notifier
                                                  .mainTextColor,
                                              fontWeight:
                                              FontWeight.w500,
                                              fontSize: 15.0,
                                            ),
                                          )
                                              : Text(
                                            "Scanning ....",
                                            style: GoogleFonts.manrope(
                                              color: notifier
                                                  .mainTextColor,
                                              fontWeight:
                                              FontWeight.w500,
                                              fontSize: 15.0,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    circularStrokeCap:
                                    CircularStrokeCap.round,
                                    progressColor: notifier.primaryColor,
                                  ),
                                ),
                              ),
                              Padding(
                                padding:
                                const EdgeInsets.fromLTRB(8, 0, 10, 15),
                                child: GestureDetector(
                                  onTap: () {
                                    if (_percent == 1.0) {
                                      // Navigate to the appropriate screen based on _isWomenChecked
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) {
                                            return _isWomenChecked
                                                ? const CreateYourLook()
                                                : const CreateManLook();
                                          },
                                        ),
                                      );
                                    }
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
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(top: 4.0),
            child: Column(
              children: [
                const SizedBox(height: 10),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.54,
                  width: double.maxFinite,
                  child: SmartFaceCamera(
                    indicatorAssetImage: "Assets/Png/face.png",
                    indicatorShape: IndicatorShape.image,
                    showControls: false,
                    controller: controller,
                    messageBuilder: (context, face) {
                      if (face == null) {
                        return Padding(
                          padding: const EdgeInsets.all(30),
                          child: Image.asset("Assets/Png/face.png"),
                        );
                      }
                      if (!face.wellPositioned) {
                        return Padding(
                          padding: const EdgeInsets.all(30),
                          child: Image.asset("Assets/Png/face.png"),
                        );
                      }
                      return const SizedBox.shrink();
                    },
                  ),
                ),
                const Spacer(),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.12,
                  width: MediaQuery.of(context).size.width * 0.95,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Start shooting under bright light!",
                        style: GoogleFonts.manrope(
                          color: notifier.mainTextColor,
                          fontSize: 25,
                          fontWeight: FontWeight.w500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 5),
                      Text(
                        "But that you may see whence all this error is born of those who accuse pleasure and praise pain",
                        style: GoogleFonts.manrope(
                          color: notifier.descriptionText,
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 2,
                      ),
                      const SizedBox(height: 5),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(0, 6, 0, 2),
                  child: Container(
                    height: MediaQuery.of(context).size.height * 0.19,
                    width: double.maxFinite,
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.only(
                        topRight: Radius.circular(35),
                        topLeft: Radius.circular(35),
                      ),
                      color: notifier.isDark
                          ? const Color(0xfff8f8f8).withOpacity(0.10)
                          : const Color(0xfff8f8f8),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 20),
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
                              Checkbox(
                                activeColor: notifier.primaryColor,
                                side: BorderSide(
                                  color: notifier.borderColor,
                                  width: 1,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(4),
                                ),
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
                                  borderRadius: BorderRadius.circular(4),
                                ),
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
                          padding: const EdgeInsets.fromLTRB(4, 0, 4, 5),
                          child: GestureDetector(
                            onTap: () {
                              setState(
                                    () {
                                  if (_isWomenChecked == true) {
                                    Navigator.push(context, MaterialPageRoute(
                                      builder: (context) {
                                        return const CreateYourLook();
                                      },
                                    ));
                                  } else if (_isManChecked) {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) {
                                          return const CreateManLook();
                                        },
                                      ),
                                    );
                                  } else {
                                    ScaffoldMessenger.of(context)
                                        .showSnackBar(
                                      SnackBar(
                                        duration: const Duration(seconds: 2),
                                        elevation: 0,
                                        backgroundColor: Colors.transparent,
                                        padding: const EdgeInsets.fromLTRB(
                                            20, 5, 20, 5),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                          BorderRadius.circular(50),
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
                                },
                              );
                            },
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(8, 5, 8, 0),
                              child: Container(
                                height: 55,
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
                        ),
                        const SizedBox(height: 5),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}

extension on Face {
  bool get wellPositioned => true;
}
