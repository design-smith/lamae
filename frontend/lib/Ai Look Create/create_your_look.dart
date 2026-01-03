import 'dart:async';

import 'package:blur/blur.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import 'package:salontreand/Variables/dark_light_color.dart';

class CreateYourLook extends StatefulWidget {
  const CreateYourLook({super.key});

  @override
  State<CreateYourLook> createState() => _CreateYourLookState();
}

class _CreateYourLookState extends State<CreateYourLook> {
  late ColorProvider notifier;
  int? selectedIndex;
  bool openContainer = false;
  bool isForWomanSelected = false;
  bool isForManSelected = false;
  int? selectedIndex1;
  int? selectedIndex2;
  int? selectedIndex3;
  String selectImage = 'Assets/Png/scanner_girl.jpg';
  int selectedMethod = 1;
  bool removeImportButton = false;
  bool openColorListCon = false;
  Color? selectedColor;

  XFile? selectedImage;
  ImagePicker picker = ImagePicker();

  Future pickedImage(ImageSource sources) async {
    try {
      final picked = await picker.pickImage(source: sources);
      setState(() {
        if (picked != null) {
          selectedImage = picked;
        } else {
          //debugPrint("did not pick an image!!");
        }
      });
    } catch (e) {
      //debugPrint("======================= ${e.toString()}");
    }
  }

  double _percent = 0.0;

  @override
  void initState() {
    super.initState();

    Timer.periodic(const Duration(milliseconds: 100), (timer) {
      if (_percent < 1.0) {
        setState(() {
          _percent = (_percent + 0.01).clamp(0.1, 1.0); // Clamp to [0.0, 1.0]
        });
      } else {
        timer.cancel();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    notifier = Provider.of<ColorProvider>(context, listen: true);
    return Scaffold(
      backgroundColor: notifier.getBackgroundColor,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 5),
            child: Container(
              height: MediaQuery.of(context).size.height * 0.67,
              width: double.maxFinite,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(35),
                image: DecorationImage(
                  alignment: Alignment.topCenter,
                  image: AssetImage(selectImage),
                  fit: BoxFit.cover,
                ),
              ),
              child: Stack(
                alignment: AlignmentDirectional.topEnd,
                children: [
                  Column(
                    children: [
                      SafeArea(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(6, 2, 6, 0),
                          child: SizedBox(
                            height: 110,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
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
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: notifier.borderColor,
                                        width: 0.5,
                                      ),
                                    ),
                                    child: Center(
                                      child: SvgPicture.asset(
                                        "Assets/Svgs/arrow_left.svg",
                                        height: 25,
                                        width: 25,
                                        colorFilter: const ColorFilter.mode(
                                          Colors.black,
                                          BlendMode.srcIn,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                StatefulBuilder(
                                  builder: (context, setState) {
                                    return GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          openContainer =
                                              true; // Toggle the container's open/close state
                                        });
                                      },
                                      child: Stack(
                                        children: [
                                          // Main Container
                                          Container(
                                            width: 140,
                                            height: 43,
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(30),
                                                color: Colors.white),
                                            child: Center(
                                              child: Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  const SizedBox(width: 10),
                                                  SvgPicture.asset(
                                                    "Assets/Svgs/Person.svg",
                                                    width: 20,
                                                    height: 20,
                                                    colorFilter:
                                                        const ColorFilter.mode(
                                                      Colors.black,
                                                      BlendMode.srcIn,
                                                    ),
                                                  ),
                                                  const SizedBox(width: 5),
                                                  Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            top: 4.0),
                                                    child: Center(
                                                      child: Text(
                                                        isForManSelected
                                                            ? "For Man"
                                                            : "For Woman",
                                                        style:
                                                            GoogleFonts.manrope(
                                                          color: notifier
                                                              .descriptionText,
                                                          fontSize: 13,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  const Spacer(),
                                                  Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                      top: 4.0,
                                                    ),
                                                    child: SvgPicture.asset(
                                                      "Assets/Svgs/arrow-down.svg",
                                                      width: 20,
                                                      height: 20,
                                                      colorFilter:
                                                          const ColorFilter
                                                              .mode(
                                                        Colors.black,
                                                        BlendMode.srcIn,
                                                      ),
                                                    ),
                                                  ),
                                                  const SizedBox(width: 10),
                                                ],
                                              ),
                                            ),
                                          ),
                                          openContainer == true
                                              ? genderContainer()
                                              : const Text(""),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                                const Spacer(),
                                // --------------------- Color Container --------------
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      openColorListCon = true;
                                    });
                                  },
                                  child: selectedColorContainer(),
                                ),
                                const SizedBox(width: 5),
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      Navigator.pushReplacement(context,
                                          MaterialPageRoute(
                                        builder: (context) {
                                          return const CreateYourLook();
                                        },
                                      ));
                                    });
                                  },
                                  child: Container(
                                    width: 45,
                                    height: 45,
                                    decoration: const BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Colors.white,
                                    ),
                                    child: Center(
                                      child: SvgPicture.asset(
                                        "Assets/Svgs/Refresh.svg",
                                        height: 40,
                                        width: 40,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 5),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const Spacer(),
                      Row(
                        children: [
                          const SizedBox(width: 10),
                          removeImportButton == false
                              ? GestureDetector(
                                  onTap: () {
                                    setState(
                                      () {
                                        showModalBottomSheet(
                                          shape: const RoundedRectangleBorder(
                                            borderRadius: BorderRadius.only(
                                              topLeft: Radius.circular(35),
                                              topRight: Radius.circular(35),
                                            ),
                                          ),
                                          elevation: 0,
                                          backgroundColor:
                                              notifier.getBackgroundColor,
                                          context: context,
                                          builder: (context) {
                                            return SizedBox(
                                              width: double.maxFinite,
                                              height: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.18,
                                              child: Column(
                                                children: [
                                                  Center(
                                                    child: Padding(
                                                      padding:
                                                          const EdgeInsets.all(
                                                        5.0,
                                                      ),
                                                      child: Container(
                                                        height: 2,
                                                        width: 30,
                                                        color: notifier
                                                            .borderColor,
                                                      ),
                                                    ),
                                                  ),
                                                  const SizedBox(height: 20),
                                                  SizedBox(
                                                    width: double.maxFinite,
                                                    height: 60,
                                                    child: Center(
                                                      child: ListView.builder(
                                                        shrinkWrap: true,
                                                        scrollDirection:
                                                            Axis.horizontal,
                                                        itemCount: 4,
                                                        itemBuilder:
                                                            (context, index) {
                                                          return _bottomSheetForAssets(
                                                            index,
                                                          );
                                                        },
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
                                  },
                                  child: Container(
                                    width: MediaQuery.of(context).size.width *
                                        0.60,
                                    height: 55,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(30),
                                      color: notifier.primaryColor,
                                    ),
                                    child: Center(
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          SvgPicture.asset(
                                            "Assets/Svgs/Upload.svg",
                                            height: 25,
                                            width: 25,
                                          ),
                                          const SizedBox(width: 8),
                                          Text(
                                            "Import hairstyle",
                                            style: GoogleFonts.manrope(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w600,
                                              fontSize: 14,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                )
                              : const Text(""),
                          const Spacer(),
                          Container(
                            width: 55,
                            height: 55,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color:
                                  notifier.isDark ? Colors.black : Colors.white,
                            ),
                            child: Center(
                              child: SvgPicture.asset(
                                "Assets/Svgs/Save.svg",
                                height: 30,
                                width: 30,
                                colorFilter: ColorFilter.mode(
                                  notifier.mainTextColor,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 5),
                          Container(
                            width: 55,
                            height: 55,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color:
                                  notifier.isDark ? Colors.black : Colors.white,
                            ),
                            child: Center(
                              child: SvgPicture.asset(
                                "Assets/Svgs/Upload.svg",
                                height: 30,
                                width: 30,
                                colorFilter: ColorFilter.mode(
                                  notifier.mainTextColor,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 5),
                        ],
                      ),
                      const SizedBox(height: 10),
                    ],
                  ),
                  openColorListCon
                      ? Positioned(
                          right: 61, top: 45, child: colorPickerContainer())
                      : const Text(""),
                ],
              ),
            ),
          ),
          const SizedBox(height: 15),
          SizedBox(
            height: 55,
            width: double.maxFinite,
            child: Padding(
              padding: const EdgeInsets.only(left: 8, right: 8),
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                shrinkWrap: true,
                itemCount: hairStyleList.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectImage = hairStyleList[index];
                        selectedIndex = index; // Update selected index
                      });
                    },
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(4, 0, 4, 0),
                      child: Container(
                        width: 120,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50),
                          border: Border.all(
                            color: selectedIndex == index
                                ? Colors
                                    .transparent // Selected container border color
                                : notifier.borderColor,
                            width: 0.5,
                          ),
                          color: selectedIndex == index
                              ? notifier.isDark
                                  ? const Color(0xfff8f8f8).withOpacity(0.10)
                                  : const Color(0xfff8f8f8)
                              : Colors.transparent,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(4, 0, 8, 0),
                          child: Row(
                            children: [
                              Container(
                                width: 48,
                                height: 48,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  image: DecorationImage(
                                    image: AssetImage(hairStyleList[index]),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 5),
                              SizedBox(
                                width: 50,
                                child: Text(
                                  hairstyles[index],
                                  style: GoogleFonts.manrope(
                                    color: selectedIndex == index
                                        ? notifier.mainTextColor
                                        : notifier.descriptionText,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              GestureDetector(
                onTap: () {
                  setState(() {
                    selectedMethod = 1; // Show long hairstyles
                  });
                },
                child: SizedBox(
                  width: MediaQuery.of(context).size.width * 0.33,
                  height: 20,
                  child: Center(
                    child: Text(
                      'Short hair',
                      style: GoogleFonts.manrope(
                        color: selectedMethod == 1
                            ? notifier.mainTextColor
                            : notifier.descriptionText,
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                      ),
                    ),
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    selectedMethod = 2; // Show long hairstyles
                  });
                },
                child: SizedBox(
                  width: MediaQuery.of(context).size.width * 0.33,
                  height: 20,
                  child: Center(
                    child: Text(
                      'Medium hair',
                      style: GoogleFonts.manrope(
                        color: selectedMethod == 2
                            ? notifier.mainTextColor
                            : notifier.descriptionText,
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                      ),
                    ),
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    selectedMethod = 3; // Show long hairstyles
                  });
                },
                child: SizedBox(
                  width: MediaQuery.of(context).size.width * 0.33,
                  height: 20,
                  child: Center(
                    child: Text(
                      'Long hair',
                      style: GoogleFonts.manrope(
                        color: selectedMethod == 3
                            ? notifier.mainTextColor
                            : notifier.descriptionText,
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          // SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.fromLTRB(15, 15, 15, 0),
            child: SizedBox(
              width: double.maxFinite,
              child: SvgPicture.asset(
                "Assets/Svgs/Line.svg",
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 20),
          buildHairStyleList(),
        ],
      ),
    );
  }

  Widget shortHairContainer(int index) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectImage = shortHairStyle[index];
          selectedIndex3 = index;
        });
      },
      child: SizedBox(
        width: 100,
        child: Column(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage(
                          shortHairStyle[index],
                        ),
                        fit: BoxFit.cover,
                        alignment: Alignment.topCenter),
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                selectedIndex3 == index
                    ? Container(
                        height: 50,
                        width: 50,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          // Optional: Add a background color for the circle if desired
                          color: Colors.transparent,
                        ),
                        child: Blur(
                          borderRadius: BorderRadius.circular(50),
                          alignment: Alignment.center,
                          blur: 5,
                          // Blur effect
                          blurColor: Colors.transparent,
                          colorOpacity: 0.10,
                          overlay: SvgPicture.asset(
                            "Assets/Svgs/true_circle.svg", // SVG overlay image
                            width: 25,
                            height: 25,
                          ),
                          child: const Text(""),
                        ),
                      )
                    : const SizedBox.shrink(),
              ],
            ),
            const SizedBox(height: 5),
            Text(
              shortHairstylesForGirls[index],
              style: GoogleFonts.manrope(
                color: notifier.mainTextColor,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget mediumHairContainer(int index) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectImage = mediumHairStyle[index];
          selectedIndex2 = index;
        });
      },
      child: SizedBox(
        width: 100,
        child: Column(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage(
                          mediumHairStyle[index],
                        ),
                        fit: BoxFit.cover,
                        alignment: Alignment.topCenter),
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                selectedIndex2 == index
                    ? Container(
                        height: 50,
                        width: 50,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          // Optional: Add a background color for the circle if desired
                          color: Colors.transparent,
                        ),
                        child: Blur(
                          borderRadius: BorderRadius.circular(50),
                          alignment: Alignment.center,
                          blur: 5,
                          // Blur effect
                          blurColor: Colors.transparent,
                          colorOpacity: 0.10,
                          overlay: SvgPicture.asset(
                            "Assets/Svgs/true_circle.svg", // SVG overlay image
                            width: 25,
                            height: 25,
                          ),
                          child: const Text(""),
                        ),
                      )
                    : const SizedBox.shrink(),
              ],
            ),
            const SizedBox(height: 5),
            Text(
              mediumHairstyleName[index],
              style: GoogleFonts.manrope(
                color: notifier.mainTextColor,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget longHairContainer(int index) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectImage = longHairStyle[index];
          selectedIndex1 = index;
        });
      },
      child: SizedBox(
        width: 100,
        child: Column(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                // The image container
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(longHairStyle[index]), // Image path
                      fit: BoxFit.cover,
                      alignment: Alignment.topCenter,
                    ),
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),

                // Conditional overlay when selected
                selectedIndex1 == index
                    ? Container(
                        height: 50,
                        width: 50,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          // Optional: Add a background color for the circle if desired
                          color: Colors.transparent,
                        ),
                        child: Blur(
                          borderRadius: BorderRadius.circular(50),
                          alignment: Alignment.center,
                          blur: 5,
                          // Blur effect
                          blurColor: Colors.transparent,
                          colorOpacity: 0.10,
                          overlay: SvgPicture.asset(
                            "Assets/Svgs/true_circle.svg", // SVG overlay image
                            width: 25,
                            height: 25,
                          ),
                          child: const Text(""),
                        ),
                      )
                    : const SizedBox.shrink(), // Empty space when not selected
              ],
            ),
            const SizedBox(height: 5),

            // Display name of the hairstyle below the image
            Text(
              longHairstyleName[index], // Hairstyle name
              style: GoogleFonts.manrope(
                color: notifier.mainTextColor, // Text color from notifier
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget buildHairStyleList() {
    switch (selectedMethod) {
      case 1:
        return SizedBox(
          height: 130,
          width: double.maxFinite,
          child: ListView.builder(
            itemCount: shortHairStyle.length,
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.all(2.0),
                child: shortHairContainer(index),
              );
            },
          ),
        );

      case 2:
        return SizedBox(
          height: 130,
          width: double.maxFinite,
          child: ListView.builder(
            itemCount: mediumHairStyle.length,
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.all(2.0),
                child: mediumHairContainer(index),
              );
            },
          ),
        );

      case 3:
        return SizedBox(
          height: 130,
          width: double.maxFinite,
          child: ListView.builder(
            itemCount: longHairStyle.length,
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.all(2.0),
                child: longHairContainer(index),
              );
            },
          ),
        );

      default:
        return const Text("");
    }
  }

  Widget _bottomSheetForAssets(int index) {
    return GestureDetector(
      onTap: () {
        setState(
          () {
            index == 0
                ? pickedImage(ImageSource.camera).then(
                    (value) {
                      Navigator.pop(context..debugDoingBuild);
                    },
                  )
                : null;
            index == 1
                ? setState(() {
                    Navigator.pop(context);
                    showDialog(
                      context: context,
                      builder: (context) {
                        return Padding(
                          padding: EdgeInsets.only(
                              top: MediaQuery.of(context).size.height * 0.42,
                              bottom: MediaQuery.of(context).size.height * 0.42,
                              left: 15,
                              right: 15),
                          child: Card(
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15)),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                const SizedBox(width: 20),
                                SvgPicture.asset(
                                  "Assets/Svgs/ImageCancle.svg",
                                  width: 65,
                                  height: 65,
                                ),
                                const SizedBox(width: 10),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      "Filename_123.jpg",
                                      style: GoogleFonts.manrope(
                                        fontSize: 16,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    Text(
                                      "500KB . 3 Second lect",
                                      style: GoogleFonts.manrope(
                                        fontSize: 14,
                                        color: Colors.grey,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                                const Spacer(),
                                CircularPercentIndicator(
                                  arcType: ArcType.FULL,
                                  // Semi-circle progress
                                  radius: 40.0,
                                  lineWidth: 8.0,
                                  animation: true,
                                  // Disable built-in animation as we're manually updating
                                  startAngle: 0,
                                  percent: _percent,
                                  // The dynamic percent value
                                  animationDuration: 4000,
                                  onAnimationEnd: () {
                                    setState(() {
                                      Navigator.pop(context);
                                      selectImage =
                                          "Assets/Png/Grid-Photo14.jpg";
                                      removeImportButton = true;
                                    });
                                  },
                                  center: Text(
                                    "${(_percent * 100).toStringAsFixed(0)}%",
                                    // Show live percentage
                                    style: GoogleFonts.manrope(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15.0,
                                    ),
                                  ),
                                  circularStrokeCap: CircularStrokeCap.round,
                                  progressColor: notifier.primaryColor,
                                ),
                                const SizedBox(width: 15),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  })
                : null;
            index == 2 ? Navigator.pop(context) : null;
            index == 3 ? Navigator.pop(context) : null;
          },
        );
      },
      child: SizedBox(
        height: 55,
        width: 80,
        child: ListTile(
          contentPadding: EdgeInsets.zero,
          minVerticalPadding: 0,
          title: Container(
            width: 55,
            height: 55,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: assetContainerColorForPhotos[index],
            ),
            child: Center(
              child: SvgPicture.asset(
                assetSvgIconsForPhotos[index],
              ),
            ),
            // color: Colors.blue,
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 5.0),
            child: Text(
              assetNamesForPhotos[index],
              textAlign: TextAlign.center,
              style: GoogleFonts.manrope(
                color: notifier.descriptionText,
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget genderContainer() {
    return Container(
      width: 170,
      height: 100,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: Colors.white,
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            // 'For Woman' Option
            GestureDetector(
              onTap: () {
                setState(() {
                  isForWomanSelected = true;
                  isForManSelected = false;
                  openContainer = false;
                });
              },
              child: StatefulBuilder(
                builder: (context, setState) {
                  return Row(
                    children: [
                      SvgPicture.asset("Assets/Svgs/Person.svg"),
                      const SizedBox(width: 5),
                      Text(
                        "For Woman",
                        style: GoogleFonts.manrope(
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                          fontSize: 13,
                        ),
                      ),
                      const Spacer(),
                      Checkbox(
                        value: isForWomanSelected,
                        onChanged: (value) {
                          setState(() {
                            isForWomanSelected = value!;
                            if (isForWomanSelected) {
                              isForManSelected = false;
                            }
                            openContainer = false;
                          });
                        },
                      ),
                    ],
                  );
                },
              ),
            ),
            GestureDetector(
              onTap: () {
                setState(() {
                  isForManSelected = true;
                  isForWomanSelected = false;
                  openContainer = false;
                });
              },
              child: StatefulBuilder(
                builder: (context, setState) {
                  return Row(
                    children: [
                      SvgPicture.asset("Assets/Svgs/Person.svg"),
                      const SizedBox(width: 5),
                      Text(
                        "For Man",
                        style: GoogleFonts.manrope(
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                          fontSize: 13,
                        ),
                      ),
                      const Spacer(),
                      Checkbox(
                        value: isForManSelected,
                        onChanged: (value) {
                          setState(() {
                            isForManSelected = value!;
                            if (isForManSelected) {
                              isForWomanSelected = false;
                            }
                          });
                        },
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget colorPickerContainer() {
    return Container(
      width: 45,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
      ),
      child: ListView.builder(
        shrinkWrap: true,
        scrollDirection: Axis.vertical,
        itemCount: hairColorList.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedColor =
                    hairColorList[index]; // Store the selected color
                openColorListCon = false; // Close the color picker
              });
            },
            child: Container(
              margin: const EdgeInsets.all(2),
              width: 35,
              height: 35,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: hairColorList[index], // Color of the circle
              ),
            ),
          );
        },
      ),
    );
  }

  Widget selectedColorContainer() {
    return Container(
      width: 45,
      height: 45,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: selectedColor ?? Colors.white, // Use selected color
      ),
      child: selectedColor == null
          ? Center(
              child: SvgPicture.asset(
                "Assets/Svgs/Color.svg", // SVG icon when no color is selected
                height: 30,
                width: 30,
              ),
            )
          : Center(
              child: SvgPicture.asset(
                "Assets/Svgs/true_circle.svg", // SVG icon when no color is selected
                height: 25,
                width: 25,
                colorFilter:
                    const ColorFilter.mode(Colors.white, BlendMode.srcIn),
              ),
            ), // Empty container for the selected color
    );
  }
}

List<Color> hairColorList = [
  const Color(0xFF9B111E), // Bright Red
  const Color(0xFFB28D5D), // Dark Blonde
  const Color(0xFF7B4B3A), // Chestnut Brown
  const Color(0xFF1C1C1C), // Black
  const Color(0xFF9B111E), // Bright Red
  const Color(0xFF9B111E).withOpacity(0.10), // Bright Red
  const Color(0xFF2F4F4F), // Ash Brown
  const Color(0xFFC0C0C0), // Silver (Gray hair)
];

// Hairstyle constants
List<String> hairStyleList = [
  "Assets/Png/hairstyle_01.jpg",
  "Assets/Png/hairstyle_02.jpg",
  "Assets/Png/hairstyle_03.jpg",
  "Assets/Png/hairstyle_04.jpg",
  "Assets/Png/hairstyle_05.jpg",
];

List<String> hairstyles = ['Straight', 'Wavy', 'Curly', 'Braids', 'Bun'];

List<String> shortHairstylesForGirls = [
  "Pixie Cut",
  "Bob Cut",
  "Lob (Long Bob)",
  "Buzz Cut",
  "Undercut",
  "Shag Cut",
  "Blunt Cut",
  "Asymmetrical Bob",
  "Curly Pixie",
  "Stacked Bob"
];

List<String> longHairStyle = [
  "Assets/Png/long1.jpg",
  "Assets/Png/long2.jpg",
  "Assets/Png/long3.jpg",
  "Assets/Png/long4.jpg",
  "Assets/Png/long5.jpg",
  "Assets/Png/long1.jpg",
  "Assets/Png/long2.jpg",
  "Assets/Png/long3.jpg",
  "Assets/Png/long4.jpg",
  "Assets/Png/long5.jpg",
];

List<String> mediumHairStyle = [
  "Assets/Png/medium2.jpg",
  "Assets/Png/medium5.jpg",
  "Assets/Png/medium1.jpg",
  "Assets/Png/medium3.jpg",
  "Assets/Png/medium4.jpg",
  "Assets/Png/medium2.jpg",
  "Assets/Png/medium1.jpg",
  "Assets/Png/medium5.jpg",
  "Assets/Png/medium3.jpg",
  "Assets/Png/medium4.jpg",
];

List<String> shortHairStyle = [
  "Assets/Png/short1.jpg",
  "Assets/Png/short2.jpg",
  "Assets/Png/short3.jpg",
  "Assets/Png/short4.jpg",
  "Assets/Png/short5.jpg",
  "Assets/Png/short1.jpg",
  "Assets/Png/short2.jpg",
  "Assets/Png/short3.jpg",
  "Assets/Png/short4.jpg",
  "Assets/Png/short5.jpg",
];

List<String> mediumHairstyleName = [
  "Wavy Hair",
  "Straight Hair",
  "Layered Bob",
  "Curly Hair",
  "Blunt Cut",
  "Side-Swept Waves",
  "Beachy Waves",
  "Textured Lob",
  "Shaggy Hair",
  "Pixie Cut"
];

List<String> longHairstyleName = [
  "Loose Waves",
  "Straight Hair",
  "Layered Hair",
  "Curls",
  "Braided Hair",
  "Ponytail",
  "Side Swept Curls",
  "Beachy Waves",
  "Fishtail Braid",
  "Straight with Fringe"
];

List<String> assetSvgIconsForPhotos = [
  "Assets/Svgs/assetIcon01.svg",
  "Assets/Svgs/assetIcon02.svg",
  "Assets/Svgs/google_photo_icon.svg",
  "Assets/Svgs/snapchat_icon.svg",
];

List<String> assetNamesForPhotos = [
  "Camera",
  "Gallery",
  "Google photo",
  "Snapchat",
];

List<Color> assetContainerColorForPhotos = [
  const Color(0XFFFF9B9B),
  const Color(0XFFB3FF78),
  const Color(0XFFF0B2FF),
  const Color(0XFFFFF7B2),
];
