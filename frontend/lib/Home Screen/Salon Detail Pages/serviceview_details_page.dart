import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../Variables/dark_light_color.dart';

class ServiceViewDetailsPage extends StatefulWidget {
  final String name;

  const ServiceViewDetailsPage({super.key, required this.name});

  @override
  State<ServiceViewDetailsPage> createState() => _ServiceViewDetailsPageState();
}

class _ServiceViewDetailsPageState extends State<ServiceViewDetailsPage> {
  late ColorProvider notifier;
  int selectedIndex = 1;
  var selectIndex = 0;
  bool _isChecked1 = false;
  bool _isChecked2 = true;

  final List<String> categoryImages =
      List.generate(10, (index) => 'Item $index');

  // To hold the selected radio button value for each item
  Map<int, bool> radioValues = {};
  int? selectedRadioIndex;

  @override
  Widget build(BuildContext context) {
    notifier = Provider.of<ColorProvider>(context, listen: true);

    return SafeArea(
      child: StatefulBuilder(builder: (context, setState) {
        return Scaffold(
          backgroundColor: Colors.transparent,
          body: Padding(
            padding: const EdgeInsets.fromLTRB(10, 10, 10, 0),
            child: SingleChildScrollView(
              physics: const NeverScrollableScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: Container(
                        height: 4,
                        width: 40,
                        decoration: BoxDecoration(
                          color: Colors.grey,
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  ListTile(
                    contentPadding: const EdgeInsets.all(0),
                    leading: Text(
                      widget.name,
                      style: GoogleFonts.manrope(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: notifier.mainTextColor,
                      ),
                    ),
                    trailing: GestureDetector(
                      onTap: () {
                        setState(() {
                          Navigator.pop(context);
                        });
                      },
                      child: Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: Icon(Icons.close, color: notifier.mainTextColor),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(2, 2, 2, 15),
                    child: Container(
                      color: notifier.descriptionText,
                      width: double.maxFinite,
                      height: 1,
                    ),
                  ),
                  const SizedBox(height: 10),
                  StatefulBuilder(
                    builder: (context, setState) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            "Gender",
                            style: GoogleFonts.manrope(
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                              color: notifier.mainTextColor,
                            ),
                          ),
                          const Spacer(),
                          Checkbox(
                            activeColor: notifier.primaryColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5),
                            ),
                            value: _isChecked1,
                            onChanged: (bool? value) {
                              setState(
                                    () {
                                  if (value ?? false) {
                                    // If "Male" checkbox is checked, uncheck "Female"
                                    _isChecked1 = true;
                                    _isChecked2 = false; // Uncheck Female checkbox
                                  }
                                },
                              );
                            },
                          ),
                          Text(
                            "Male",
                            style: GoogleFonts.manrope(
                              fontSize: 15,
                              fontWeight:
                              _isChecked1 ? FontWeight.w700 : FontWeight.w500,
                              color: _isChecked1
                                  ? notifier.mainTextColor
                                  : notifier.descriptionText,
                            ),
                          ),
                          const SizedBox(width: 5), // Space between checkboxes
                          Checkbox(
                            activeColor: notifier.primaryColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5),
                            ),
                            value: _isChecked2,
                            onChanged: (bool? value) {
                              setState(
                                    () {
                                  if (value ?? false) {
                                    // If "Female" checkbox is checked, uncheck "Male"
                                    _isChecked2 = true;
                                    _isChecked1 = false; // Uncheck Male checkbox
                                  }
                                },
                              );
                            },
                          ),
                          Text(
                            "Female",
                            style: GoogleFonts.manrope(
                              fontSize: 15,
                              fontWeight:
                              _isChecked2 ? FontWeight.w700 : FontWeight.w500,
                              color: _isChecked2
                                  ? notifier.mainTextColor
                                  : notifier.descriptionText,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                  _isChecked1 == true
                      ? StatefulBuilder(
                    builder: (context, setState) {
                      return Padding(
                        padding: const EdgeInsets.only(left: 0),
                        child: SizedBox(
                          height: MediaQuery.of(context).size.height * 0.70,
                          child: ListView.builder(
                            shrinkWrap: true,
                            physics: const BouncingScrollPhysics(),
                            scrollDirection: Axis.vertical,
                            itemCount: maleHaircuts.length,
                            itemBuilder: (context, index) {
                              return _buildHaircutItem(
                                context,
                                index,
                                maleHaircutsImage,
                                maleHaircuts,
                                true,
                                setState,
                              );
                            },
                          ),
                        ),
                      );
                    },
                  )
                      : StatefulBuilder(
                    builder: (context, setState) {
                      return Padding(
                        padding: const EdgeInsets.only(left: 0),
                        child: SizedBox(
                          height: MediaQuery.of(context).size.height * 0.70,
                          child: ListView.builder(
                            shrinkWrap: true,
                            physics: const BouncingScrollPhysics(),
                            scrollDirection: Axis.vertical,
                            itemCount: categoryImages.length,
                            itemBuilder: (context, index) {
                              return _buildHaircutItem(
                                context,
                                index,
                                gridListForGirls,
                                girlsHaircuts,
                                false,
                                setState,
                              );
                            },
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
          floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
          floatingActionButton: Padding(
            padding: const EdgeInsets.all(12.0),
            child: GestureDetector(
              onTap: () {
                setState(() {
                  Navigator.pop(context);
                });
              },
              child: Container(
                width: double.maxFinite,
                height: 60,
                decoration: BoxDecoration(
                  color: notifier.primaryColor,
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Center(
                    child: Text(
                      "Done",
                      style: GoogleFonts.manrope(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    )),
              ),
            ),
          ),
        );
      },),
    );
  }

  Widget _buildHaircutItem(
      BuildContext context,
      int index,
      List<String> imageList,
      List<String> nameList,
      bool isMale,
      Function setState) {
    return Padding(
      padding: const EdgeInsets.all(1.0),
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedRadioIndex = index; // Update the selected index when tapped
          });
        },
        child: Container(
          color: Colors.transparent,
          height: 110,
          width: double.maxFinite,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: MediaQuery.of(context).size.width * (isMale ? 0.25 : 0.25),
                  height: 90,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    image: DecorationImage(
                      image: AssetImage(imageList[index]),
                      fit: BoxFit.cover,
                      alignment: Alignment.topCenter,
                    ),
                  ),
                ),
              ),
              SizedBox(
                child: Padding(
                  padding: const EdgeInsets.only(top: 15, left: 15, bottom: 5),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 20,
                        width: MediaQuery.of(context).size.width * (isMale ? 0.62 : 0.62),
                        child: Row(
                          children: [
                            Text(
                              nameList[index],
                              style: GoogleFonts.manrope(
                                color: notifier.mainTextColor,
                                fontWeight: FontWeight.w700,
                                fontSize: 16,
                              ),
                            ),
                            // Display category name
                            const Spacer(),
                            Checkbox(
                              activeColor: notifier.primaryColor,
                              side: BorderSide(width: 1,color: notifier.borderColor),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                                side: BorderSide.none,
                              ),
                              value: selectedRadioIndex == index,
                              // Checkbox is checked if it's the selected index
                              onChanged: (bool? value) {
                                setState(() {
                                  if (value != null && value) {
                                    selectedRadioIndex = index; // Set the selected index if checked
                                  } else {
                                    selectedRadioIndex = -1; // Reset if unchecked (optional)
                                  }
                                });
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        "45 min  .  20 booked",
                        style: GoogleFonts.manrope(
                          color: notifier.descriptionText,
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 5),
                      const Spacer(),
                      Text(
                        "\$15.00",
                        style: GoogleFonts.manrope(
                          color: notifier.mainTextColor,
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 15),
                    ],
                  ),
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
const List<String> gridListForGirls = [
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
];

const List<String> girlsHaircuts = [
  'Bob Cut',
  'Lob (Long Bob)',
  'Pixie Cut',
  'Shag Cut',
  'Curtain Bangs',
  'Blunt Cut',
  'Layered Cut',
  'Bangs',
  'Side-Swept Haircut',
  'Beach Waves',
];

const List<String> maleHaircutsImage = [
  "Assets/Image/men2.jpg",
  "Assets/Image/men3.jpg",
  "Assets/Image/image 10.jpg",
  "Assets/Image/saloner-2.jpeg",
  "Assets/Image/saloner-4.jpg",
];

const List<String> maleHaircuts = [
  'Buzz Cut',
  'Pompadour',
  'Crew Cut',
  'Fade Cut',
  'Undercut',
];

const List<String> categoryImages = [
  'Assets/Image/category-01.png',
  'Assets/Image/category-02.png',
  'Assets/Image/category-03.png',
  'Assets/Image/category-04.png',
  'Assets/Image/category-05.png',
  'Assets/Image/category-01.png',
];
