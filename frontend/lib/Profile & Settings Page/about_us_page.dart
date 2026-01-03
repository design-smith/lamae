import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:salontreand/Variables/dark_light_color.dart';

class AboutUsPage extends StatefulWidget {
  const AboutUsPage({super.key});

  @override
  State<AboutUsPage> createState() => _AboutUsPageState();
}

class _AboutUsPageState extends State<AboutUsPage> {
  late ColorProvider notifier;

  @override
  Widget build(BuildContext context) {
    notifier = Provider.of<ColorProvider>(context, listen: true);
    return Scaffold(
      backgroundColor: notifier.getBackgroundColor,
      appBar: AppBar(
        backgroundColor: notifier.getBackgroundColor,
        elevation: 0,
        leadingWidth: 250,
        centerTitle: true,
        leading: Row(
          children: [
            const SizedBox(width: 5),
            GestureDetector(
              onTap: () {
                setState(() {
                  Navigator.pop(context);
                });
              },
              child: Padding(
                padding: const EdgeInsets.fromLTRB(5, 2, 0, 0),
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
                      width: 25,
                      height: 25,
                      fit: BoxFit.cover,
                      colorFilter: ColorFilter.mode(
                        notifier.mainTextColor,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Text(
              "About Us",
              style: GoogleFonts.manrope(
                color: notifier.mainTextColor,
                fontWeight: FontWeight.w700,
                fontSize: 18,
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          SafeArea(
            child: ListView.builder(
              itemCount: _iconSocialMedia.length,
              shrinkWrap: true,
              scrollDirection: Axis.vertical,
              itemBuilder: (context, index) {
                return SizedBox(
                  height: 60,
                  width: MediaQuery.of(context).size.width * 0.96,
                  child: ListTile(
                    leading: Container(
                      height: 45,
                      width: 45,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: notifier.isDark
                            ? const Color(0xfff8f8f8).withOpacity(0.20)
                            : Colors.black,
                      ),
                      child: Center(
                          child: SvgPicture.asset(
                        _iconSocialMedia[index],
                        height: 22,
                        width: 22,
                      )),
                    ),
                    title: Text(
                      _socialMediaNames[index],
                      style: GoogleFonts.manrope(
                        color: notifier.mainTextColor,
                        fontWeight: FontWeight.w600,
                        fontSize: 18,
                      ),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward,
                      color: notifier.mainTextColor,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// UI Constants
const List<String> _iconSocialMedia = [
  "Assets/Svgs/01Whatsapp.svg",
  "Assets/Svgs/01instagram.svg",
  "Assets/Svgs/01Telegram.svg",
  "Assets/Svgs/01facebook.svg",
  "Assets/Svgs/01pintrest.svg",
];

const List<String> _socialMediaNames = [
  "WhatsApp",
  "Instagram",
  "Telegram",
  "Facebook",
  "Pintrest",
];
