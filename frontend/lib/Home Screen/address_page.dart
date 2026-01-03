import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import 'package:salontreand/Variables/dark_light_color.dart';

// UI Constants - Address labels (not from database)
const List<String> _labelAddress = [
  "Home",
  "Office",
  "Friend's home",
  "Wife's home",
  "Nearby Shop",
];

class MainAddress extends StatefulWidget {
  const MainAddress({super.key});

  @override
  State<MainAddress> createState() => _MainAddressState();
}

class _MainAddressState extends State<MainAddress> {
  late ColorProvider notifier;
  final Completer<GoogleMapController> _controller =
      Completer<GoogleMapController>();

  static const CameraPosition _kGooglePlex = CameraPosition(
    bearing: 21.2415198190998,
    target: LatLng(21.2415198190998, 72.88051123210802),
    tilt: 72.88051123210802,
    zoom: 15.0000,
  );

  @override
  Widget build(BuildContext context) {
    notifier = Provider.of<ColorProvider>(context, listen: true);
    return Scaffold(
      body: Stack(
        children: [
          GoogleMap(
            mapType: MapType.normal,
            initialCameraPosition: _kGooglePlex,
            onMapCreated: (GoogleMapController controller) {
              _controller.complete(controller);
            },
          ),
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(8, 5, 0, 0),
                    child: Container(
                      width: 45,
                      height: 45,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        color: Colors.transparent,
                        border: Border.all(
                          width: 0.70,
                          color: notifier.descriptionText,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: SvgPicture.asset(
                          "Assets/Svgs/arrow_left.svg",
                          colorFilter: const ColorFilter.mode(
                            Colors.black,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Center(
                  child: Image.asset(
                    "Assets/Png/Location Point.png",
                    height: 150,
                    width: 150,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ),
          ),
        ],
      ),
      bottomSheet: Container(
        height: MediaQuery.of(context).size.height * 0.20,
        decoration: BoxDecoration(
          color: notifier.getBackgroundColor,
          borderRadius: const BorderRadius.only(
            topRight: Radius.circular(35),
            topLeft: Radius.circular(35),
          ),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Container(
                width: 25,
                height: 4,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(6),
                  color: notifier.borderColor,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 10, 14, 0),
              child: ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Container(
                  width: 45,
                  height: 45,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),
                    border: Border.all(
                      color: notifier.borderColor,
                      width: 1,
                    ),
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      "Assets/Svgs/location-01.svg",
                      colorFilter: ColorFilter.mode(
                          notifier.mainTextColor, BlendMode.srcIn),
                      height: 23,
                      width: 23,
                    ),
                  ),
                ),
                title: Text(
                  "Location",
                  style: GoogleFonts.manrope(
                    color: notifier.mainTextColor,
                    fontWeight: FontWeight.w700,
                    fontSize: 18,
                  ),
                ),
                subtitle: Text(
                  "412 Ambika Pinnacle, Mota-Varachha, Surat, Gujarat ",
                  style: GoogleFonts.manrope(
                    color: notifier.descriptionText,
                    fontWeight: FontWeight.w400,
                    fontSize: 15,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(
                  left: 14, right: 14, top: 10, bottom: 10),
              child: Container(
                width: double.maxFinite,
                height: 0.5,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(6),
                  color: notifier.borderColor,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: GestureDetector(
                onTap: () {
                  setState(
                    () {
                      showModalBottomSheet(
                        backgroundColor: notifier.getBackgroundColor,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.only(
                            topRight: Radius.circular(35),
                            topLeft: Radius.circular(35),
                          ),
                        ),
                        context: context,
                        builder: (context) {
                          return showDialoge();
                        },
                      );
                    },
                  );
                },
                child: Container(
                  width: double.maxFinite,
                  height: 56,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    color: notifier.primaryColor,
                  ),
                  child: Center(
                    child: Text(
                      "Confirm and add details",
                      style: GoogleFonts.manrope(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget showDialoge() {
    return StatefulBuilder(
      builder: (context, setState) {
        int selectedIndex = -1;
        return Container(
          height: MediaQuery.of(context).size.height * 0.62,
          decoration: BoxDecoration(
            color: notifier.getBackgroundColor,
            borderRadius: const BorderRadius.only(
              topRight: Radius.circular(35),
              topLeft: Radius.circular(35),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 5),
                  child: Center(
                    child: Container(
                      width: 30,
                      height: 4,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                        color: notifier.borderColor,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.only(left: 4, right: 4),
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 4.0),
                        child: Text(
                          "Address details",
                          style: GoogleFonts.manrope(
                            fontWeight: FontWeight.w700,
                            fontSize: 18,
                            color: notifier.mainTextColor,
                          ),
                        ),
                      ),
                      const Spacer(),
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Icon(
                          Icons.close,
                          color: notifier.mainTextColor,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 15),
                Container(
                  width: double.maxFinite,
                  height: 0.5,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    color: notifier.borderColor,
                  ),
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Container(
                    height: 60,
                    width: double.maxFinite,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(
                        color: notifier.borderColor,
                        width: 0.5,
                      ),
                    ),
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 4.0),
                        child: TextField(
                          style: GoogleFonts.manrope(
                            color: notifier.mainTextColor,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            prefixIcon: Padding(
                              padding:
                                  const EdgeInsets.only(left: 20, right: 10),
                              child: SvgPicture.asset(
                                "Assets/Svgs/location-01.svg",
                                colorFilter: ColorFilter.mode(
                                  notifier.mainTextColor,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                            hintText: "Complete address",
                            hintStyle: GoogleFonts.manrope(
                              fontWeight: FontWeight.w300,
                              color: notifier.descriptionText,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  child: Container(
                    height: 60,
                    width: double.maxFinite,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(
                        color: notifier.borderColor,
                        width: 0.5,
                      ),
                    ),
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 4.0),
                        child: TextField(
                          style: GoogleFonts.manrope(
                            color: notifier.mainTextColor,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            prefixIcon: Padding(
                              padding:
                                  const EdgeInsets.only(left: 20, right: 10),
                              child: SvgPicture.asset(
                                "Assets/Svgs/location-01.svg",
                                colorFilter: ColorFilter.mode(
                                  notifier.mainTextColor,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                            hintText: "Nearby landmark",
                            hintStyle: GoogleFonts.manrope(
                              fontWeight: FontWeight.w300,
                              color: notifier.descriptionText,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 25),
                Padding(
                  padding: const EdgeInsets.only(left: 4.0),
                  child: Text(
                    "Address label",
                    style: GoogleFonts.manrope(
                      fontSize: 16,
                      color: notifier.mainTextColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                StatefulBuilder(
                  builder: (context, setState) {
                    return SizedBox(
                      height: 45,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        shrinkWrap: true,
                        itemCount: _labelAddress.length,
                        itemBuilder: (context, index) {
                          bool isSelected = selectedIndex == index;
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 3),
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedIndex = index;
                                });
                              },
                              child: Container(
                                height: 35,
                                width: MediaQuery.of(context).size.width * 0.22,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  border: Border.all(
                                    width: 0.5,
                                    color: notifier.borderColor,
                                  ),
                                  color: selectedIndex == index
                                      ? notifier.isDark
                                          ? const Color(0xfff8f8f8)
                                              .withOpacity(0.20)
                                          : Colors.black
                                      : Colors.transparent,
                                ),
                                child: Center(
                                  child: Text(
                                    _labelAddress[index],
                                    style: GoogleFonts.manrope(
                                      color: isSelected
                                          ? Colors.white
                                          : notifier.descriptionText,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
                const SizedBox(height: 30),
                const Spacer(),
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Container(
                    width: double.maxFinite,
                    height: 56,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      color: notifier.primaryColor,
                    ),
                    child: Center(
                      child: Text(
                        "Confirm and add details",
                        style: GoogleFonts.manrope(
                          color: Colors.black,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        );
      },
    );
  }
}
