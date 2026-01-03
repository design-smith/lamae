import 'package:blur/blur.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class CallForSaloon extends StatefulWidget {
  final String name;
  final String imagePath;

   const CallForSaloon({super.key,required this.imagePath, required this.name});

  @override
  State<CallForSaloon> createState() => _CallForSaloonState();
}

class _CallForSaloonState extends State<CallForSaloon> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Blur(
        blurColor: Colors.black.withOpacity(0.35),
        blur: 12,
        overlay: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: GestureDetector(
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
                            color: Colors.white,
                            style: BorderStyle.solid,
                            width: 1),
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          "Assets/Svgs/arrow_left.svg",
                          colorFilter: const ColorFilter.mode(
                            Colors.white,
                            BlendMode
                                .srcIn, // Use srcIn to apply the color effectively
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(
                child: Column(
                  children: [
                    Text(
                      widget.name,
                      style: GoogleFonts.manrope(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 25,
                      ),
                    ),
                    Text(
                      "00:17:45",
                      style: GoogleFonts.manrope(
                        color: Colors.white.withOpacity(0.50),
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 100),
              SizedBox(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _muteContainer(),
                          _speakerContainer(),
                          _keyboardContainer(),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _addCallContainer(),
                          _videoCallContainer(),
                          _messageContainer(),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(10, 30, 10, 50),
                      child: GestureDetector(onTap: () {
                        setState(() {
                          Navigator.pop(context);
                        });
                      },
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(45),
                            color: Colors.red,
                          ),
                          height: 50,
                          width: 95,
                          child: Center(
                            child: SvgPicture.asset("Assets/Svgs/007_CallEndIcon.svg"),),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // SizedBox(height: 30),
            ],
          ),
        ),
        child: Container(
          height: double.maxFinite,
          width: double.maxFinite,
          decoration:  BoxDecoration(
            image: DecorationImage(
                image: AssetImage(widget.imagePath),
                fit: BoxFit.cover),
          ),
        ),
      ),
    );
  }

  Widget _muteContainer() {
    return SizedBox(
      height: 50,
      width: 100,
      child: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              "Assets/Svgs/001_MuteIcon.svg",
              colorFilter: const ColorFilter.mode(
                Colors.white,
                BlendMode.srcIn, // Use srcIn to apply the color effectively
              ),
              height: 25,
              width: 25,
            ),
            Text(
              "Mute",
              style: GoogleFonts.manrope(
                color: Colors.white.withOpacity(0.40),
                fontWeight: FontWeight.w400,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _speakerContainer() {
    return SizedBox(
      height: 50,
      width: 100,
      child: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              "Assets/Svgs/002_SpeakerIcon.svg",
              colorFilter: const ColorFilter.mode(
                Colors.white,
                BlendMode.srcIn, // Use srcIn to apply the color effectively
              ),
              height: 25,
              width: 25,
            ),
            Text(
              "Speaker",
              style: GoogleFonts.manrope(
                color: Colors.white.withOpacity(0.40),
                fontWeight: FontWeight.w400,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _keyboardContainer() {
    return SizedBox(
      height: 50,
      width: 100,
      child: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              "Assets/Svgs/003_KeyboardIcon.svg",
              colorFilter: const ColorFilter.mode(
                Colors.white,
                BlendMode.srcIn, // Use srcIn to apply the color effectively
              ),
              height: 25,
              width: 25,
            ),
            Text(
              "Keyboard",
              style: GoogleFonts.manrope(
                color: Colors.white.withOpacity(0.40),
                fontWeight: FontWeight.w400,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _addCallContainer() {
    return SizedBox(
      height: 50,
      width: 100,
      child: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              "Assets/Svgs/004_AddCallIcon.svg",
              colorFilter: const ColorFilter.mode(
                Colors.white,
                BlendMode.srcIn, // Use srcIn to apply the color effectively
              ),
              height: 25,
              width: 25,
            ),
            Text(
              "add call",
              style: GoogleFonts.manrope(
                color: Colors.white.withOpacity(0.40),
                fontWeight: FontWeight.w400,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _videoCallContainer() {
    return SizedBox(
      height: 50,
      width: 100,
      child: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              "Assets/Svgs/005_VideoCallIcon.svg",
              colorFilter: const ColorFilter.mode(
                Colors.white,
                BlendMode.srcIn, // Use srcIn to apply the color effectively
              ),
              height: 25,
              width: 25,
            ),
            Text(
              "video call",
              style: GoogleFonts.manrope(
                color: Colors.white.withOpacity(0.40),
                fontWeight: FontWeight.w400,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _messageContainer() {
    return SizedBox(
      height: 50,
      width: 100,
      child: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              "Assets/Svgs/006_MassageICon.svg",
              colorFilter: const ColorFilter.mode(
                Colors.white,
                BlendMode.srcIn, // Use srcIn to apply the color effectively
              ),
              height: 25,
              width: 25,
            ),
            Text(
              "message",
              style: GoogleFonts.manrope(
                color: Colors.white.withOpacity(0.40),
                fontWeight: FontWeight.w400,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
