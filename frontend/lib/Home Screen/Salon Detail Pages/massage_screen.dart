import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:salontreand/Variables/dark_light_color.dart';

import 'package:salontreand/Massage_Page/message_galary_page.dart';
import 'package:salontreand/Massage_Page/message_screenfor_massage.dart';

class MassageScreen extends StatefulWidget {
  const MassageScreen({super.key});

  @override
  State<MassageScreen> createState() => _MassageScreenState();
}

class _MassageScreenState extends State<MassageScreen> {
  late ColorProvider notifier;
  int selectedIndex = 0;

  XFile? selectImage;
  ImagePicker picker = ImagePicker();

  Future pickedImage(ImageSource sources) async {
    try {
      final picked = await picker.pickImage(source: sources);
      setState(() {
        if (picked != null) {
          selectImage = picked;
        } else {
          //debugPrint("did not pick an image!!");
        }
      });
    } catch (e) {
      //debugPrint(" ======================= ${e.toString()}");
    }
  }

  @override
  Widget build(BuildContext context) {
    notifier = Provider.of<ColorProvider>(context, listen: true);
    return Scaffold(
      backgroundColor: notifier.getBackgroundColor,
      appBar : PreferredSize(
        preferredSize: const Size.fromHeight(90),
        child: SafeArea(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  // notifier.getBackgroundColor,
                  notifier.getBackgroundColor.withOpacity(0.60),
                  notifier.getBackgroundColor.withOpacity(0.40),
                  notifier.getBackgroundColor.withOpacity(0.20),
                ],
                tileMode: TileMode.clamp,
                begin: Alignment.center,
                end: AlignmentDirectional.bottomCenter,
              ),
              boxShadow: [
                BoxShadow(
                  blurRadius: 50,
                  spreadRadius: 30,
                  blurStyle: BlurStyle.normal,
                  color: notifier.getBackgroundColor.withOpacity(0.60),
                ),
              ],
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          Navigator.pop(context);
                        });
                      },
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.only(left: 8, right: 6),
                          child: SvgPicture.asset(
                            "Assets/Svgs/arrow_left.svg",
                            colorFilter: ColorFilter.mode(notifier.mainTextColor, BlendMode.srcIn),
                            height : 30,
                            width : 30,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 200,
                      // height: 50,
                      child: Center(
                        child: ListTile(
                          horizontalTitleGap: 10,
                          contentPadding: EdgeInsets.zero,
                          leading: Container(
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              image: DecorationImage(
                                image: AssetImage("Assets/Image/amelia_kerr.jpg"),
                                fit: BoxFit.cover,
                              ),
                            ),
                            height: 50,
                            width: 50,
                          ),
                          title: Text(
                           "Amelia Kerr",
                            style: GoogleFonts.manrope(
                              color: notifier.mainTextColor,
                              fontWeight: FontWeight.w700,
                              fontSize: 18,
                            ),
                          ),
                          subtitle: Text(
                            "Online",
                            style: GoogleFonts.manrope(
                              color: notifier.descriptionText,
                              fontWeight: FontWeight.w400,
                              fontSize: 15,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const Spacer(),
                    SizedBox(
                      child: Row(
                        children: [
                          Center(
                            child: Container(
                              height: 45,
                              width: 45,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                    width: 0.5,
                                    color: notifier.borderColor,
                                    strokeAlign: BorderSide.strokeAlignOutside),
                              ),
                              child: Center(
                                child: SvgPicture.asset(
                                  "Assets/Svgs/call_bold.svg",
                                  colorFilter: ColorFilter.mode(notifier.mainTextColor, BlendMode.srcIn),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 7),
                          Center(
                            child: Container(
                              height: 45,
                              width: 45,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                    width: 0.5,
                                    color: notifier.borderColor,
                                    strokeAlign: BorderSide.strokeAlignOutside),
                              ),
                              child: Center(
                                child: SvgPicture.asset(
                                  "Assets/Svgs/005_VideoCallIcon.svg",
                                  colorFilter: ColorFilter.mode(notifier.mainTextColor, BlendMode.srcIn),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                        ],
                      ),
                    ),
                  ],
                ),
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.38,
                        height: 0.5,
                        child: SvgPicture.asset(
                          "Assets/Svgs/Line.svg",
                          fit: BoxFit.cover,
                        ),
                      ),
                      Text(
                        " Today 02:15pm ",
                        style: GoogleFonts.manrope(
                          color: notifier.descriptionText,
                          fontWeight: FontWeight.w300,
                          fontSize: 13,
                        ),
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.38,
                        height: 0.5,
                        child: SvgPicture.asset(
                          "Assets/Svgs/Line.svg",
                          fit: BoxFit.cover,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body : Stack(
        alignment: AlignmentDirectional.bottomEnd,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(0,10,0,0),
            child: Container(
              width: double.maxFinite,
              decoration:  BoxDecoration(
                image: DecorationImage(
                  image: const AssetImage("Assets/Png/chat_background.jpg"),
                  fit: BoxFit.cover,
                  opacity: notifier.isDark ? 0.10 : 0.90,
                ),
              ),
              child: SizedBox(
                height: MediaQuery.of(context).size.height * 0.84,
                child: SingleChildScrollView(
                  primary: true,
                  physics: const BouncingScrollPhysics(),
                  child: Padding(
                    padding: MediaQuery.of(context).viewPadding.flipped,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        _recieveMassageContainer("Hi, Amelia Kerr here!!"),
                        _sendMassageContainer("Hey, what’s up?"),
                        _recieveMassageContainer(
                            "Not much, just finished work. What about you?"),
                        _sendMassageContainer(
                            "Just chilling, watching some Netflix. Did you have a good day?"),
                        _recieveMassageContainer(
                            "Yeah, it was alright. Busy, but good. How’s your show going?"),
                        _sendMassageContainer(
                            "It’s getting intense! You should watch it with me sometime."),
                        _typingReceiver("• • •"),
                        const SizedBox(height: 50),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          Container(
                decoration: BoxDecoration(
                  color: notifier.getBackgroundColor.withOpacity(0.90),
                  boxShadow: [
                    BoxShadow(
                      color: notifier.getBackgroundColor.withOpacity(0.40),
                      blurRadius: 30,
                      spreadRadius: 10,
                      blurStyle: BlurStyle.normal,
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.only(top: 5,bottom: 8,right: 8,left: 8),
                  child: Container(
                    height: MediaQuery.of(context).size.height * 0.062,
                    width: double.maxFinite,
                    decoration: BoxDecoration(
                      // color: notifier.getBackgroundColor.withOpacity(0.20),

                      border: Border.all(
                        color: notifier.borderColor,
                        width: 0.5,
                        strokeAlign: BorderSide.strokeAlignOutside,
                        style: BorderStyle.solid,
                      ),
                      borderRadius: BorderRadius.circular(45),
                    ),
                    child: selectedIndex == 0 ? Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const SizedBox(width: 15),
                        GestureDetector(
                          onTap: () {
                            setState(() {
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
                                    height:
                                    MediaQuery.of(context).size.height *
                                        0.18,
                                    child: Column(
                                      children: [
                                        Center(
                                          child: Padding(
                                            padding:
                                            const EdgeInsets.all(5.0),
                                            child: Container(
                                              height: 2,
                                              width: 30,
                                              color: notifier.borderColor,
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
                                              itemCount: 5,
                                              itemBuilder:
                                                  (context, index) {
                                                return _bottomSheetForAssets(index);
                                              },
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                  );
                                },
                              );
                            });
                          },
                          child: SvgPicture.asset(
                            "Assets/Svgs/Link Icon.svg",
                            colorFilter: ColorFilter.mode(notifier.mainTextColor, BlendMode.srcIn),
                            width: 23,
                            height: 23,
                          ),
                        ),
                        const SizedBox(width: 10),
                        SvgPicture.asset(
                          "Assets/Svgs/Gallary Icon.svg",
                          colorFilter: ColorFilter.mode(notifier.mainTextColor, BlendMode.srcIn),
                          width: 21,
                          height: 21,
                        ),
                        const SizedBox(width: 20),
                        SizedBox(
                          width: 150,
                          height: 60,
                          child: Center(
                            child: TextField(
                              decoration: InputDecoration(
                                border: InputBorder.none,
                                hintText: "Type your message...",
                                hintStyle: GoogleFonts.manrope(
                                  color: notifier.descriptionText,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              style: GoogleFonts.manrope(
                                color: notifier.mainTextColor,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                        const Spacer(),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedIndex = 1;
                            });
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(2.0),
                            child: Container(
                              height: 55,
                              width: 55,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: notifier.isDark ? const Color(0xfff8f8f8).withOpacity(0.20) : Colors.black,
                              ),
                              child: Center(
                                child: SvgPicture.asset(
                                  "Assets/Svgs/Microphone.svg",
                                  colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
                                  width: 25,
                                  height: 25,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ) : Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const SizedBox(width: 20),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedIndex = 0;
                            });
                          },
                          child: SvgPicture.asset(
                            "Assets/Svgs/Delete_Dustbin.svg",
                            colorFilter: ColorFilter.mode(notifier.mainTextColor, BlendMode.srcIn),
                            width: MediaQuery.of(context).size.width * 0.04,
                            height: 23,
                          ),
                        ),
                        const SizedBox(width: 10),
                        SizedBox(
                          width: MediaQuery.of(context).size.width * 0.65,
                          height: 35,
                          child: SvgPicture.asset(
                            "Assets/Svgs/voice-recording.svg",
                            fit: BoxFit.cover,
                          ),
                        ),
                        // Spacer(),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedIndex = 0;
                            });
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(2.0),
                            child: Container(
                              height: 55,
                              width: 55,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: notifier.primaryColor.withOpacity(0.80),
                              ),
                              child: Center(
                                child: SvgPicture.asset(
                                  "Assets/Svgs/Microphone.svg",
                                  colorFilter:  const ColorFilter.mode(
                                    Colors.black,
                                    BlendMode.srcIn,
                                  ),
                                  width: 25,
                                  height: 25,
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
    );
  }

  Widget _recieveMassageContainer(String massage) {
    return Padding(
      padding: const EdgeInsets.only(top: 10.0),
      child: SizedBox(
        child: ListTile(
          leading: Padding(
            padding: const EdgeInsets.only(top: 15.0),
            child: Container(
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                image: DecorationImage(
                  image: AssetImage("Assets/Image/amelia_kerr.jpg"),
                  fit: BoxFit.cover,
                ),
              ),
              height: 50,
              width: 50,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 4.0, bottom: 3),
                    child: Container(
                      height: 8,
                      width: 8,
                      decoration: BoxDecoration(
                        color: notifier.primaryColor,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white,
                          style: BorderStyle.solid,
                          strokeAlign: BorderSide.strokeAlignOutside,
                          width: 0.5,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          title: Wrap(
            children: [
              Container(
                decoration: BoxDecoration(
                  color : notifier.isDark
                      ? Colors.black.withOpacity(0.70)
                      : const Color(0xffffffff).withOpacity(0.90),
                  borderRadius: const BorderRadius.only(
                      bottomRight: Radius.circular(25),
                      topLeft: Radius.circular(25),
                      topRight: Radius.circular(25)),
                ),
                child: Wrap(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 15, 15, 15),
                      child: Text(
                        massage,
                        style: GoogleFonts.manrope(
                          color: notifier.mainTextColor,
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 10.0),
            child: Text(
              "17:45 Pm",
              style: GoogleFonts.manrope(
                color: notifier.descriptionText,
                fontSize: 13,
                fontWeight: FontWeight.w300,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _sendMassageContainer(String massage) {
    return Padding(
      padding: const EdgeInsets.only(top: 10, left: 30),
      child: SizedBox(
        child: ListTile(
          title: Wrap(
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: Container(
                  decoration: BoxDecoration(
                    color: notifier.primaryColor,
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(25),
                      topLeft: Radius.circular(25),
                      topRight: Radius.circular(25),
                    ),
                  ),
                  child: Wrap(
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 15, 15, 15),
                        child: Text(
                          massage,
                          style: GoogleFonts.manrope(
                            color: Colors.black,
                            // color: notifier.mainTextColor,
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.end,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          subtitle: Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.only(top: 10.0),
              child: Text(
                "17:45 Pm",
                style: GoogleFonts.manrope(
                  color: notifier.descriptionText,
                  fontSize: 13,
                  fontWeight: FontWeight.w300,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _typingReceiver(String massage) {
    return SizedBox(
      child: ListTile(
        leading: Padding(
          padding: const EdgeInsets.only(top: 15.0),
          child: Container(
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              image: DecorationImage(
                image: AssetImage("Assets/Image/amelia_kerr.jpg"),
                fit: BoxFit.cover,
              ),
              // color: Colors.blue
            ),
            height: 50,
            width: 50,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 6.0, bottom: 3),
                  child: Container(
                    height: 8,
                    width: 8,
                    decoration: BoxDecoration(
                      color: notifier.primaryColor,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white,
                        style: BorderStyle.solid,
                        strokeAlign: BorderSide.strokeAlignOutside,
                        width: 1,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        title: Wrap(
          children: [
            Container(
              decoration: BoxDecoration(
                color : notifier.isDark
                    ? Colors.black.withOpacity(0.70)
                    : const Color(0xffffffff).withOpacity(0.90),
                borderRadius: const BorderRadius.only(
                    bottomRight: Radius.circular(25),
                    topLeft: Radius.circular(25),
                    topRight: Radius.circular(25),),
              ),
              child: Wrap(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 15, 15, 15),
                    child: Text(
                      massage,
                      style: GoogleFonts.manrope(
                        color: notifier.mainTextColor,
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _bottomSheetForAssets(int index) {
    return GestureDetector(
      onTap: () {
        setState(
              () {
            index == 0 ? pickedImage(ImageSource.camera) : null;
            index == 1
                ? Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) {
                  return const GalleryPage();
                },
              ),
            )
                : null;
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
              color: assetContainerColor[index],
            ),
            child: Center(
              child: SvgPicture.asset(
                assetSvgIcons[index],
              ),
            ),
            // color: Colors.blue,
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 5.0),
            child: Text(
              assetNames[index],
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


}
