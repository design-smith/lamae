import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:salontreand/Massage_Page/message_screenfor_massage.dart';
import 'package:salontreand/Variables/dark_light_color.dart';

class MessageScreen extends StatefulWidget {
  const MessageScreen({super.key});

  @override
  State<MessageScreen> createState() => _MessageScreenState();
}

class _MessageScreenState extends State<MessageScreen> {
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
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(onTap: () {
        setState(() {
          Navigator.push(context, MaterialPageRoute(builder: (context) {
            return MessageScreenForMassage(name : _messageNames[index], imagePath : _messageImages[index] );
          },));
        });
      },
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
                      color: notifier.mainTextColor,
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                    ),
                    maxLines: 1,
                    textAlign: TextAlign.start,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    _messagesList[index],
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
            ),
            const Spacer(),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                 Text("3:50 pm",style: GoogleFonts.manrope(
                   color: notifier.mainTextColor,
                   fontWeight: FontWeight.w400,
                   fontSize: 13,
                 ),),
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
  "Liam Jacobs",
  "Emma Foster",
  "Lucas Richardson",
  "Mia Hughes",
  "James Anderson",
  "Isabella King"
];

const List<String> _messagesList = [
  "Hey, how are you doing today?",
  "Don't forget to check the new updates!",
  "Can we catch up tomorrow at 5 PM?",
  "Please let me know if you need any help.",
  "Hope everything is going well with you.",
  "Looking forward to our meeting next week!",
  "Are you free for a call later today?",
  "Let me know if you have any questions about the project.",
  "It was great meeting you last night!",
  "Just wanted to remind you about the deadline tomorrow."
];

const List<String> _messageImages = [
  "Assets/Image/men2.jpg",
  "Assets/Image/saloner-5.jpg",
  "Assets/Image/men3.jpg",
  "Assets/Image/saloner-4.jpg",
  "Assets/Png/Grid-Photo4.jpg",
  "Assets/Png/Grid-Photo7.jpg",
  "Assets/Image/saloner-4.jpg",
  "Assets/Png/Grid-Photo15.jpg",
  "Assets/Image/saloner-3.jpg",
  "Assets/Png/Grid-Photo16.jpg",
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
