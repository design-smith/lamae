import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import 'package:salontreand/Variables/dark_light_color.dart';
import 'package:salontreand/bottomnavigationbar.dart';
import 'package:salontreand/services/api_service.dart';

class ActiveSearch02 extends StatefulWidget {
  const ActiveSearch02({super.key});

  @override
  State<ActiveSearch02> createState() => _ActiveSearch02State();
}

class _ActiveSearch02State extends State<ActiveSearch02> {
  late ColorProvider notifier;
  int selectedIndex = 1;
  var selectIndex = 0;
  double _value = 50.0;
  bool _isManChecked = false;
  bool _isWomenChecked = false;
  bool _isOtherChecked = false;

  // Real data from database
  List<dynamic> _categories = [];
  bool _isLoading = true;
  String? _error;

  final Completer<GoogleMapController> _controller =
      Completer<GoogleMapController>();

  static const CameraPosition _kGooglePlex = CameraPosition(
    bearing: 21.238735936903716,
    target: LatLng(21.238766857632925, 72.88893130898481),
    tilt: 72.88903710154877,
    zoom: 14.1519,
  );

  List<String> ratingList = [
    "5.0 - 4.0",
    "4.0 - 3.0",
    "3.0 - 2.0",
  ];

  @override
  void initState() {
    super.initState();
    _loadCategories();
  }

  Future<void> _loadCategories() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final response = await ApiService.getServiceCategories();
      setState(() {
        _categories = List<dynamic>.from(response['categories'] ?? []);
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = 'Failed to load categories';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    notifier = Provider.of<ColorProvider>(context, listen: true);
    return Scaffold(
      backgroundColor: notifier.getBackgroundColor,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(80),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                const SizedBox(width: 4),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      Navigator.pop(context);
                    });
                  },
                  child: SizedBox(
                    width: 25,
                    height: 25,
                    child: SvgPicture.asset(
                      "Assets/Svgs/arrow_left.svg",
                      fit: BoxFit.cover,
                      colorFilter: ColorFilter.mode(
                          notifier.mainTextColor, BlendMode.srcIn),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Container(
                    height: 55,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      border: Border.all(
                        width: 0.70,
                        color: notifier.borderColor,
                      ),
                    ),
                    child: Center(
                      child: TextField(
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 16.5),
                          border: InputBorder.none,
                          prefixIcon: SizedBox(
                            width: 50,
                            height: 50,
                            child: Center(
                              child: SvgPicture.asset(
                                "Assets/Svgs/Search.svg",
                                height: 25,
                                width: 25,
                                colorFilter: ColorFilter.mode(
                                    notifier.mainTextColor, BlendMode.srcIn),
                              ),
                            ),
                          ),
                          hintText: "Search",
                          hintStyle: GoogleFonts.manrope(
                            color: notifier.descriptionText,
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                          ),
                          suffixIcon: Padding(
                            padding: const EdgeInsets.all(3.0),
                            child: GestureDetector(
                              onTap: () {
                                showModalBottomSheet(
                                  enableDrag: true,
                                  isDismissible: true,
                                  constraints: BoxConstraints.loose(
                                    Size.fromHeight(
                                      MediaQuery.of(context).size.height * 0.70,
                                    ),
                                  ),
                                  isScrollControlled: true,
                                  shape: const OutlineInputBorder(
                                    borderSide: BorderSide.none,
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
                                        return _filterShowModel();
                                      },
                                    );
                                  },
                                );
                              },
                              child: Container(
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.grey.shade200.withOpacity(0.70),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Center(
                                    child: SvgPicture.asset(
                                      "Assets/Svgs/Filter-menu.svg",
                                      height: 20,
                                      width: 20,
                                      colorFilter: const ColorFilter.mode(
                                        Colors.black,
                                        BlendMode.srcIn,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: Stack(
        children: [
          GoogleMap(
            mapType: MapType.normal,
            initialCameraPosition: _kGooglePlex,
            onMapCreated: (GoogleMapController controller) {
              _controller.complete(controller);
            },
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 2, 8, 8),
            child: Container(
              padding: const EdgeInsets.all(8),
              height: 160,
              width: double.maxFinite,
              decoration: BoxDecoration(
                color: notifier.getBackgroundColor,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                children: [
                  ListTile(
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
                          "Assets/Svgs/Location-Bold.svg",
                          colorFilter: ColorFilter.mode(
                              notifier.mainTextColor, BlendMode.srcIn),
                          height: 25,
                          width: 25,
                        ),
                      ),
                    ),
                    title: Text(
                      "Your location",
                      style: GoogleFonts.manrope(
                        color: notifier.mainTextColor,
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
                    subtitle: Text(
                      "412 Ambika Pinnacle,Mota Varachha,Surat,Gujarat ",
                      style: GoogleFonts.manrope(
                        color: notifier.descriptionText,
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: notifier.primaryColor,
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          "Assets/Svgs/Direction-Icon.svg",
                          height: 25,
                          width: 25,
                        ),
                      ),
                    ),
                  ),
                  ListTile(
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
                        image: const DecorationImage(
                            image: AssetImage("Assets/Image/salon-4.jpg"),
                            fit: BoxFit.cover),
                      ),
                    ),
                    title: Text(
                      "Lotus Salon",
                      style: GoogleFonts.manrope(
                        color: notifier.mainTextColor,
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
                    subtitle: Text(
                      "1901 Thornridge Cir. Shiloh, Hawaii 81063",
                      style: GoogleFonts.manrope(
                        color: notifier.descriptionText,
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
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

  Widget _filterShowModel() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(10, 8, 10, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.all(6.0),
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
              "Filter",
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
                )),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(2, 2, 2, 15),
            child: Container(
              color: notifier.descriptionText,
              width: double.maxFinite,
              height: 1,
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  Text(
                    "Services",
                    style: GoogleFonts.manrope(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: notifier.mainTextColor,
                    ),
                  ),
                  StatefulBuilder(
                    builder: (context, setState) {
                      return Padding(
                        padding: const EdgeInsets.only(left: 0),
                        child: SizedBox(
                          height: 120,
                          child: _categories.isEmpty
                              ? Center(
                                  child: Text(
                                    'No categories',
                                    style: GoogleFonts.manrope(
                                        color: notifier.descriptionText),
                                  ),
                                )
                              : ListView.builder(
                                  physics: const BouncingScrollPhysics(),
                                  scrollDirection: Axis.horizontal,
                                  itemCount: _categories.length,
                                  itemBuilder: (context, index) {
                                    final category = _categories[index];
                                    return GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          selectedIndex = index;
                                        });
                                      },
                                      child: Container(
                                        width: 70,
                                        margin: const EdgeInsets.symmetric(
                                            horizontal: 8),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Container(
                                              height: 60,
                                              width: 60,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: selectedIndex == index
                                                    ? notifier.primaryColor
                                                    : Colors.transparent,
                                                border: Border.all(
                                                  width: 0.5,
                                                  color: selectedIndex == index
                                                      ? Colors.transparent
                                                      : notifier
                                                          .descriptionText,
                                                ),
                                              ),
                                              child: Center(
                                                child: Icon(
                                                  Icons.spa,
                                                  size: 25,
                                                  color: selectedIndex == index
                                                      ? Colors.black
                                                      : notifier.mainTextColor,
                                                ),
                                              ),
                                            ),
                                            const SizedBox(height: 8),
                                            Center(
                                              child: Text(
                                                category['name'] ?? '',
                                                style: GoogleFonts.manrope(
                                                    fontSize: 14,
                                                    fontWeight:
                                                        selectedIndex == index
                                                            ? FontWeight.w700
                                                            : FontWeight.w300,
                                                    color: selectedIndex ==
                                                            index
                                                        ? notifier.mainTextColor
                                                        : notifier
                                                            .descriptionText),
                                                textAlign: TextAlign.center,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 5),
                  Text(
                    "Ratings",
                    style: GoogleFonts.manrope(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: notifier.mainTextColor,
                    ),
                  ),
                  StatefulBuilder(
                    builder: (context, setState) {
                      return SizedBox(
                        height: 65,
                        child: ListView.builder(
                          physics: const BouncingScrollPhysics(),
                          scrollDirection: Axis.horizontal,
                          itemCount: ratingList.length,
                          itemBuilder: (context, index) {
                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedIndex = index;
                                });
                              },
                              child: Container(
                                width: 100,
                                margin:
                                    const EdgeInsets.symmetric(horizontal: 8),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Container(
                                      height: 40,
                                      decoration: BoxDecoration(
                                        color: selectedIndex == index
                                            ? notifier.primaryColor
                                            : Colors.transparent,
                                        borderRadius: BorderRadius.circular(40),
                                        border: Border.all(
                                          width: 0.5,
                                          color: selectedIndex == index
                                              ? Colors.transparent
                                              : notifier.descriptionText,
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          SvgPicture.asset(
                                            "Assets/Svgs/star for ratting.svg",
                                            colorFilter: ColorFilter.mode(
                                              selectedIndex == index
                                                  ? Colors.black
                                                  : notifier.mainTextColor,
                                              BlendMode.srcIn,
                                            ),
                                            width: 17,
                                            height: 17,
                                          ),
                                          const SizedBox(width: 5),
                                          Text(
                                            ratingList[index],
                                            style: GoogleFonts.manrope(
                                              color: selectedIndex == index
                                                  ? Colors.black
                                                  : notifier.descriptionText,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 15,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
                  StatefulBuilder(
                    builder: (context, setState) {
                      return Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.fromLTRB(2, 4, 2, 4),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Distance",
                                  style: GoogleFonts.manrope(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                    color: notifier.mainTextColor,
                                  ),
                                ),
                                Text(
                                  "${_value.toInt()} Km",
                                  style: GoogleFonts.manrope(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color: notifier.mainTextColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 5),
                          Slider(
                            min: 0.0,
                            max: 100.0,
                            activeColor: notifier.primaryColor,
                            inactiveColor: notifier.descriptionText,
                            label: "date",
                            value: _value,
                            onChanged: (value) {
                              setState(() {
                                _value = value;
                              });
                            },
                          ),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(2, 10, 2, 10),
                            child: Row(
                              children: [
                                Text(
                                  "Gender",
                                  style: GoogleFonts.manrope(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                    color: notifier.mainTextColor,
                                  ),
                                ),
                                const Spacer(),
                                SizedBox(
                                  child: Row(
                                    children: [
                                      Checkbox(
                                        activeColor: notifier.primaryColor,
                                        side: BorderSide(
                                            color: _isManChecked
                                                ? notifier.mainTextColor
                                                : notifier.borderColor,
                                            width: 1.5),
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(4)),
                                        splashRadius: 10,
                                        value: _isManChecked,
                                        onChanged: (bool? value) {
                                          setState(() {
                                            _isManChecked = value!;
                                            if (_isManChecked) {
                                              _isOtherChecked = false;
                                            }
                                          });
                                        },
                                      ),
                                      Text(
                                        "Man",
                                        style: GoogleFonts.manrope(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w700,
                                          color: _isManChecked
                                              ? notifier.mainTextColor
                                              : notifier.borderColor,
                                        ),
                                      ),
                                      Checkbox(
                                        activeColor: notifier.primaryColor,
                                        side: BorderSide(
                                            color: _isManChecked
                                                ? notifier.mainTextColor
                                                : notifier.borderColor,
                                            width: 1.5),
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(4)),
                                        value: _isWomenChecked,
                                        onChanged: (bool? value) {
                                          setState(() {
                                            _isWomenChecked = value!;
                                            if (_isWomenChecked) {
                                              _isOtherChecked = false;
                                            }
                                          });
                                        },
                                      ),
                                      Text(
                                        "Women",
                                        style: GoogleFonts.manrope(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w700,
                                          color: _isWomenChecked
                                              ? notifier.mainTextColor
                                              : notifier.borderColor,
                                        ),
                                      ),
                                      Checkbox(
                                        activeColor: notifier.primaryColor,
                                        side: BorderSide(
                                            color: _isManChecked
                                                ? notifier.mainTextColor
                                                : notifier.borderColor,
                                            width: 1.5),
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(4)),
                                        value: _isOtherChecked,
                                        onChanged: (bool? value) {
                                          setState(() {
                                            _isOtherChecked = value!;
                                            if (_isOtherChecked) {
                                              _isManChecked = false;
                                              _isWomenChecked = false;
                                            }
                                          });
                                        },
                                      ),
                                      Text(
                                        "Other",
                                        style: GoogleFonts.manrope(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w700,
                                          color: _isOtherChecked
                                              ? notifier.mainTextColor
                                              : notifier.borderColor,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              setState(() {
                Navigator.pop(context);
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return const BottomBar();
                    },
                  ),
                );
              });
            },
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                width: double.maxFinite,
                height: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  color: notifier.primaryColor,
                ),
                child: Center(
                  child: Text(
                    "Done",
                    style: GoogleFonts.manrope(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
