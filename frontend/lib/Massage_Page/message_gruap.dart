import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:salontreand/Massage_Page/message_group_screen.dart';

import '../Variables/dark_light_color.dart';

class MessageGroup extends StatefulWidget {
  const MessageGroup({super.key});

  @override
  State<MessageGroup> createState() => _MessageGroupState();
}

class _MessageGroupState extends State<MessageGroup> {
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
            const SizedBox(height: 10),
            SizedBox(
              child: ListView.builder(
                physics: const BouncingScrollPhysics(),
                shrinkWrap: true,
                itemCount: _messageNames.length,
                itemBuilder: (context, index) {
                  return _messageContainer(index);
                },
              ),
            ),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  Widget _messageContainer(int index) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(2,5,7,7),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.all(2.0),
            child: Container(
              height: 73,
             width: MediaQuery.of(context).size.width*0.20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                image: DecorationImage(
                  image: AssetImage(
                    _gridListForGirls[index],
                  ),
                  fit: BoxFit.cover,
                  alignment: Alignment.topCenter,
                ),
              ),
            ),
          ),
          const SizedBox(width: 3),
          GestureDetector(onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) {
              return const GroupScreenChat();
            },));
          },
            child: SizedBox(
              width: MediaQuery.of(context).size.width * 0.75,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        "Glamour Haven",
                        style: GoogleFonts.manrope(
                          color: notifier.mainTextColor,
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                        ),
                        maxLines: 1,
                        textAlign: TextAlign.start,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const Spacer(),
                       Text("3:50 pm", style: GoogleFonts.manrope(
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: notifier.mainTextColor,
                      ),),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Text(
                        "Amelia Kerr: ",
                        style: GoogleFonts.manrope(
                          color: notifier.mainTextColor,
                          fontWeight: FontWeight.w400,
                          fontSize: 15,
                        ),
                        maxLines: 1,
                        textAlign: TextAlign.start,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        "What's new from today",
                        style: GoogleFonts.manrope(
                          color: notifier.descriptionText,
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                        ),
                        maxLines: 1,
                        textAlign: TextAlign.start,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const Spacer(),
                      _rendomMsg[index].isNotEmpty
                          ? Padding(
                        padding: const EdgeInsets.only(top: 3, right: 2),
                        child: Container(
                          width: 18,
                          height: 18,
                          decoration: const BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              _rendomMsg[index],
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                              ),
                            ),
                          ),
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
                  const SizedBox(height: 2),
                  SizedBox(
                    width: 100,
                    height: 30,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        for (int i = 0; i < _maleHaircutsImage.length; i++)
                          Align(
                            widthFactor: 0.16,
                            child: CircleAvatar(
                              radius: 60,
                              backgroundColor: Colors.red,
                              child: CircleAvatar(
                                radius: 50,
                                child: Container(
                                  height: 40,
                                  width: 40,
                                  decoration: BoxDecoration(
                                    border: Border.all(width: 1,color: notifier.isDark ? const Color(0xfff8f8f8).withOpacity(0.60) : Colors.white),
                                    shape: BoxShape.circle,
                                    image: DecorationImage(image: AssetImage(_maleHaircutsImage[i]),fit: BoxFit.cover,alignment: Alignment.topCenter),
                                  ),
                                ),
                              ),
                            ),
                          )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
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
  "Liam Jacobs",
  "Emma Foster",
  "Lucas Richardson",
  "Mia Hughes",
  "James Anderson",
  "Isabella King"
];

const List<String> _gridListForGirls = [
  "Assets/Png/Grid-Photo7.jpg",
  "Assets/Png/Grid-Photo8.jpg",
  "Assets/Png/Grid-Photo9.jpg",
  "Assets/Png/Grid-Photo10.jpg",
  "Assets/Png/Grid-Photo12.jpg",
  "Assets/Png/Grid-Photo11.jpg",
  "Assets/Png/Grid-Photo16.jpg",
  "Assets/Png/Grid-Photo15.jpg",
  "Assets/Png/Grid-Photo13.jpg",
  "Assets/Png/Grid-Photo14.jpg",
];

const List<String> _maleHaircutsImage = [
  "Assets/Image/men2.jpg",
  "Assets/Image/men3.jpg",
  "Assets/Image/saloner-3.jpg",
  "Assets/Image/saloner-4.jpg",
];

const List<String> _rendomMsg = [
  "2",
  "4",
  "1",
  "2",
  "",
  "",
  "",
  "",
  "",
  "",
];
