import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_pannable_rating_bar/flutter_pannable_rating_bar.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import 'package:salontreand/Home%20Screen/Salon%20Detail%20Pages/booking_page.dart';
import 'package:salontreand/Home%20Screen/Salon%20Detail%20Pages/call_for_saloon.dart';
import 'package:salontreand/Home%20Screen/Salon%20Detail%20Pages/serviceview_details_page.dart';

import '../../Location Screens/active_search02.dart';
import '../../Variables/dark_light_color.dart';
import '../search_page.dart';
import 'specialist_detail_page.dart';

class SalonDetailPage extends StatefulWidget {
  final String imagePath;
  final String salonName;
  final double rating;

  const SalonDetailPage({
    super.key,
    required this.imagePath,
    required this.salonName,
    required this.rating,
  });

  @override
  State<SalonDetailPage> createState() => _SalonDetailPageState();
}

class _SalonDetailPageState extends State<SalonDetailPage> {
  final Completer<GoogleMapController> _controller =
      Completer<GoogleMapController>();

  static const CameraPosition _kGooglePlex = CameraPosition(
    bearing: 21.238735936903716,
    target: LatLng(21.238766857632925, 72.88893130898481),
    tilt: 72.88903710154877,
    zoom: 14.1519,
  );

  late ColorProvider notifier;
  int _selectedIndex = 0;
  int? selectedIndex;
  int _selectedIndexHeart = 0;

  int? lenth = 3;

  double rating = 4.0;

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
            expandedHeight: 300,
            floating: true,
            pinned: false,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                width: double.maxFinite,
                height: 300,
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(35),
                    bottomRight: Radius.circular(35),
                  ),
                  image: DecorationImage(
                    image: AssetImage(widget.imagePath),
                    fit: BoxFit.cover,
                  ),
                ),
                child: SafeArea(
                  child: Column(
                    children: [
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          const SizedBox(width: 8),
                          GestureDetector(
                            onTap: () {
                              Navigator.pop(context);
                            },
                            child: Container(
                              width: 45,
                              height: 45,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(50),
                                color: Colors.transparent,
                                border: Border.all(
                                  width: 0.70,
                                  color: Colors.white,
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(10.0),
                                child: SvgPicture.asset(
                                  "Assets/Svgs/arrow_left.svg",
                                  colorFilter: const ColorFilter.mode(
                                    Colors.white,
                                    BlendMode.srcIn,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const Spacer(),
                          GestureDetector(
                            onTap: () {
                              showModalBottomSheet(
                                context: context,
                                isScrollControlled: true,
                                backgroundColor: notifier.getBackgroundColor,
                                shape: const RoundedRectangleBorder(
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(30),
                                    topRight: Radius.circular(30),
                                  ),
                                ),
                                builder: (context) {
                                  return Padding(
                                    padding: const EdgeInsets.fromLTRB(
                                        10, 4, 10, 10),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Container(
                                          height: 3.5,
                                          width: 35,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(20),
                                            color: notifier.borderColor,
                                          ),
                                        ),
                                        const SizedBox(height: 10),
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                'Share to',
                                                style: GoogleFonts.manrope(
                                                  fontSize: 18,
                                                  fontWeight: FontWeight.w700,
                                                  color: notifier.mainTextColor,
                                                ),
                                              ),
                                              GestureDetector(
                                                onTap: () {
                                                  setState(() {
                                                    Navigator.pop(context);
                                                  });
                                                },
                                                child: Icon(
                                                  Icons.close,
                                                  color: notifier.mainTextColor,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(height: 10),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            left: 8,
                                            right: 8,
                                          ),
                                          child: Container(
                                            height: 0.5,
                                            width: double.maxFinite,
                                            color: notifier.borderColor,
                                          ),
                                        ),
                                        const SizedBox(height: 20),
                                        SizedBox(
                                          height: 70,
                                          child: ListView.builder(
                                            shrinkWrap: true,
                                            scrollDirection: Axis.horizontal,
                                            itemCount: 5,
                                            itemBuilder: (context, index) {
                                              return Padding(
                                                padding:
                                                    const EdgeInsets.all(4.0),
                                                child: Container(
                                                  width: 65,
                                                  height: 65,
                                                  decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    border: Border.all(
                                                      color:
                                                          notifier.borderColor,
                                                      width: 0.5,
                                                    ),
                                                  ),
                                                  child: Center(
                                                    child: SvgPicture.asset(
                                                      socialIConsList[index],
                                                    ),
                                                  ),
                                                ),
                                              );
                                            },
                                          ),
                                        ),
                                        const SizedBox(height: 20),
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: GestureDetector(
                                            onTap: () {
                                              Navigator.pop(context);
                                            },
                                            child: Container(
                                              height: 55,
                                              width: double.maxFinite,
                                              decoration: BoxDecoration(
                                                color: notifier.primaryColor,
                                                borderRadius:
                                                    BorderRadius.circular(50),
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
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              );
                            },
                            child: Container(
                              width: 45,
                              height: 45,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(50),
                                color: Colors.transparent,
                                border: Border.all(
                                  width: 0.70,
                                  color: Colors.white,
                                ),
                              ),
                              child: Center(
                                child: SvgPicture.asset(
                                  "Assets/Svgs/share-icon.svg",
                                  colorFilter: const ColorFilter.mode(
                                    Colors.white,
                                    BlendMode.srcIn,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 5),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                if (_selectedIndexHeart == 0) {
                                  _selectedIndexHeart = 1;
                                } else if (_selectedIndexHeart == 1) {
                                  _selectedIndexHeart = 0;
                                }
                              });
                            },
                            child: Container(
                              width: 45,
                              height: 45,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(50),
                                color: Colors.transparent,
                                border: Border.all(
                                  width: 0.70,
                                  color: Colors.white,
                                ),
                              ),
                              child: Center(
                                child: _selectedIndexHeart == 0
                                    ? SvgPicture.asset(
                                        "Assets/Svgs/heart-icon.svg",
                                        colorFilter: const ColorFilter.mode(
                                          Colors.white,
                                          BlendMode.srcIn,
                                        ),
                                      )
                                    : SvgPicture.asset("Assets/Svgs/heart.svg"),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                        ],
                      ),
                      const Spacer(),
                      Container(
                        height: 100,
                        decoration: BoxDecoration(
                          borderRadius: const BorderRadius.only(
                            bottomRight: Radius.circular(35),
                            bottomLeft: Radius.circular(35),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.45),
                              spreadRadius: 0,
                              blurRadius: 10,
                              offset: const Offset(0, 0),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 8),
                              child: Row(
                                children: [
                                  Container(
                                    width: 60,
                                    height: 27,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(50),
                                      color: const Color(0xff15b007),
                                    ),
                                    child: Center(
                                      child: Text(
                                        "Open",
                                        style: GoogleFonts.manrope(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 14,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 5),
                                  Container(
                                    width: 60,
                                    height: 27,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(50),
                                      color: Colors.white.withOpacity(0.25),
                                    ),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        SvgPicture.asset(
                                          "Assets/Svgs/star for ratting.svg",
                                          height: 16,
                                          width: 16,
                                        ),
                                        const SizedBox(width: 3),
                                        Text(
                                          "${widget.rating}",
                                          style: GoogleFonts.manrope(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            ListTile(
                              title: Text(
                                widget.salonName,
                                style: GoogleFonts.manrope(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 20,
                                  color: Colors.white,
                                ),
                              ),
                              subtitle: Padding(
                                padding: const EdgeInsets.only(right: 20.0),
                                child: Text(
                                  "1901 Thornridge Cir. Shiloh, Hawaii 81063",
                                  style: GoogleFonts.manrope(
                                    fontWeight: FontWeight.w400,
                                    fontSize: 16,
                                    color: Colors.white.withOpacity(0.90),
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              trailing: SizedBox(
                                width: 100,
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) {
                                                return CallForSaloon(
                                                    name: widget.salonName,
                                                    imagePath:
                                                        widget.imagePath);
                                              },
                                            ),
                                          );
                                        });
                                      },
                                      child: Container(
                                        width: 45,
                                        height: 45,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(50),
                                          color: Colors.white,
                                          border: Border.all(
                                            width: 0.70,
                                            color: Colors.white,
                                          ),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(10.0),
                                          child: SvgPicture.asset(
                                            "Assets/Svgs/call-icon.svg",
                                            colorFilter: const ColorFilter.mode(
                                              Colors.black,
                                              BlendMode.srcIn,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) {
                                                return const ActiveSearch02();
                                              },
                                            ),
                                          );
                                        });
                                      },
                                      child: Container(
                                        width: 45,
                                        height: 45,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(50),
                                          color: notifier.primaryColor,
                                          // Example primary color
                                          border: Border.all(
                                            width: 0.70,
                                            color: Colors.greenAccent.withOpacity(
                                                0.20), // Same color as the background
                                          ),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(10.0),
                                          child: SvgPicture.asset(
                                            "Assets/Svgs/Direction-Icon.svg",
                                            colorFilter: const ColorFilter.mode(
                                              Colors.black,
                                              BlendMode.srcIn,
                                            ),
                                          ),
                                        ),
                                      ),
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
                ),
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildListDelegate(
              [
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 20, top: 20),
                      child: Align(
                        alignment: AlignmentDirectional.topStart,
                        child: Text(
                          "Top specialist",
                          style: GoogleFonts.manrope(
                            color: notifier.mainTextColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 275,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        shrinkWrap: true,
                        itemCount: specialistJob.length,
                        itemBuilder: (context, index) {
                          return showContainerTopSpecialist(index);
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(8, 0, 8, 0),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                                width: 90,
                                child: _buildCategoryContainer('About', 0)),
                            SizedBox(
                                width: 90,
                                child: _buildCategoryContainer('Service', 1)),
                            SizedBox(
                                width: 90,
                                child: _buildCategoryContainer('Package', 2)),
                            SizedBox(
                                width: 90,
                                child: _buildCategoryContainer('Gallery', 3)),
                            SizedBox(
                                width: 90,
                                child: _buildCategoryContainer('Review', 4)),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 5),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
                      child: SizedBox(
                        width: double.maxFinite,
                        height: 10,
                        child:
                            SvgPicture.asset("Assets/Svgs/underline - svg.svg"),
                      ),
                    ),
                    StatefulBuilder(
                      builder: (context, setState) {
                        return SizedBox(child: _getSelectedContainer());
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget showContainerTopSpecialist(int index) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: GestureDetector(
        onTap: () {
          Navigator.push(context, MaterialPageRoute(
            builder: (context) {
              return SpecialistDetailPage(
                name: specialistName[index],
                imagePath: specialistImage[index],
              );
            },
          ));
        },
        child: Container(
          width: 200,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25),
            border: Border.all(color: notifier.borderColor, width: 0.5),
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(4.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.asset(
                    specialistImage[index],
                    alignment: FractionalOffset.center,
                    width: 220,
                    height: 175,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 8, 10, 5),
                child: Row(
                  children: [
                    Text(
                      specialistName[index],
                      style: GoogleFonts.manrope(
                        color: notifier.mainTextColor,
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
                    const Spacer(),
                    SvgPicture.asset(
                      "Assets/Svgs/star for ratting.svg",
                      width: 17,
                      height: 17,
                    ),
                    Text(
                      " 4.0",
                      style: GoogleFonts.manrope(
                        color: notifier.descriptionText,
                        fontWeight: FontWeight.w400,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 0, 6, 0),
                child: Row(
                  children: [
                    SizedBox(
                      width: 90,
                      child: Text(
                        specialistJob[index],
                        style: GoogleFonts.manrope(
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                          color: notifier.descriptionText,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      width: 60,
                      height: 25,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: notifier.isDark
                            ? const Color(0xfff8f8f8).withOpacity(0.30)
                            : Colors.black,
                      ),
                      child: Center(
                        child: Text(
                          "Book",
                          style: GoogleFonts.manrope(
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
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
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }

  Widget _getSelectedContainer() {
    switch (_selectedIndex) {
      case 0:
        return _aboutContainer(); // Show About container
      case 1:
        return _serviceContainer(); // Show Service container
      case 2:
        return _packageContainer(); // Show Package container
      case 3:
        return _galleryContainer(); // Show Gallery container
      case 4:
        return _reviewContainer(); // Show Review container
      default:
        return _aboutContainer(); // Default to About container
    }
  }

  Widget _aboutContainer() {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.85,
      child: Column(
        children: [
          Stack(
            children: [
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.85,
                width: double.maxFinite,
                child: GoogleMap(
                  // buildingsEnabled: true,
                  // padding: EdgeInsets.all(10),
                  mapType: MapType.normal,
                  initialCameraPosition: _kGooglePlex,
                  onMapCreated: (GoogleMapController controller) {
                    _controller.complete(controller);
                  },
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      notifier.getBackgroundColor,
                      notifier.getBackgroundColor.withOpacity(0.50),
                      notifier.getBackgroundColor.withOpacity(0.20),
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: notifier.getBackgroundColor,
                      spreadRadius: 15,
                      blurRadius: 15,
                      blurStyle: BlurStyle.normal,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua."
                        "Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat",
                        style: GoogleFonts.manrope(
                          color: notifier.descriptionText,
                          fontWeight: FontWeight.w500,
                          fontSize: 15,
                        ),
                        maxLines: 7,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        "Sed ut perspiciati sunder omni istee natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam.",
                        style: GoogleFonts.manrope(
                          color: notifier.descriptionText,
                          fontWeight: FontWeight.w500,
                          fontSize: 15,
                        ),
                        maxLines: 7,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
                      child: Container(
                        width: double.maxFinite,
                        height: 175,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(22),
                          border: Border.all(
                            color: notifier.borderColor,
                            width: 0.5,
                            style: BorderStyle.solid,
                          ),
                        ),
                        child: Column(
                          children: [
                            SizedBox(
                              width: double.maxFinite,
                              height: 70,
                              child: Padding(
                                padding:
                                    const EdgeInsets.fromLTRB(20, 10, 12, 0),
                                child: ListTile(
                                  contentPadding: const EdgeInsets.all(0),
                                  leading: Container(
                                    height: 50,
                                    width: 50,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(50),
                                      color: notifier.primaryColor,
                                    ),
                                    child: Center(
                                        child: SvgPicture.asset(
                                            "Assets/Svgs/clock-icon.svg")),
                                  ),
                                  title: Text(
                                    "Opening Hours",
                                    style: GoogleFonts.manrope(
                                      color: notifier.mainTextColor,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  subtitle: Text(
                                    "Lorem ipsum dolor sit amet consectetur ",
                                    style: GoogleFonts.manrope(
                                      color: notifier.descriptionText,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 1,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 5),
                            Padding(
                              padding: const EdgeInsets.all(15.0),
                              child: Container(
                                width: double.maxFinite,
                                height: 1,
                                color: notifier.borderColor,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 15),
                              child: Row(
                                children: [
                                  Text(
                                    "Monday - Friday :  ",
                                    style: GoogleFonts.manrope(
                                      color: notifier.descriptionText,
                                      fontSize: 15,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  Text(
                                    "8:30 am - 9:30 pm",
                                    style: GoogleFonts.manrope(
                                      color: notifier.mainTextColor,
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 6),
                            Padding(
                              padding: const EdgeInsets.only(left: 15),
                              child: Row(
                                children: [
                                  Text(
                                    "Saturday - Sunday :  ",
                                    style: GoogleFonts.manrope(
                                      color: notifier.descriptionText,
                                      fontSize: 15,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  Text(
                                    "9:00 am - 1:00 pm",
                                    style: GoogleFonts.manrope(
                                      color: notifier.mainTextColor,
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                    ),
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
              ),
              Positioned(
                bottom: 10,
                child: SizedBox(
                  width: MediaQuery.of(context).size.width * 0.99,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(8, 0, 8, 0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          width: MediaQuery.of(context).size.width * 0.46,
                          height: 60,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                            color: Colors.black,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                "Contact us",
                                style: GoogleFonts.manrope(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 18,
                                ),
                              ),
                              const SizedBox(width: 7),
                              SvgPicture.asset(
                                "Assets/Svgs/call-icon.svg",
                                colorFilter: const ColorFilter.mode(
                                  Colors.white,
                                  BlendMode
                                      .srcIn, // Use srcIn to apply the color effectively
                                ),
                              ),
                            ],
                          ),
                        ),
                        // Spacer(),
                        Container(
                          width: MediaQuery.of(context).size.width * 0.46,
                          height: 60,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                            color: notifier.primaryColor,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                "Get Direction",
                                style: GoogleFonts.manrope(
                                  color: Colors.black,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 18,
                                ),
                              ),
                              const SizedBox(width: 7),
                              SvgPicture.asset(
                                "Assets/Svgs/Direction-Icon.svg",
                                colorFilter: const ColorFilter.mode(
                                  Colors.black,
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
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _serviceContainer() {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.66,
      child: Column(
        children: [
          ListView.builder(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: servicesListIcon.length,
            itemBuilder: (context, index) {
              bool isSelected = selectedIndex == index;
              return Padding(
                padding: const EdgeInsets.fromLTRB(6, 2, 6, 2),
                child: Container(
                  width: double.maxFinite,
                  height: 75,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: isSelected
                        ? notifier.primaryColor
                        : Colors.transparent, // Change color if selected
                  ),
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        showModalBottomSheet(
                          enableDrag: true,
                          isDismissible: true,
                          constraints: BoxConstraints.loose(
                            Size.fromHeight(
                              MediaQuery.of(context).size.height * 0.90,
                            ),
                          ),
                          isScrollControlled: true,
                          shape: const OutlineInputBorder(
                            borderSide:
                                BorderSide(color: Colors.black, width: 1),
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(30),
                              topRight: Radius.circular(30),
                            ),
                          ),
                          backgroundColor: notifier.getBackgroundColor,
                          context: context,
                          builder: (context) {
                            return StatefulBuilder(
                              builder: (context, setState) {
                                return ServiceViewDetailsPage(
                                  name: servicesList[index],
                                );
                              },
                            );
                          },
                        );
                        selectedIndex =
                            isSelected ? null : index; // Toggle selection
                      });
                    },
                    child: Center(
                      child: ListTile(
                        leading: Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            border: Border.all(
                                color: notifier.borderColor, width: 0.5),
                            borderRadius: BorderRadius.circular(50),
                          ),
                          child: Center(
                            child: Image.asset(
                              servicesListIcon[index],
                              height: 25,width: 25,
                              color: selectedIndex == index
                                  ? Colors.black
                                  : notifier.mainTextColor,
                            ),
                          ),
                        ),
                        title: Text(
                          servicesList[index],
                          // Replace with dynamic title if needed
                          style: GoogleFonts.manrope(
                            color: selectedIndex == index
                                ? Colors.black
                                : notifier.mainTextColor,
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                          ),
                        ),
                        subtitle: Text(
                          "10 types", // Replace with dynamic subtitle if needed
                          style: GoogleFonts.manrope(
                            color: notifier.descriptionText,
                            fontWeight: FontWeight.w400,
                            fontSize: 15,
                          ),
                        ),
                        trailing: selectedIndex != index
                            ? Text(
                                "View",
                                style: GoogleFonts.manrope(
                                  color: notifier.descriptionText,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 14,
                                ),
                              )
                            : Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    "\$5.00",
                                    style: GoogleFonts.manrope(
                                      color: selectedIndex != null
                                          ? Colors.black
                                          : notifier.mainTextColor,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 14,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    priceList[index],
                                    style: GoogleFonts.manrope(
                                      color: notifier.descriptionText,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: InkWell(
              onTap: () {
                // Show BottomSheet when "Book Now" is tapped
                showModalBottomSheet(
                  enableDrag: true,
                  isDismissible: true,
                  constraints: BoxConstraints.loose(
                    Size.fromHeight(
                      MediaQuery.of(context).size.height * 0.90,
                    ),
                  ),
                  isScrollControlled: true,
                  shape: const OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.black, width: 1),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  backgroundColor: notifier.getBackgroundColor,
                  context: context,
                  builder: (context) {
                    return StatefulBuilder(
                      builder: (context, setState) {
                        return const ServiceViewDetailsPage(
                          name:
                              "Book Now", // You can modify this based on your requirements
                        );
                      },
                    );
                  },
                );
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
                    "Book now",
                    style: GoogleFonts.manrope(
                      color: selectedIndex != null
                          ? Colors.black
                          : notifier.descriptionText,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget _packageContainer() {
    return Column(
      children: [
        const SizedBox(height: 5),
        SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: expertListImage.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  width: double.maxFinite,
                  height: 285,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    border: Border.all(
                      color: notifier.borderColor,
                      width: 0.5,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Image.asset(
                            expertListImage[index],
                            alignment: FractionalOffset.center,
                            height: 165,
                            width: double.maxFinite,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(10, 15, 10, 5),
                        child: Text(
                          salonerNames[index],
                          style: GoogleFonts.manrope(
                            color: notifier.mainTextColor,
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(10, 0, 6, 0),
                        child: Row(
                          children: [
                            Text(
                              "Completed package offer till ",
                              style: GoogleFonts.manrope(
                                fontSize: 15,
                                fontWeight: FontWeight.w400,
                                color: notifier.descriptionText,
                              ),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                            ),
                            Text(
                              "Jun 06,2024",
                              style: GoogleFonts.manrope(
                                fontSize: 15,
                                fontWeight: FontWeight.w400,
                                color: notifier.mainTextColor,
                              ),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(10, 8, 12, 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "\$100.00",
                              style: GoogleFonts.manrope(
                                fontSize: 15,
                                fontWeight: FontWeight.w400,
                                color: notifier.mainTextColor,
                              ),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                            ),
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  Navigator.push(context, MaterialPageRoute(
                                    builder: (context) {
                                      return BookingPage(
                                        imagePath: expertListImage[index],
                                        namePath: salonerNames[index],
                                      );
                                    },
                                  ));
                                });
                              },
                              child: Container(
                                width: 80,
                                height: 30,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(40),
                                  color: notifier.isDark
                                      ? const Color(0xfff8f8f8)
                                          .withOpacity(0.20)
                                      : Colors.black,
                                ),
                                child: Center(
                                  child: Text(
                                    "Book now",
                                    style: GoogleFonts.manrope(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 15,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _galleryContainer() {
    return Padding(
      padding: const EdgeInsets.only(left: 8.0, right: 8, bottom: 10, top: 10),
      child: SizedBox(
        child: GridView.custom(
          padding: EdgeInsets.zero,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          reverse: false,
          // semanticChildCount: 15,
          gridDelegate: SliverQuiltedGridDelegate(
            crossAxisCount: 4,
            mainAxisSpacing: 4,
            crossAxisSpacing: 4,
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
              padding: const EdgeInsets.all(2.0),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  image: DecorationImage(
                      image: AssetImage(gridListForGirls[index]),
                      fit: BoxFit.cover,
                      alignment: Alignment.topCenter),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: double.maxFinite,
            height: 60,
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
                        notifier.mainTextColor, BlendMode.srcIn),
                  ),
                  const SizedBox(width: 10),
                  SvgPicture.asset(
                    "Assets/Svgs/Gallary Icon.svg",
                    width: 21,
                    height: 21,
                    colorFilter: ColorFilter.mode(
                        notifier.mainTextColor, BlendMode.srcIn),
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
                    padding: const EdgeInsets.all(2.0),
                    child: Container(
                      height: 55,
                      width: 55,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(55),
                        color: notifier.primaryColor,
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
          const SizedBox(height: 5),
          ListView.builder(
            padding: EdgeInsets.zero,
            itemCount: lenth,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.fromLTRB(8, 5, 8, 0),
                child: Container(
                  height: MediaQuery.of(context).size.height * 0.30,
                  width: double.maxFinite,
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: notifier.borderColor,
                        width: 0.6,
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
                            onChanged: (newRating) {
                              // Update rating based on user input
                            },
                            spacing: 0,
                            minRating: 3.00,
                            maxRating: 5.00,
                            items: List.generate(
                              5,
                              (i) => RatingWidget(
                                selectedColor: const Color(0xffFF8300),
                                // Change this to your desired color
                                unSelectedColor: const Color(0xFFC0C0C0),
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
                      const SizedBox(height: 5),
                      Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(4.0),
                            child: SvgPicture.asset(
                              "Assets/Svgs/Calender Icon.svg",
                              width: 18,
                              height: 18,
                              colorFilter: ColorFilter.mode(
                                  notifier.mainTextColor, BlendMode.srcIn),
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
                              width: 18,
                              height: 18,
                              colorFilter: ColorFilter.mode(
                                  notifier.mainTextColor, BlendMode.srcIn),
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
                        minVerticalPadding: 0,
                        horizontalTitleGap: 0,
                        leading: Container(
                          height: 45,
                          width: 45,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            // borderRadius: BorderRadius.circular(45),
                            image: DecorationImage(
                                image: AssetImage("Assets/Png/Grid-Photo9.jpg"),
                                fit: BoxFit.cover),
                          ),
                        ),
                        title: Padding(
                          padding: const EdgeInsets.only(left: 8.0),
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
                          padding: const EdgeInsets.only(left: 8.0),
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
          const SizedBox(height: 15),
          Row(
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
                              notifier.mainTextColor,
                              BlendMode
                                  .srcIn, // Use srcIn to apply the color effectively
                            ),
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
                            colorFilter: ColorFilter.mode(
                              notifier.mainTextColor,
                              BlendMode.srcIn,
                            ),
                          ),
                        ],
                      ),
              ),
            ],
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}

List<String> servicesListIcon = [
  "Assets/Png/icon01.png",
  "Assets/Png/icon02.png",
  "Assets/Png/icon03.png",
  "Assets/Png/icon04.png",
  "Assets/Png/icon05.png",
  "Assets/Png/icon06.png",
];

List<String> priceList = [
  "Regular hairstyle",
  "Regular haircut",
  "Regular hair coloring",
  "Regular eye makeup",
  "Regular shaving",
  "Regular hair wash",
];

// UI Constants for specialists
const List<String> specialistImage = [
  "Assets/Image/saloner-1.jpg",
  "Assets/Image/saloner-2.jpeg",
  "Assets/Image/saloner-3.jpg",
  "Assets/Image/saloner-4.jpg",
  "Assets/Image/saloner-5.jpg",
];

const List<String> specialistName = [
  "Mason William",
  "Liam James",
  "Grace Johnson",
  "Noah Alexander",
  "Olivia Marie",
];

const List<String> specialistJob = [
  "Hair Stylist",
  "Makeup Artist",
  "Nail Technician",
  "Spa Therapist",
  "Color Specialist",
];

const List<String> servicesList = [
  "Hairstyle",
  "Haircut",
  "Hair Coloring",
  "Eye Makeup",
  "Shaving",
  "Hair Wash",
];

const List<String> expertListImage = [
  "Assets/Image/Expert02.jpg",
  "Assets/Image/Expert04.jpg",
  "Assets/Image/Expert05.jpg",
  "Assets/Image/Expert03-removebg-preview.png",
];

const List<String> salonerNames = [
  "Mason William",
  "Liam James",
  "Grace Johnson",
  "Noah Alexander",
];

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

const List<String> socialIConsList = [
  "Assets/Svgs/01facebook.svg",
  "Assets/Svgs/01instagram.svg",
  "Assets/Svgs/01massanger.svg",
  "Assets/Svgs/01twitter.svg",
  "Assets/Svgs/01pintrest.svg",
];
