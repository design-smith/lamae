import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:salontreand/Massage_Page/message_galary_page.dart';
import 'package:salontreand/Variables/dark_light_color.dart';

class MessageScreenForMassage extends StatefulWidget {
  final String name;
  final String imagePath;

  const MessageScreenForMassage({
    super.key,
    required this.name,
    required this.imagePath,
  });

  @override
  State<MessageScreenForMassage> createState() =>
      _MessageScreenForMassageState();
}

class _MessageScreenForMassageState extends State<MessageScreenForMassage> {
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
      //debugPrint("======================= ${e.toString()}");
    }
  }

  @override
  Widget build(BuildContext context) {
    notifier = Provider.of<ColorProvider>(context, listen: true);
    return Scaffold(
      backgroundColor: notifier.getBackgroundColor,
      appBar: PreferredSize(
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
                            height: 30,
                            width: 30,
                            colorFilter: ColorFilter.mode(
                              notifier.mainTextColor,
                              BlendMode.srcIn,
                            ),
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
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              image: DecorationImage(
                                image: AssetImage(widget.imagePath),
                                fit: BoxFit.cover,
                              ),
                            ),
                            height: 50,
                            width: 50,
                          ),
                          title: Text(
                            widget.name,
                            style: GoogleFonts.manrope(
                              color: notifier.mainTextColor,
                              fontWeight: FontWeight.w700,
                              fontSize: 18,
                            ),
                            maxLines: 1,
                              textAlign: TextAlign.start,overflow: TextOverflow.ellipsis ,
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
                                  colorFilter: ColorFilter.mode(
                                    notifier.mainTextColor,
                                    BlendMode.srcIn,
                                  ),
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
                                  height: 20,width: 20,
                                  colorFilter: ColorFilter.mode(
                                    notifier.mainTextColor,
                                    BlendMode.srcIn,
                                  ),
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
                        width: MediaQuery.of(context).size.width * 0.37,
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
                        width: MediaQuery.of(context).size.width * 0.37,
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
      body: Stack(
        alignment: AlignmentDirectional.bottomEnd,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(0, 10, 0, 0),
            child: Container(
              width: double.maxFinite,
              decoration: BoxDecoration(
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
                  // dragStartBehavior: DragStartBehavior.down,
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
                      const SizedBox(height: 100),
                    ],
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
              padding:
                  const EdgeInsets.only(top: 5, bottom: 8, right: 8, left: 8),
              child: Container(
                height: MediaQuery.of(context).size.height * 0.062,
                width: double.maxFinite,
                decoration: BoxDecoration(
                  // color: notifier.getBackgroundColor.withOpacity(0.20),
                  border: Border.all(
                    color: notifier.borderColor,
                    width: 1,
                    strokeAlign: BorderSide.strokeAlignOutside,
                    style: BorderStyle.solid,
                  ),
                  borderRadius: BorderRadius.circular(45),
                ),
                child: selectedIndex == 0
                    ? Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const SizedBox(width: 15),
                          GestureDetector(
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
                            child: SvgPicture.asset(
                              "Assets/Svgs/Link Icon.svg",
                              width: 23,
                              height: 23,
                              colorFilter: ColorFilter.mode(
                                notifier.mainTextColor,
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          SvgPicture.asset(
                            "Assets/Svgs/Gallary Icon.svg",
                            width: 21,
                            height: 21,
                            colorFilter: ColorFilter.mode(
                              notifier.mainTextColor,
                              BlendMode.srcIn,
                            ),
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
                                  color: notifier.isDark
                                      ? const Color(0xfff8f8f8)
                                          .withOpacity(0.10)
                                      : notifier.mainTextColor,
                                ),
                                child: Center(
                                  child: SvgPicture.asset(
                                    "Assets/Svgs/Microphone.svg",
                                    width: 25,
                                    height: 25,
                                    colorFilter: const ColorFilter.mode(
                                      Colors.white,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      )
                    : Row(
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
                              width: MediaQuery.of(context).size.width * 0.04,
                              height: 23,
                              colorFilter: ColorFilter.mode(
                                notifier.mainTextColor,
                                BlendMode.srcIn,
                              ),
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
                                  color: notifier.primaryColor,
                                ),
                                child: Center(
                                  child: SvgPicture.asset(
                                    "Assets/Svgs/Microphone.svg",
                                    colorFilter: const ColorFilter.mode(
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
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                image: DecorationImage(
                  image: AssetImage(widget.imagePath),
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
                    padding: const EdgeInsets.only(right: 4.0, bottom: 2),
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
                          width: 1.5,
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
                  color: notifier.isDark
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
      padding: const EdgeInsets.only(top: 15, left: 18),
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
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _typingReceiver(String massage) {
    return Padding(
      padding: const EdgeInsets.only(top: 10.0),
      child: SizedBox(
        child: ListTile(
          leading: Padding(
            padding: const EdgeInsets.only(top: 15.0),
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                image: DecorationImage(
                  image: AssetImage(widget.imagePath),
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
                    padding: const EdgeInsets.only(right: 4.0, bottom: 2),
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
                          width: 1.5,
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
                  color: notifier.isDark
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

List<String> assetNames = [
  "Camera",
  "Gallery",
  "Audio",
  "Video",
  "Location",
];

List<String> assetSvgIcons = [
  "Assets/Svgs/assetIcon01.svg",
  "Assets/Svgs/assetIcon02.svg",
  "Assets/Svgs/assetIcon03.svg",
  "Assets/Svgs/assetIcon04.svg",
  "Assets/Svgs/assetIcon05.svg",
];

List<Color> assetContainerColor = [
  const Color(0XFFFF9B9B), // Light Red
  const Color(0XFFB3FF78), // Light Green
  const Color(0XFFF0B2FF), // Light Purple
  const Color(0XFFFFBEA3), // Light Orange
  const Color(0XFFB1F1FF), // Light Cyan
];
