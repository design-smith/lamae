import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:salontreand/Variables/dark_light_color.dart';

class InviteFriendsPage extends StatefulWidget {
  const InviteFriendsPage({super.key});

  @override
  State<InviteFriendsPage> createState() => _InviteFriendsPageState();
}

class _InviteFriendsPageState extends State<InviteFriendsPage> {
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
              "Invites Friends",
              style: GoogleFonts.manrope(
                color: notifier.mainTextColor,
                fontWeight: FontWeight.w700,
                fontSize: 18,
              ),
            ),
          ],
        ),
      ),
      body: ListView.builder(
        shrinkWrap: true,
        scrollDirection: Axis.vertical,
        itemCount: _inviteFriendsImages.length,
        itemBuilder: (context, index) {
          return _inviteFriendsContainer(index);
        },
      ),
    );
  }

  Widget _inviteFriendsContainer(int index) {
    return SizedBox(
      height: 60,
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListTile(
          contentPadding: EdgeInsets.zero,
          horizontalTitleGap: 5,
          leading: Container(
            width: 55,
            height: 58,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              image: DecorationImage(
                image: AssetImage(_inviteFriendsImages[index]),
                fit: BoxFit.cover,
              ),
            ),
          ),
          title: Text(
            _inviteFriendsName[index],
            style: GoogleFonts.manrope(
              fontWeight: FontWeight.w600,
              fontSize: 16,
              color: notifier.mainTextColor,
            ),
          ),
          subtitle: Text(
            '@${_inviteFriendsName[index].toLowerCase().split(' ').first}',
            style: GoogleFonts.manrope(
              fontWeight: FontWeight.w400,
              fontSize: 14,
              color: notifier.descriptionText,
            ),
          ),
          trailing: Container(
            height: 35,
            width: 70,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: notifier.isDark
                  ? const Color(0xfff8f8f8).withOpacity(0.20)
                  : Colors.black,
            ),
            child: Center(
              child: Text(
                'Invites',
                style: GoogleFonts.manrope(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// UI Constants
const List<String> _inviteFriendsImages = [
  "Assets/Image/men2.jpg",
  "Assets/Image/story-3.jpg",
  "Assets/Image/men3.jpg",
  "Assets/Image/story-5.jpg",
  "Assets/Png/Grid-Photo4.jpg",
  "Assets/Png/Grid-Photo7.jpg",
  "Assets/Image/saloner-4.jpg",
  "Assets/Png/Grid-Photo15.jpg",
  "Assets/Png/Grid-Photo5.jpg",
  "Assets/Png/Grid-Photo6.jpg",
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
  "Robert Lee",
  "Emma Foster",
];
