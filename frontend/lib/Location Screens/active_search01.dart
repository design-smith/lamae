import 'dart:async';

import 'package:blur/blur.dart';
import 'package:flutter/material.dart';
import 'package:flutter_pannable_rating_bar/flutter_pannable_rating_bar.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import 'package:salontreand/Home%20Screen/Salon%20Detail%20Pages/salon_detail_page.dart';
import 'package:salontreand/Variables/dark_light_color.dart';
import 'package:salontreand/bottomnavigationbar.dart';
import 'package:salontreand/services/api_service.dart';

import 'active_search02.dart';

class LocationMain extends StatefulWidget {
  const LocationMain({super.key});

  @override
  State<LocationMain> createState() => _LocationMainState();
}

class _LocationMainState extends State<LocationMain> {
  final Completer<GoogleMapController> _controller =
      Completer<GoogleMapController>();

  static const CameraPosition _kGooglePlex = CameraPosition(
    bearing: 21.238735936903716,
    target: LatLng(21.238766857632925, 72.88893130898481),
    tilt: 72.88903710154877,
    zoom: 14.1519,
  );

  late ColorProvider notifier;

  // Real data from database
  List<dynamic> _businesses = [];
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadBusinesses();
  }

  Future<void> _loadBusinesses() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final response = await ApiService.getBusinesses(limit: 10);
      setState(() {
        _businesses = List<dynamic>.from(response['businesses'] ?? []);
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = 'Failed to load businesses';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    notifier = Provider.of<ColorProvider>(context, listen: true);
    return SafeArea(
      child: Scaffold(
        backgroundColor: notifier.getBackgroundColor,
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(70),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(8, 5, 8, 8),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () {
                    setState(() {
                      Navigator.pushReplacement(context, MaterialPageRoute(
                        builder: (context) {
                          return const BottomBar();
                        },
                      ));
                    });
                  },
                  child: Container(
                    width: 45,
                    height: 45,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      border: Border.all(
                        width: 0.5,
                        color: notifier.borderColor,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: SvgPicture.asset(
                        "Assets/Svgs/arrow_left.svg",
                        colorFilter: ColorFilter.mode(
                          notifier.mainTextColor,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  "Nearest Solon",
                  style: GoogleFonts.manrope(
                    color: notifier.mainTextColor,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      Navigator.push(context, MaterialPageRoute(
                        builder: (context) {
                          return const ActiveSearch02();
                        },
                      ));
                    });
                  },
                  child: Container(
                    width: 45,
                    height: 45,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      border: Border.all(
                        width: 0.5,
                        color: notifier.borderColor,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: SvgPicture.asset(
                        "Assets/Svgs/Search.svg",
                        colorFilter: ColorFilter.mode(
                          notifier.mainTextColor,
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
        body: Stack(
          children: [
            GoogleMap(
              mapType: MapType.normal,
              initialCameraPosition: _kGooglePlex,
              onMapCreated: (GoogleMapController controller) {
                _controller.complete(controller);
              },
            ),
            Container(
              height: 220,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    notifier.getBackgroundColor,
                    notifier.getBackgroundColor,
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    blurStyle: BlurStyle.normal,
                    color: notifier.getBackgroundColor.withOpacity(0.99),
                    spreadRadius: 25,
                    blurRadius: 15,
                  )
                ],
              ),
              child: _isLoading
                  ? Center(
                      child: CircularProgressIndicator(
                          color: notifier.primaryColor),
                    )
                  : _error != null
                      ? Center(
                          child: Text(_error!,
                              style: GoogleFonts.manrope(
                                  color: notifier.mainTextColor)),
                        )
                      : _businesses.isEmpty
                          ? Center(
                              child: Text('No businesses found',
                                  style: GoogleFonts.manrope(
                                      color: notifier.descriptionText)),
                            )
                          : ListView.builder(
                              shrinkWrap: true,
                              scrollDirection: Axis.horizontal,
                              physics: const BouncingScrollPhysics(),
                              itemCount:
                                  _businesses.length > 4 ? 4 : _businesses.length,
                              itemBuilder: (context, index) {
                                return _showContainBox(_businesses[index], index);
                              },
                            ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _showContainBox(Map<String, dynamic> business, int index) {
    final businessName = business['business_name'] ?? 'Unknown';
    final businessAddress = business['business_address'] ?? 'No address';
    final businessImage = business['profile_image_url'];
    final rating = (business['overall_rating'] ?? 0.0).toDouble();
    const defaultImage = "Assets/Image/salon-10.jpg";

    return Padding(
      padding: const EdgeInsets.fromLTRB(6, 6, 6, 2),
      child: Stack(
        children: [
          GestureDetector(
            onTap: () {
              setState(() {
                Navigator.push(context, MaterialPageRoute(
                  builder: (context) {
                    return SalonDetailPage(
                      imagePath: businessImage ?? defaultImage,
                      salonName: businessName,
                      rating: rating,
                    );
                  },
                ));
              });
            },
            child: Container(
              width: 320,
              height: 210,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                color: notifier.borderColor,
                image: businessImage != null &&
                        businessImage.toString().startsWith('http')
                    ? DecorationImage(
                        image: NetworkImage(businessImage),
                        fit: BoxFit.cover,
                      )
                    : const DecorationImage(
                        image: AssetImage(defaultImage),
                        fit: BoxFit.cover,
                      ),
                border: Border.all(
                  color: notifier.borderColor,
                  width: 0.8,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.only(top: 115.0),
                child: Blur(
                  colorOpacity: .85,
                  blur: 8,
                  blurColor: notifier.getBackgroundColor.withOpacity(0.10),
                  overlay: Padding(
                    padding: const EdgeInsets.fromLTRB(10, 4, 10, 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                businessName.toUpperCase(),
                                style: GoogleFonts.manrope(
                                  color: notifier.mainTextColor,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 0.3,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(width: 5),
                            PannableRatingBar(
                              rate: rating,
                              onChanged: null,
                              spacing: 0,
                              minRating: 0.00,
                              maxRating: 5.00,
                              items: List.generate(
                                5,
                                (i) => RatingWidget(
                                  selectedColor: const Color(0xffFF8300),
                                  unSelectedColor: const Color(0xFFC0C0C0),
                                  child: SvgPicture.asset(
                                    "Assets/Svgs/star for ratting.svg",
                                    height: 15,
                                    width: 15,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 5),
                            Text(
                              rating.toStringAsFixed(1),
                              style: GoogleFonts.manrope(
                                color: notifier.mainTextColor,
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          businessAddress,
                          style: GoogleFonts.manrope(
                            color: notifier.mainTextColor,
                            fontSize: 15,
                            fontWeight: FontWeight.w300,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 6),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.watch_later_outlined,
                              size: 18,
                              color: notifier.mainTextColor,
                            ),
                            const SizedBox(width: 5),
                            Text(
                              "Nearby",
                              style: GoogleFonts.manrope(
                                color: notifier.mainTextColor,
                                fontSize: 15,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  borderRadius: const BorderRadius.only(
                    bottomRight: Radius.circular(24),
                    bottomLeft: Radius.circular(24),
                  ),
                  child: Container(
                    height: 30,
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.only(
                        bottomRight: Radius.circular(24),
                        bottomLeft: Radius.circular(24),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            left: 280,
            top: 15,
            child: SvgPicture.asset(
              "Assets/Svgs/heart-icon.svg",
              height: 25,
              width: 25,
            ),
          ),
        ],
      ),
    );
  }
}
