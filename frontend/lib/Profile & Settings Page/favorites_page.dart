import 'package:blur/blur.dart';
import 'package:flutter/material.dart';
import 'package:flutter_pannable_rating_bar/flutter_pannable_rating_bar.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../Variables/dark_light_color.dart';
import '../services/api_service.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  late ColorProvider notifier;
  int? selectedIndex;

  // Real data from database
  List<dynamic> _favorites = [];
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      // For now, we'll use businesses as favorites (you can create a dedicated favorites API)
      final response = await ApiService.getBusinesses(limit: 10);
      setState(() {
        _favorites = List<dynamic>.from(response['businesses'] ?? []);
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = 'Failed to load favorites';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    notifier = Provider.of<ColorProvider>(context, listen: true);
    return Scaffold(
      backgroundColor: notifier.getBackgroundColor,
      appBar: AppBar(
        backgroundColor: notifier.getBackgroundColor,
        elevation: 0,
        leadingWidth: 250,
        leading: Row(
          children: [
            const SizedBox(width: 5),
            GestureDetector(
              onTap: () {
                setState(() {
                  Navigator.pop(context);
                });
              },
              child: Padding(
                padding: const EdgeInsets.fromLTRB(5, 2, 0, 0),
                child: Container(
                  width: 45,
                  height: 45,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: notifier.borderColor,
                      width: 0.5,
                    ),
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      "Assets/Svgs/arrow_left.svg",
                      width: 25,
                      height: 25,
                      fit: BoxFit.cover,
                      colorFilter: ColorFilter.mode(
                        notifier.mainTextColor,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Text(
              "Favorite",
              style: GoogleFonts.manrope(
                color: notifier.mainTextColor,
                fontWeight: FontWeight.w700,
                fontSize: 18,
              ),
            ),
          ],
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
                          style:
                              GoogleFonts.manrope(color: notifier.mainTextColor)),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: _loadFavorites,
                        style: ElevatedButton.styleFrom(
                            backgroundColor: notifier.primaryColor),
                        child: Text('Retry',
                            style: GoogleFonts.manrope(color: Colors.black)),
                      ),
                    ],
                  ),
                )
              : _favorites.isEmpty
                  ? Center(
                      child: Text(
                        'No favorites yet',
                        style: GoogleFonts.manrope(
                            color: notifier.descriptionText, fontSize: 16),
                      ),
                    )
                  : Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SafeArea(
                        child: SizedBox(
                          child: ListView.builder(
                            physics: const BouncingScrollPhysics(),
                            scrollDirection: Axis.vertical,
                            shrinkWrap: true,
                            itemCount: _favorites.length,
                            itemBuilder: (context, index) {
                              return _showContainBox(_favorites[index], index);
                            },
                          ),
                        ),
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
      padding: const EdgeInsets.fromLTRB(0, 5, 0, 5),
      child: Stack(
        children: [
          Container(
            width: double.maxFinite,
            height: 240,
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
                width: 0.3,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.only(top: 145),
              child: Blur(
                colorOpacity: .85,
                blur: 8,
                blurColor: notifier.getBackgroundColor.withOpacity(0.10),
                overlay: Padding(
                  padding: const EdgeInsets.fromLTRB(10, 4, 10, 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              businessName,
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
                      const Spacer(),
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
                      const SizedBox(height: 5),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.watch_later_outlined,
                            size: 18,
                            color: notifier.mainTextColor.withOpacity(0.80),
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
                      const SizedBox(height: 5),
                    ],
                  ),
                ),
                borderRadius: const BorderRadius.only(
                  bottomRight: Radius.circular(25),
                  bottomLeft: Radius.circular(25),
                ),
                child: Container(
                  height: 30,
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.only(
                      bottomRight: Radius.circular(25),
                      bottomLeft: Radius.circular(25),
                    ),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            right: 15,
            top: 15,
            child: SvgPicture.asset(
              "Assets/Svgs/heart.svg",
              colorFilter: const ColorFilter.mode(Colors.red, BlendMode.srcIn),
              clipBehavior: Clip.antiAliasWithSaveLayer,
              height: 25,
              width: 25,
            ),
          ),
        ],
      ),
    );
  }
}
