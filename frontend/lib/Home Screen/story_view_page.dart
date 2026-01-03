import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:story/story_page_view.dart';

import '../Variables/dark_light_color.dart';



class StoryViewScreen extends StatefulWidget {
  final String imagePath;
  final String name;

  const StoryViewScreen({
    super.key,
    required this.imagePath,
    required this.name,
  });

  @override
  State<StoryViewScreen> createState() => _StoryViewScreenState();
}

class _StoryViewScreenState extends State<StoryViewScreen> {
  late ColorProvider notifier;
  late AnimationController controller;
  TextEditingController replyController = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  List<String> storyImageList = [
    "Assets/Image/story-3.jpg",
    "Assets/Image/saloner-5.jpg",
    "Assets/Image/men3.jpg",
  ];

  @override
  Widget build(BuildContext context) {
    notifier = Provider.of(context, listen: true);
    return Scaffold(
      body: Stack(
        children: [
          StoryPageView(
            indicatorHeight: 3.5,
            indicatorDuration: const Duration(seconds: 10),
            indicatorPadding:
            const EdgeInsets.only(top: 55, right: 15, left: 15, bottom: 10),
            itemBuilder: (context, pageIndex, storyIndex) {
              return Image.asset(
                storyImageList[storyIndex],
                fit: BoxFit.cover,
              );
            },
            storyLength: (pageIndex) {
              return storyImageList.length;
            },
            pageLength: 1,
            onPageLimitReached: () {
              // Restart from the first story when the last one is reached
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(
                  builder: (context) => StoryViewScreen(
                    imagePath: widget.imagePath,
                    name: widget.name,
                  ),
                ),
              );
            },
            initialStoryIndex: (pageIndex) {
              return 0; // Start at the first story
            },
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(top: 20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width: double.maxFinite,
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 8.0, right: 18),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                height: 60,
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 12.0),
                                  child: Row(
                                    children: [
                                      Container(
                                        height: 40,
                                        width: 40,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                          BorderRadius.circular(10),
                                        ),
                                        child: ClipRRect(
                                          borderRadius:
                                          BorderRadius.circular(30),
                                          child: Image.asset(
                                            widget.imagePath,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          right: 12.0,
                                          left: 12,
                                        ),
                                        child: Text(
                                          widget.name,
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                      Text(
                                        "8m",
                                        style: GoogleFonts.plusJakartaSans(
                                          color: Colors.white.withOpacity(0.60),
                                          fontSize: 16,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const Icon(
                                Icons.more_horiz,
                                color: Colors.white,
                                size: 25,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    height: 100,
                    width: double.maxFinite,
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.90), // Shadow color
                          offset: const Offset(
                              0, 0), // Position of the shadow (upward)
                          blurRadius: 100, // Blur effect of the shadow
                          spreadRadius: 100, // How much the shadow spreads
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Padding(
        padding: const EdgeInsets.fromLTRB(15, 10, 15, 20),
        child: Container(
          height: 55,
          width: double.maxFinite,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(50),
              color: Colors.white.withOpacity(.1)),
          child: TextField(
            controller: replyController,
            style: GoogleFonts.plusJakartaSans(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w400,
            ),
            decoration: InputDecoration(
              contentPadding: const EdgeInsetsDirectional.symmetric(horizontal: 20),
              hintText: "Reply to ${widget.name}",
              hintStyle: GoogleFonts.plusJakartaSans(
                color: notifier.descriptionText,
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
              border: const OutlineInputBorder(borderSide: BorderSide.none),
              suffixIcon: Padding(
                padding: const EdgeInsets.all(6.0),
                child: GestureDetector(
                  onTap: () {},
                  child: Container(
                    width: 45,
                    height: 45,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      color: Colors.white.withOpacity(.1),
                    ),
                    child: Center(
                      child:  SvgPicture.asset(
                        "Assets/Svgs/Send Icon.svg",
                        width: 25,
                        height: 25,
                        colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
