import 'package:flutter/material.dart';
import 'package:flutter_pannable_rating_bar/flutter_pannable_rating_bar.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../Variables/dark_light_color.dart';
import '../services/api_service.dart';
import 'Salon Detail Pages/salon_detail_page.dart';

class ActiveSearch extends StatefulWidget {
  const ActiveSearch({super.key, required String searchText});

  @override
  State<ActiveSearch> createState() => _ActiveSearchState();
}

class _ActiveSearchState extends State<ActiveSearch> {
  late ColorProvider notifier;
  var selectedIndex = 1;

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
      final response = await ApiService.getBusinesses(limit: 20);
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
                      colorFilter: ColorFilter.mode(
                        notifier.mainTextColor,
                        BlendMode.srcIn,
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                selectedIndex == 0
                    ? Expanded(
                        child: Container(
                          height: 55,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                            border: Border.all(
                              width: 0.5,
                              color: notifier.borderColor,
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(2.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const SizedBox(width: 5),
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.60,
                                  height: 30,
                                  child: SvgPicture.asset(
                                    "Assets/Svgs/voice-recording.svg",
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      selectedIndex = 1;
                                    });
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.all(3.0),
                                    child: Container(
                                      width: 45,
                                      height: 45,
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                            strokeAlign: 1,
                                            width: 4,
                                            style: BorderStyle.solid,
                                            color: const Color(0xffb3ff78)
                                                .withOpacity(.68)),
                                        shape: BoxShape.circle,
                                        color: notifier.primaryColor,
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Center(
                                          child: SvgPicture.asset(
                                            "Assets/Svgs/Microphone.svg",
                                            height: 25,
                                            width: 25,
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
                              ],
                            ),
                          ),
                        ),
                      )
                    : Expanded(
                        child: Container(
                          height: 55,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                            border: Border.all(
                              width: 0.5,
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
                                        notifier.mainTextColor,
                                        BlendMode.srcIn,
                                      ),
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
                                      setState(() {
                                        selectedIndex = 0;
                                      });
                                    },
                                    child: Container(
                                      width: 50,
                                      height: 50,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: selectedIndex == 0
                                            ? Colors.green
                                            : notifier.isDark
                                                ? const Color(0xfff8f8f8)
                                                    .withOpacity(0.20)
                                                : Colors.black,
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Center(
                                          child: SvgPicture.asset(
                                            "Assets/Svgs/Microphone.svg",
                                            height: 25,
                                            width: 25,
                                            colorFilter: const ColorFilter.mode(
                                              Colors.white,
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
      body: _isLoading
          ? Center(
              child: CircularProgressIndicator(color: notifier.primaryColor),
            )
          : _error != null
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(_error!,
                          style: GoogleFonts.manrope(
                              color: notifier.mainTextColor)),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: _loadBusinesses,
                        style: ElevatedButton.styleFrom(
                            backgroundColor: notifier.primaryColor),
                        child: Text('Retry',
                            style: GoogleFonts.manrope(color: Colors.black)),
                      ),
                    ],
                  ),
                )
              : Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 6.0, bottom: 10),
                          child: Row(
                            children: [
                              Text(
                                "Result found",
                                style: GoogleFonts.manrope(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 16,
                                  color: notifier.descriptionText,
                                ),
                              ),
                              const SizedBox(width: 5),
                              Text(
                                "(${_businesses.length})",
                                style: GoogleFonts.manrope(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 16,
                                  color: notifier.mainTextColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                        _businesses.isEmpty
                            ? Center(
                                child: Padding(
                                  padding: const EdgeInsets.all(40.0),
                                  child: Text(
                                    'No businesses found',
                                    style: GoogleFonts.manrope(
                                        color: notifier.descriptionText),
                                  ),
                                ),
                              )
                            : SizedBox(
                                child: ListView.builder(
                                  physics: const NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  itemCount: _businesses.length,
                                  itemBuilder: (context, index) {
                                    return _buildBusinessCard(
                                        _businesses[index], index);
                                  },
                                ),
                              ),
                      ],
                    ),
                  ),
                ),
    );
  }

  Widget _buildBusinessCard(Map<String, dynamic> business, int index) {
    final businessName = business['business_name'] ?? 'Unknown';
    final businessAddress = business['business_address'] ?? 'No address';
    final businessImage = business['profile_image_url'];
    final rating = (business['overall_rating'] ?? 0.0).toDouble();
    const defaultImage = "Assets/Image/salon-10.jpg";

    return Padding(
      padding: const EdgeInsets.all(2.0),
      child: GestureDetector(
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
        child: Row(
          children: [
            Container(
              width: MediaQuery.of(context).size.width * 0.35,
              height: MediaQuery.of(context).size.height * 0.13,
              decoration: BoxDecoration(
                color: notifier.borderColor,
                borderRadius: BorderRadius.circular(15),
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
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(6.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Row(
                    children: [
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
                            unSelectedColor: const Color(0xffC0C0C0),
                            child: SvgPicture.asset(
                              "Assets/Svgs/star for ratting.svg",
                              height: 14,
                              width: 14,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 5),
                      Text(
                        rating.toStringAsFixed(1),
                        style: GoogleFonts.manrope(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          color: notifier.mainTextColor,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Text(
                    businessName,
                    style: GoogleFonts.manrope(
                      color: notifier.mainTextColor,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 5),
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.50,
                    child: Text(
                      businessAddress,
                      style: GoogleFonts.manrope(
                        color: notifier.descriptionText,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 25,
                    width: MediaQuery.of(context).size.width * 0.56,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(
                          child: Text(
                            " 🕒 Nearby",
                            style: GoogleFonts.manrope(
                              color: notifier.descriptionText,
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: notifier.isDark
                                ? const Color(0xfff8f8f8).withOpacity(0.20)
                                : Colors.black,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(15, 2, 15, 2),
                            child: Center(
                              child: Text(
                                "Book",
                                style: GoogleFonts.manrope(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 14,
                                ),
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
          ],
        ),
      ),
    );
  }
}
