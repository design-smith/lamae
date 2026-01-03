import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:salontreand/Home%20Screen/Salon%20Detail%20Pages/Book%20Appointment/book_appointment.dart';

import '../../Variables/dark_light_color.dart';

class BookingPage extends StatefulWidget {
  final String imagePath;
  final String namePath;

  const BookingPage(
      {super.key, required this.imagePath, required this.namePath});

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  late ColorProvider notifier;
  bool isHairstylingSelected = true;
  bool isSpaSelected = true;
  bool isNailSelected = true;
  bool isEyebrowsSelected = true;
  bool isHairColorSelected = true;
  bool isMakeupSelected = true;
  bool isBodyGlowingSelected = true;
  bool isRetouchSelected = true;
  bool isFacialSelected = true;
  bool isCornerLashesSelected = true;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _currentPage);
  }

  int _currentPage = 0;
  late PageController _pageController;

   List<String> walkThroughImages = [
    "Assets/Image/Expert02.jpg",
    "Assets/Image/Expert04.jpg",
    "Assets/Image/Expert05.jpg",
    "Assets/Image/Expert03-removebg-preview.png",
  ];

  void _handlePageChanged(int page) {
    setState(() {
      _currentPage = page;
    });
  }

  @override
  Widget build(BuildContext context) {
    notifier = Provider.of<ColorProvider>(context, listen: true);

    return SafeArea(
      child: Scaffold(
        backgroundColor: notifier.getBackgroundColor,
        appBar: PreferredSize(
          preferredSize:
              Size.fromHeight(MediaQuery.of(context).size.height * 0.30),
          child: Stack(
            alignment: AlignmentDirectional.bottomEnd,
            children: [
              Container(
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                ),
                height: MediaQuery.of(context).size.height * 0.35,
                width: double.infinity,
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                    bottomRight: Radius.circular(30),
                    bottomLeft: Radius.circular(30),
                  ),
                  child: PageView.builder(
                    pageSnapping: true,
                    controller: _pageController,
                    onPageChanged: _handlePageChanged,
                    physics: const BouncingScrollPhysics(),
                    itemCount: walkThroughImages.length,
                    itemBuilder: (context, index) {
                      return _buildSlide(
                        walkThroughImages[index],
                      );
                    },
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: _buildPageIndicator(),
              ),
            ],
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 15, 10, 5),
                child: Text(
                  "${widget.namePath} Makeup",
                  style: GoogleFonts.manrope(
                    color: notifier.mainTextColor,
                    // color: Colors.black,
                    fontWeight: FontWeight.w700,
                    fontSize: 20,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 0, 6, 0),
                child: Row(
                  children: [
                    Text(
                      "Completed package offer till",
                      style: GoogleFonts.manrope(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: notifier.descriptionText,
                        // color: Colors.grey,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      "Jun 06,2024",
                      style: GoogleFonts.manrope(
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        // color: notifier.mainTextColor,
                        color: Colors.black,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(10),
                child: Text(
                  "Welcome to [Salon Name], where style meets sophistication. Our talented team is dedicated to "
                  "providing personalized services that reflect your unique beauty and style. Whether it’s a "
                  "trendy cut, a bold color transformation, or a soothing facial, we’re here to make every moment"
                  " of your visit unforgettable.",
                  style: GoogleFonts.manrope(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: notifier.descriptionText,
                    // color: Colors.grey,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 5,
                ),
              ),
              const SizedBox(height: 5),
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: Container(
                  width: double.maxFinite,
                  color: notifier.borderColor,
                  height: 0.5,
                ),
              ),
              const SizedBox(height: 5),
              ListTile(
                leading: Container(
                  height: 45,
                  width: 45,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),
                    color: notifier.primaryColor,
                  ),
                  child: Center(
                      child: SvgPicture.asset("Assets/Svgs/tick-circle.svg")),
                  // color: Colors.red,
                ),
                title: Text(
                  "Services",
                  style: GoogleFonts.manrope(
                    color: notifier.mainTextColor,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                subtitle: Text(
                  "Lorem ipsum dolor sit amet consectetur",
                  style: GoogleFonts.manrope(
                    color: notifier.descriptionText,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(5.0),
                child: Column(
                  children: [
                    _buildCheckboxRow('Hairstyling', 'Spa',
                        isHairstylingSelected, isSpaSelected),
                    _buildCheckboxRow(
                        'Nail', 'Eyebrows', isNailSelected, isEyebrowsSelected),
                    _buildCheckboxRow('Hair color', 'Makeup',
                        isHairColorSelected, isMakeupSelected),
                    _buildCheckboxRow('Body Glowing', 'Retouch',
                        isBodyGlowingSelected, isRetouchSelected),
                    _buildCheckboxRow(
                      'Facial',
                      'Corner Lashes',
                      isFacialSelected,
                      isCornerLashesSelected,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 60),
            ],
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        floatingActionButton: Padding(
          padding: const EdgeInsets.all(12.0),
          child: GestureDetector(
            onTap: () {
              setState(() {
                Navigator.push(context, MaterialPageRoute(
                  builder: (context) {
                    return const BookAppointment();
                  },
                ));
              });
            },
            child: Container(
              height: 55,
              width: double.maxFinite,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                color: notifier.primaryColor,
              ),
              child: Center(
                child: Text(
                  "Book now",
                  style: GoogleFonts.manrope(
                    color: Colors.black,
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCheckboxRow(
    String option1,
    String option2,
    bool option1Selected,
    bool option2Selected,
  ) {
    return Padding(
      padding: const EdgeInsets.only(left: 12),
      child: Row(
        children: [
          SizedBox(
            width: MediaQuery.of(context).size.width * 0.45,
            child: Padding(
              padding: const EdgeInsets.all(6.0),
              child: ListTile(
                minVerticalPadding: 0,
                minTileHeight: 5,
                contentPadding: EdgeInsets.zero,
                horizontalTitleGap: 0,
                leading: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    border: option1Selected
                        ? Border.all(
                            color: notifier.primaryColor.withOpacity(0.90),
                            width: 2,
                            strokeAlign: BorderSide.strokeAlignOutside,
                          )
                        : Border.all(
                            width: 0,
                            color: Colors.transparent,
                          ),
                  ),
                  width: 20,
                  height: 20,
                  child: Checkbox(
                    activeColor: notifier.primaryColor,
                    checkColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    value: option1Selected,
                    onChanged: (bool? value) {
                      setState(() {
                        if (option1 == 'Hairstyling') {
                          isHairstylingSelected = value!;
                        }
                        if (option1 == 'Spa') isSpaSelected = value!;
                        if (option1 == 'Nail') isNailSelected = value!;
                        if (option1 == 'Eyebrows') isEyebrowsSelected = value!;
                        if (option1 == 'Hair color') {
                          isHairColorSelected = value!;
                        }
                        if (option1 == 'Makeup') isMakeupSelected = value!;
                        if (option1 == 'Body Glowing') {
                          isBodyGlowingSelected = value!;
                        }
                        if (option1 == 'Retouch') isRetouchSelected = value!;
                        if (option1 == 'Facial') isFacialSelected = value!;
                        if (option1 == 'Corner Lashes') {
                          isCornerLashesSelected = value!;
                        }
                      });
                    },
                  ),
                ),
                title: Text(
                  option1,
                  style: GoogleFonts.manrope(
                    color: notifier.mainTextColor,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(
            width: MediaQuery.of(context).size.width * 0.45,
            child: ListTile(
              minVerticalPadding: 0,
              minTileHeight: 0,
              contentPadding: EdgeInsets.zero,
              horizontalTitleGap: 0,
              leading: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  border: option2Selected
                      ? Border.all(
                          color: notifier.primaryColor.withOpacity(0.90),
                          width: 1,
                          strokeAlign: BorderSide.strokeAlignOutside,
                        )
                      : Border.all(
                          width: 0,
                          color: Colors.transparent,
                        ),
                ),
                width: 20,
                height: 20,
                child: Checkbox(
                  activeColor: notifier.primaryColor,
                  splashRadius: 20,
                  checkColor: Colors.transparent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  value: option2Selected,
                  onChanged: (bool? value) {
                    setState(() {
                      if (option2 == 'Hairstyling') {
                        isHairstylingSelected = value!;
                      }
                      if (option2 == 'Spa') isSpaSelected = value!;
                      if (option2 == 'Nail') isNailSelected = value!;
                      if (option2 == 'Eyebrows') isEyebrowsSelected = value!;
                      if (option2 == 'Hair color') isHairColorSelected = value!;
                      if (option2 == 'Makeup') isMakeupSelected = value!;
                      if (option2 == 'Body Glowing') {
                        isBodyGlowingSelected = value!;
                      }
                      if (option2 == 'Retouch') isRetouchSelected = value!;
                      if (option2 == 'Facial') isFacialSelected = value!;
                      if (option2 == 'Corner Lashes') {
                        isCornerLashesSelected = value!;
                      }
                    });
                  },
                ),
              ),
              title: Text(
                option2,
                style: GoogleFonts.manrope(
                  color: notifier.mainTextColor,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSlide(String imagePath) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.30,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
        image: DecorationImage(
          image: AssetImage(imagePath),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildPageIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        walkThroughImages.length,
            (index) => Container(
          margin: const EdgeInsets.symmetric(horizontal: 5),
          width: _currentPage == index ? 25 : 10,
          height: _currentPage == index ? 10 : 10,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: _currentPage == index
                ? notifier.isDark ? Colors.black54 : Colors.white
                : Colors.white.withOpacity(0.5),
          ),
        ),
      ),
    );
  }


}
