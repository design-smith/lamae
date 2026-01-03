import 'package:flutter/material.dart';
import 'package:flutter_pannable_rating_bar/flutter_pannable_rating_bar.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../Variables/dark_light_color.dart';
import 'Book Appointment/book_appointment.dart';
import 'call_screen.dart';
import 'massage_screen.dart';

class SpecialistDetailPage extends StatefulWidget {
  final String name;
  final String imagePath;

  const SpecialistDetailPage(
      {super.key, required this.name, required this.imagePath});

  @override
  State<SpecialistDetailPage> createState() => _SpecialistDetailPageState();
}

class _SpecialistDetailPageState extends State<SpecialistDetailPage> {
  late ColorProvider notifier;
  double rating = 4.0;
  int _selectedIndex = 1;
  int? lenth = 3;

  void updateRating(int index, double value) {
    setState(() {
      rating = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    notifier = Provider.of<ColorProvider>(context, listen: true);
    return Scaffold(
      backgroundColor: notifier.getBackgroundColor,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            automaticallyImplyLeading: false,
            backgroundColor: notifier.getBackgroundColor,
            expandedHeight: MediaQuery.of(context).size.height * 0.50,
            floating: true,
            pinned: false,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                alignment: Alignment.center,
                clipBehavior: Clip.none,
                children: [
                  SingleChildScrollView(
                    physics: const NeverScrollableScrollPhysics(),
                    child: Column(
                      children: [
                        Container(
                            width: double.maxFinite,
                            height: 280,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage(widget.imagePath),
                                fit: BoxFit.cover,
                              ),
                              borderRadius: const BorderRadius.only(
                                bottomRight: Radius.circular(45),
                                bottomLeft: Radius.circular(45),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.only(
                                  top: 50, left: 10, right: 10),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        Navigator.pop(context);
                                      });
                                    },
                                    child: Container(
                                      width: 50,
                                      height: 50,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(50),
                                        // color: Colors.blue,
                                        border: Border.all(
                                          color: Colors.white,
                                          width: 0.5,
                                        ),
                                      ),
                                      child: Center(
                                        child: SvgPicture.asset(
                                          "Assets/Svgs/arrow_left.svg",
                                          width: 30,
                                          height: 30,
                                          colorFilter: const ColorFilter.mode(
                                            Colors.white,
                                            BlendMode
                                                .srcIn, // Use srcIn to apply the color effectively
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  const Spacer(),
                                  Container(
                                    width: 50,
                                    height: 50,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(50),
                                      // color: Colors.blue,
                                      border: Border.all(
                                        color: Colors.white,
                                        width: 0.5,
                                      ),
                                    ),
                                    child: Center(
                                      child: SvgPicture.asset(
                                        "Assets/Svgs/heart-icon.svg",
                                        width: 25,
                                        height: 25,
                                        colorFilter: const ColorFilter.mode(
                                          Colors.white,
                                          BlendMode
                                              .srcIn, // Use srcIn to apply the color effectively
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )),
                        SizedBox(
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Column(
                              children: [
                                const SizedBox(height: 60),
                                Row(
                                  children: [
                                    Text(
                                      "4.0",
                                      style: GoogleFonts.manrope(
                                        color: notifier.mainTextColor,
                                        fontSize: 15,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    const SizedBox(width: 3),
                                    PannableRatingBar(
                                      rate: rating,
                                      onChanged: (newRating) {
                                        // Update rating based on user input
                                      },
                                      spacing: 0,
                                      minRating: 3.00,
                                      maxRating: 5.00,
                                      items: List.generate(
                                        5,
                                        (i) => RatingWidget(
                                          selectedColor:
                                              const Color(0xffFF8300),
                                          // Change this to your desired color
                                          unSelectedColor:
                                              const Color(0xFFC0C0C0),
                                          // Change this to your desired color
                                          child: SvgPicture.asset(
                                            "Assets/Svgs/star for ratting.svg",
                                            height: 16,
                                            width: 16,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 50,
                                  width: double.maxFinite,
                                  child: ListTile(
                                    contentPadding: EdgeInsets.zero,
                                    title: Text(
                                      widget.name,
                                      style: GoogleFonts.manrope(
                                        color: notifier.mainTextColor,
                                        fontSize: 22,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    subtitle: Text(
                                      "Hair Stylist Lotus Salon",
                                      style: GoogleFonts.manrope(
                                        color: notifier.descriptionText,
                                        fontSize: 15,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    trailing: SizedBox(
                                      width: 110,
                                      child: Padding(
                                        padding: const EdgeInsets.all(2.0),
                                        child: Row(
                                          children: [
                                            GestureDetector(
                                              onTap: () {
                                                setState(() {
                                                  Navigator.push(context,
                                                      MaterialPageRoute(
                                                    builder: (context) {
                                                      return const MassageScreen();
                                                    },
                                                  ));
                                                });
                                              },
                                              child: Container(
                                                width: 50,
                                                height: 50,
                                                decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  border: Border.all(
                                                      color:
                                                          notifier.borderColor,
                                                      width: 1,
                                                      style: BorderStyle.solid),
                                                ),
                                                child: Center(
                                                  child: SvgPicture.asset(
                                                    "Assets/Svgs/MassageIcon.svg",
                                                    colorFilter:
                                                        ColorFilter.mode(
                                                      notifier.mainTextColor,
                                                      BlendMode.srcIn,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            GestureDetector(
                                              onTap: () {
                                                setState(() {
                                                  Navigator.push(context,
                                                      MaterialPageRoute(
                                                    builder: (context) {
                                                      return const CallScreen();
                                                    },
                                                  ));
                                                });
                                              },
                                              child: Container(
                                                width: 50,
                                                height: 50,
                                                decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: notifier.primaryColor,
                                                ),
                                                child: Center(
                                                  child: SvgPicture.asset(
                                                    "Assets/Svgs/call-icon.svg",
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 15),
                                Text(
                                  "Our salon isn't just about beauty — it's about taking time for yourself. "
                                  "Escape the stresses of everyday life as you indulge in one of our relaxing spa treatments. "
                                  "From luxurious facials that hydrate and brighten your skin to soothing massages that relieve tension, "
                                  "we aim to provide a sanctuary where you can unwind and rejuvenate.",
                                  style: GoogleFonts.manrope(
                                    color: notifier.descriptionText,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                                  textAlign: TextAlign.start,
                                  maxLines: 4,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    top: 230,
                    child: Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        image: DecorationImage(
                          image: AssetImage(widget.imagePath),
                          fit: BoxFit.cover,
                        ),
                        // color: Colors.blue,
                        border: Border.all(
                          color: Colors.white,
                          width: 3,
                          strokeAlign: BorderSide.strokeAlignOutside,
                          style: BorderStyle.solid,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildListDelegate(
              [
                Padding(
                  padding: const EdgeInsets.only(left: 8, right: 8),
                  child: SizedBox(
                    height: MediaQuery.of(context).size.height * 0.95,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Padding(
                            padding: const EdgeInsets.only(top: 10.0),
                            child: Container(
                              height: 4,
                              width: 25,
                              decoration: BoxDecoration(
                                color: Colors.grey.withOpacity(0.50),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              // color: Colors.blueGrey,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(8, 10, 8, 0),
                          child: SizedBox(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  // width: 120,
                                  child: _buildCategoryContainer('Gallery', 1),
                                ),
                                SizedBox(
                                  child:
                                      _buildCategoryContainer('Portfolio', 2),
                                ),
                                SizedBox(
                                  child: _buildCategoryContainer('Review', 3),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
                          child: SizedBox(
                            width: double.maxFinite,
                            height: 10,
                            child: SvgPicture.asset(
                                "Assets/Svgs/underline - svg.svg"),
                          ),
                        ),
                        StatefulBuilder(
                          builder: (context, setState) {
                            return _getSelectedContainer();
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Padding(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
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
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(50),
              color: notifier.primaryColor,
            ),
            width: double.maxFinite,
            height: 55,
            child: Center(
              child: Text(
                "Book",
                style: GoogleFonts.manrope(
                  color: Colors.black,
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryContainer(String title, int index) {
    bool isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIndex = index; // Update the selected index
        });
      },
      child: Container(
        padding: const EdgeInsets.fromLTRB(18, 10, 18, 10),
        child: Text(
          title,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 14,
            color:
                isSelected ? notifier.mainTextColor : const Color(0xff979491),
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _getSelectedContainer() {
    switch (_selectedIndex) {
      case 1:
        return _galleryContainer(); // Show Service container
      case 2:
        return _portfolioContainer(); // Show Package container
      case 3:
        return _reviewContainer(); // Show Gallery container
      default:
        return _galleryContainer(); // Default to About container
    }
  }

  Widget _galleryContainer() {
    return Padding(
      padding: const EdgeInsets.only(left: 4.0, right: 4, top: 10, bottom: 0),
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.85,
        child: Padding(
          padding: MediaQuery.of(context).viewInsets,
          child: GridView.custom(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            physics: const BouncingScrollPhysics(),
            reverse: false,
            // semanticChildCount: 15,
            gridDelegate: SliverQuiltedGridDelegate(
              crossAxisCount: 4,
              mainAxisSpacing: 3,
              crossAxisSpacing: 3,
              repeatPattern: QuiltedGridRepeatPattern.inverted,
              pattern: [
                const QuiltedGridTile(2, 2),
                const QuiltedGridTile(1, 1),
                const QuiltedGridTile(2, 1),
                const QuiltedGridTile(1, 1),
              ],
            ),
            childrenDelegate: SliverChildBuilderDelegate(
              childCount: gridListForGirls.length,
              (context, index) => Padding(
                padding: const EdgeInsets.all(1.0),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    image: DecorationImage(
                      image: AssetImage(gridListForGirls[index]),
                      fit: BoxFit.cover,
                      alignment: Alignment.topCenter,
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

  Widget _reviewContainer() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.85,
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: double.maxFinite,
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  border: Border.all(
                    width: 0.5,
                    color: notifier.borderColor,
                  ),
                ),
                child: SizedBox(
                  height: 58,
                  child: Row(
                    children: [
                      const SizedBox(width: 15),
                      SvgPicture.asset(
                        "Assets/Svgs/Link Icon.svg",
                        width: 23,
                        height: 23,
                        colorFilter: ColorFilter.mode(
                          notifier.mainTextColor,
                          BlendMode.srcIn,
                        ),
                      ),
                      const SizedBox(width: 10),
                      SvgPicture.asset(
                        "Assets/Svgs/Gallary Icon.svg",
                        width: 21,
                        height: 21,
                        colorFilter: ColorFilter.mode(
                          notifier.mainTextColor,
                          BlendMode.srcIn,
                        ),
                      ),
                      const SizedBox(width: 20),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.40,
                        height: 60,
                        child: Center(
                          child: TextField(
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: "Write your review....",
                              hintStyle: GoogleFonts.manrope(
                                color: notifier.descriptionText,
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            style: GoogleFonts.manrope(
                              color: notifier.mainTextColor,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      const Spacer(),
                      Padding(
                        padding: const EdgeInsets.only(top: 1, bottom: 1),
                        child: Container(
                          height: 50,
                          width: 50,
                          decoration: BoxDecoration(
                            // borderRadius: BorderRadius.circular(55),
                            color: notifier.primaryColor,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: SvgPicture.asset(
                              "Assets/Svgs/Send Icon.svg",
                              width: 25,
                              height: 25,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // const SizedBox(height: 5),
              ListView.builder(
                itemCount: lenth,
                shrinkWrap: true,
                padding: EdgeInsets.zero,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.fromLTRB(8, 10, 8, 0),
                    child: Container(
                      height: MediaQuery.of(context).size.height * 0.30,
                      width: double.maxFinite,
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: notifier.borderColor,
                            width: 0.5,
                          ),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          const SizedBox(height: 10),
                          Text(
                            "\"Sed ut perspictiantis unde omnines\"",
                            style: GoogleFonts.manrope(
                              color: notifier.mainTextColor,
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Row(
                            children: [
                              Text(
                                " 4.0",
                                style: GoogleFonts.manrope(
                                  color: notifier.descriptionText,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(width: 5),
                              PannableRatingBar(
                                rate: rating,
                                onChanged: (newRating) {},
                                spacing: 0,
                                minRating: 3.00,
                                maxRating: 5.00,
                                items: List.generate(
                                  5,
                                  (i) => RatingWidget(
                                    selectedColor: const Color(0xffFF8300),
                                    unSelectedColor: const Color(0xFFC0C0C0),
                                    child: SvgPicture.asset(
                                        "Assets/Svgs/star for ratting.svg",
                                        height: 16,
                                        width: 16),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),
                          Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.fromLTRB(4,0,6,0),
                                child: SvgPicture.asset(
                                  "Assets/Svgs/Calender Icon.svg",
                                  colorFilter: ColorFilter.mode(notifier.mainTextColor, BlendMode.srcIn),
                                  width: 16,
                                  height: 16,
                                ),
                              ),
                              Text(
                                "05 Jun, 2024",
                                style: GoogleFonts.manrope(
                                  color: notifier.descriptionText,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(width: 15),
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: SvgPicture.asset(
                                  "Assets/Svgs/location-01.svg",
                                  colorFilter: ColorFilter.mode(notifier.mainTextColor, BlendMode.srcIn),
                                  width: 16,
                                  height: 16,
                                ),
                              ),
                              Center(
                                child: Text(
                                  "USA",
                                  style: GoogleFonts.manrope(
                                    color: notifier.descriptionText,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Text(
                            "What really sets this salon apart, though, is the attention to detail and the genuine care that the team puts "
                            "into making you feel like the best version of yourself. They don't just give you a "
                            "great cut or color — they give you an experience that leaves you feeling refreshed, confident, and pampered.",
                            style: GoogleFonts.manrope(
                              color: notifier.descriptionText,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                            textAlign: TextAlign.start,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 4,
                          ),
                          const SizedBox(height: 5),
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            // minTileHeight: -10,
                            minVerticalPadding: 0,
                            horizontalTitleGap: 0,
                            leading: Container(
                              height: 45,
                              width: 45,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(45),
                                image: const DecorationImage(
                                    image: AssetImage(
                                        "Assets/Png/Grid-Photo9.jpg",),
                                    fit: BoxFit.cover),
                              ),
                            ),
                            title: Padding(
                              padding: const EdgeInsets.only(left: 6.0),
                              child: Text(
                                "Jenny Wilson",
                                style: GoogleFonts.manrope(
                                  color: notifier.mainTextColor,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            subtitle: Padding(
                              padding: const EdgeInsets.only(left: 6.0),
                              child: Text(
                                "@jenny",
                                style: GoogleFonts.manrope(
                                  color: notifier.descriptionText,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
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
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.only(bottom: 10.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          if (lenth == 3) {
                            lenth = 20;
                          } else if (lenth == 20) {
                            lenth = 3;
                          }
                        });
                      },
                      child: lenth == 3
                          ? Row(
                              children: [
                                Text(
                                  "All Review 32",
                                  style: GoogleFonts.manrope(
                                    color: notifier.mainTextColor,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 15,
                                  ),
                                ),
                                const SizedBox(width: 5),
                                SvgPicture.asset(
                                  "Assets/Svgs/arrow-down.svg",
                                  colorFilter: ColorFilter.mode(
                                      notifier.mainTextColor, BlendMode.srcIn),
                                ),
                              ],
                            )
                          : Row(
                              children: [
                                Text(
                                  "Less Review ",
                                  style: GoogleFonts.manrope(
                                    color: notifier.mainTextColor,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 15,
                                  ),
                                ),
                                const SizedBox(width: 5),
                                SvgPicture.asset(
                                  "Assets/Svgs/arrow-right.svg",
                                  colorFilter:  ColorFilter.mode(
                                    notifier.mainTextColor,
                                    BlendMode
                                        .srcIn, // Use srcIn to apply the color effectively
                                  ),
                                ),
                              ],
                            ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 70),
            ],
          ),
        ),
      ),
    );
  }

  Widget _portfolioContainer() {
    return Column(
      children: [
        const SizedBox(height: 5),
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.85,
          child: ListView.builder(
            padding: EdgeInsets.zero,
            physics: const BouncingScrollPhysics(),
            itemCount: 10,
            shrinkWrap: true,
            scrollDirection: Axis.vertical,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.fromLTRB(6, 5, 6, 0),
                child: Column(
                  children: [
                    SizedBox(
                      height: 125,
                      width: double.maxFinite,
                      child: ListTile(
                        minLeadingWidth: 90,
                        contentPadding: EdgeInsets.zero,
                        title: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(bottom: 8.0),
                              child: Container(
                                height: 110,
                                width: 120,
                                decoration: BoxDecoration(
                                  image: DecorationImage(
                                    image: AssetImage(
                                      gridListForGirls[index + 1],
                                    ),
                                    fit: BoxFit.cover,
                                    alignment: Alignment.topCenter,
                                  ),
                                  borderRadius: BorderRadius.circular(15),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(8, 8, 0, 0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Blow-dry: straight & smooth",
                                    style: GoogleFonts.manrope(
                                      color: notifier.mainTextColor,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      SvgPicture.asset(
                                        "Assets/Svgs/star for ratting.svg",
                                        height: 17,
                                        width: 17,
                                      ),
                                      const SizedBox(width: 2),
                                      Text(
                                        "4.5 | 45 min",
                                        style: GoogleFonts.manrope(
                                          color: notifier.descriptionText,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 14,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const Spacer(),
                                  Stack(
                                    children: [
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(top: 8.0),
                                        child: Text(
                                          "\$15.00",
                                          style: GoogleFonts.manrope(
                                            color: notifier.mainTextColor,
                                            fontWeight: FontWeight.w600,
                                            fontSize: 16,
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        width:
                                            MediaQuery.of(context).size.width *
                                                0.60,
                                        child: Row(
                                          children: [
                                            const Text(""),
                                            const Spacer(),
                                            Container(
                                              width: 60,
                                              height: 30,
                                              decoration: BoxDecoration(
                                                color: notifier.isDark
                                                    ? const Color(0xfff8f8f8)
                                                        .withOpacity(0.20)
                                                    : Colors.black,
                                                borderRadius:
                                                    BorderRadius.circular(30),
                                              ),
                                              child: Center(
                                                child: Text(
                                                  "Book",
                                                  style: GoogleFonts.manrope(
                                                    color: Colors.white,
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 14),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 10, bottom: 5),
                      child: Container(
                        width: double.maxFinite,
                        height: 0.5,
                        color: notifier.borderColor,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

// UI Constants - Gallery images for display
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
  "Assets/Png/Grid-Photo12.jpg",
  "Assets/Png/Grid-Photo11.jpg",
  "Assets/Png/Grid-Photo16.jpg",
  "Assets/Png/Grid-Photo15.jpg",
  "Assets/Png/Grid-Photo13.jpg",
  "Assets/Png/Grid-Photo14.jpg",
];
