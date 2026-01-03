import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:salontreand/Variables/dark_light_color.dart';

class MessageCall extends StatefulWidget {
  const MessageCall({super.key});

  @override
  State<MessageCall> createState() => _MessageCallState();
}

class _MessageCallState extends State<MessageCall> {
  late ColorProvider notifier;

  @override
  Widget build(BuildContext context) {
    notifier = Provider.of<ColorProvider>(context, listen: true);
    return Scaffold(
      backgroundColor: notifier.getBackgroundColor,
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            SizedBox(
              child: ListView.builder(
                physics: const BouncingScrollPhysics(),
                shrinkWrap: true,
                itemCount: _rendomMsg.length,
                itemBuilder: (context, index) {
                  return _messageContainer(index);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _messageContainer(int index) {
    final colors = [
      Colors.red,
      notifier.mainTextColor,
      Colors.red,
      notifier.mainTextColor,
    ];

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
        onTap: () {},
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.all(2.0),
              child: Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: AssetImage(
                      _messageImages[index],
                    ),
                    fit: BoxFit.cover,
                    alignment: Alignment.topCenter,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 4),
            SizedBox(
              width: MediaQuery.of(context).size.width * 0.60,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _messageNames[index],
                    style: GoogleFonts.manrope(
                      color: colors[index],
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                    ),
                    maxLines: 1,
                    textAlign: TextAlign.start,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Row(
                    children: [
                      SvgPicture.asset(
                        _missedAndPicked[index],
                        height: 15,
                        width: 15,
                        colorFilter: ColorFilter.mode(
                          _missedAndPickCallColor[index],
                          BlendMode.srcIn,
                        ),
                      ),
                      const SizedBox(width: 5),
                      Text(
                        _dateList[index],
                        style: GoogleFonts.manrope(
                          color: notifier.descriptionText,
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                        ),
                        maxLines: 1,
                        textAlign: TextAlign.start,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Spacer(),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _rendomMsg[index].isNotEmpty
                    ? Padding(
                        padding: const EdgeInsets.only(top: 3, right: 6),
                        child: SvgPicture.asset(
                          _rendomMsg[index],
                          colorFilter: ColorFilter.mode(
                              notifier.mainTextColor, BlendMode.srcIn),
                          height: 25,
                          width: 25,
                        ),
                      )
                    : Container(
                        width: 18,
                        height: 18,
                        decoration: const BoxDecoration(
                          color: Colors.transparent,
                          shape: BoxShape.circle,
                        ),
                      ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// UI Constants
const List<String> _messageNames = [
  "Aiden Harris",
  "Sophia Carter",
  "Ethan Moore",
  "Olivia Bennett",
];

const List<String> _messageImages = [
  "Assets/Image/men2.jpg",
  "Assets/Image/saloner-5.jpg",
  "Assets/Image/men3.jpg",
  "Assets/Image/saloner-4.jpg",
];

const List<String> _rendomMsg = [
  "Assets/Svgs/call-icon.svg",
  "Assets/Svgs/005_VideoCallIcon.svg",
  "Assets/Svgs/005_VideoCallIcon.svg",
  "Assets/Svgs/call-icon.svg",
];

const List<String> _missedAndPicked = [
  "Assets/Svgs/outgoing call.svg",
  "Assets/Svgs/incoming call.svg",
  "Assets/Svgs/incoming call.svg",
  "Assets/Svgs/outgoing call.svg",
];

const List<String> _dateList = [
  "3 Hour ago",
  "26 November 2024",
  "27 November 2024",
  "27 November 2024",
];

const List<Color> _missedAndPickCallColor = [
  Colors.red,
  Colors.green,
  Colors.green,
  Colors.red,
];
