import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../Variables/dark_light_color.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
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
              "Notifications",
              style: GoogleFonts.manrope(
                color: notifier.mainTextColor,
                fontWeight: FontWeight.w700,
                fontSize: 18,
              ),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                "New",
                style: GoogleFonts.manrope(
                  color: notifier.descriptionText,
                  fontWeight: FontWeight.w400,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 5),
              SizedBox(
                width: double.maxFinite,
                child: ListView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _salonerImages.length,
                  shrinkWrap: true,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(top: 5, bottom: 5),
                      child: SizedBox(
                        width: double.maxFinite,
                        height: 60,
                        child: Center(
                          child: ListTile(
                            contentPadding: EdgeInsets.zero,
                            horizontalTitleGap: 8,
                            leading: Container(
                              height: 55,
                              width: 55,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.green,
                                image: DecorationImage(
                                  image: AssetImage(
                                    _salonerImages[index],
                                  ),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            title: Row(
                              children: [
                                Text(
                                  _salonerNames[index],
                                  style: GoogleFonts.manrope(
                                    color: notifier.mainTextColor,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Text(
                                  "'\t 6:30 Pm",
                                  style: GoogleFonts.manrope(
                                    color: notifier.descriptionText,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                            subtitle: Padding(
                              padding: const EdgeInsets.only(top: 3),
                              child: Text(
                                _messagesList[index],
                                style: GoogleFonts.manrope(
                                  color: notifier.descriptionText,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 15,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 25),
              Container(
                height: 0.8,
                width: double.maxFinite,
                color: notifier.borderColor,
              ),
              const SizedBox(height: 25),
              Text(
                "Earlier",
                style: GoogleFonts.manrope(
                  color: notifier.descriptionText,
                  fontWeight: FontWeight.w400,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.maxFinite,
                child: ListView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _inviteFriendsImages.length,
                  shrinkWrap: true,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(top: 5, bottom: 5),
                      child: SizedBox(
                        width: double.maxFinite,
                        height: 60,
                        child: Center(
                          child: ListTile(
                            contentPadding: EdgeInsets.zero,
                            horizontalTitleGap: 8,
                            leading: Container(
                              height: 55,
                              width: 55,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.green,
                                image: DecorationImage(
                                  image: AssetImage(
                                    _inviteFriendsImages[index],
                                  ),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            title: Row(
                              children: [
                                Text(
                                  _inviteFriendsName[index],
                                  style: GoogleFonts.manrope(
                                    color: notifier.mainTextColor,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Text(
                                  "'\t 6:30 Pm",
                                  style: GoogleFonts.manrope(
                                    color: notifier.descriptionText,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                            subtitle: Padding(
                              padding: const EdgeInsets.only(top: 3),
                              child: Text(
                                "Let me know if you have any questions about the project.",
                                style: GoogleFonts.manrope(
                                  color: notifier.descriptionText,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 15,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// UI Constants
const List<String> _salonerImages = [
  "Assets/Image/saloner-1.jpg",
  "Assets/Image/saloner-2.jpeg",
  "Assets/Image/saloner-3.jpg",
  "Assets/Image/saloner-4.jpg",
  "Assets/Image/saloner-5.jpg",
];

const List<String> _salonerNames = [
  "Mason William",
  "Liam James",
  "Grace Johnson",
  "Noah Alexander",
  "Olivia Marie",
];

const List<String> _messagesList = [
  "Hey, how are you doing today?",
  "Don't forget to check the new updates!",
  "Can we catch up tomorrow at 5 PM?",
  "Please let me know if you need any help.",
  "Hope everything is going well with you.",
];

const List<String> _inviteFriendsImages = [
  "Assets/Image/men2.jpg",
  "Assets/Image/story-3.jpg",
  "Assets/Image/men3.jpg",
  "Assets/Image/story-5.jpg",
  "Assets/Png/Grid-Photo4.jpg",
  "Assets/Png/Grid-Photo7.jpg",
  "Assets/Image/saloner-4.jpg",
  "Assets/Png/Grid-Photo15.jpg",
];

const List<String> _inviteFriendsName = [
  "David Miller",
  "Sophia Davis",
  "Michael Wilson",
  "Olivia Brown",
  "William Taylor",
  "Ava Jones",
  "James Smith",
  "Isabella Garcia",
];
