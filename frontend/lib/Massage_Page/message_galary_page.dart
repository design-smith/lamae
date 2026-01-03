import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../Variables/dark_light_color.dart';

class GalleryPage extends StatefulWidget {
  const GalleryPage({super.key});

  @override
  State<GalleryPage> createState() => _GalleryPageState();
}

class _GalleryPageState extends State<GalleryPage> {
  late ColorProvider notifier;
  int selectedIndex = -1;
  List<int> selectedIndices = [];

  @override
  Widget build(BuildContext context) {
    notifier = Provider.of<ColorProvider>(context, listen: true);
    return Scaffold(
      backgroundColor: notifier.getBackgroundColor,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(80),
        child: Padding(
          padding: const EdgeInsets.only(top: 40),
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(10.0),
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
                        border: Border.all(color: notifier.borderColor)),
                    child: Center(
                      child: SvgPicture.asset(
                        "Assets/Svgs/arrow_left.svg",
                        height: 25,
                        width: 25,
                        colorFilter:  ColorFilter.mode(
                          notifier.mainTextColor,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 3),
              Text(
                "Gallery",
                style: GoogleFonts.manrope(
                  color: notifier.mainTextColor,
                  fontWeight: FontWeight.w700,
                  fontSize: 18,
                ),
              ),
            ],
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(8, 4, 8, 0),
        child: GridView.builder(
          shrinkWrap: true,
          physics: const BouncingScrollPhysics(),
          itemCount: _gridListForGirls.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 6,
            mainAxisSpacing: 6,
          ),
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                setState(() {
                  if (selectedIndices.contains(index)) {
                    selectedIndices.remove(index);
                  } else {
                    selectedIndices.add(index);
                  }
                });
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  image: DecorationImage(
                    image: AssetImage(_gridListForGirls[index]),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Stack(
                  children: [
                    if (selectedIndices.contains(index))
                      Positioned(
                        top: 8,
                        right: 8,
                        child: Container(
                          height: 30,
                          width: 30,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: notifier.primaryColor,
                          ),
                          child: Center(
                            child: Text(
                              (selectedIndices.length).toString(),
                              style: const TextStyle(
                                color: Colors.black,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: selectedIndices.isNotEmpty
          ? Padding(
              padding: const EdgeInsets.all(15.0),
              child: Container(
                height: 55,
                width: double.maxFinite,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  color: notifier.primaryColor,
                ),
                child: Center(
                  child: Text(
                    "Share",
                    style: GoogleFonts.manrope(
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            )
          : const Text(""),
    );
  }
}

// UI Constants
const List<String> _gridListForGirls = [
  "Assets/Png/Grid-Photo1.jpg",
  "Assets/Png/Grid-Photo2.jpg",
  "Assets/Png/Grid-Photo3.jpg",
  "Assets/Png/Grid-Photo4.jpg",
  "Assets/Png/Grid-Photo5.jpg",
  "Assets/Png/Grid-Photo6.jpg",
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
