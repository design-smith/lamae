import 'dart:async';
import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_pannable_rating_bar/flutter_pannable_rating_bar.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:salontreand/Home%20Screen/Salon%20Detail%20Pages/salon_detail_page.dart';
import 'package:salontreand/Home%20Screen/Salon%20Detail%20Pages/specialist_detail_page.dart';
import 'package:salontreand/Home%20Screen/search_page.dart';
import 'package:salontreand/Massage_Page/message_galary_page.dart';
import 'package:salontreand/Profile%20&%20Settings%20Page/notification_screen.dart';
import 'package:salontreand/Variables/dark_light_color.dart';
import 'package:salontreand/services/api_service.dart';
import 'package:url_launcher/url_launcher.dart';

import 'address_page.dart';

// UI Constants - These are asset icons, not data from database
const List<String> _assetSvgIconsForPhotos = [
  "Assets/Svgs/assetIcon01.svg",
  "Assets/Svgs/assetIcon02.svg",
  "Assets/Svgs/google_photo_icon.svg",
  "Assets/Svgs/snapchat_icon.svg",
];
const List<String> _assetNamesForPhotos = [
  "Camera",
  "Gallery",
  "Google photo",
  "Snapchat",
];
const List<Color> _assetContainerColorForPhotos = [
  Color(0XFFFF9B9B),
  Color(0XFFB3FF78),
  Color(0XFFF0B2FF),
  Color(0XFFFFF7B2),
];

class HomeScreen01 extends StatefulWidget {
  const HomeScreen01({super.key});

  @override
  State<HomeScreen01> createState() => _HomeScreen01State();
}

class _HomeScreen01State extends State<HomeScreen01> {
  late ColorProvider notifier;
  int selectedIndex = 1;
  var selectIndex = 0;
  bool viewAll = false;

  // Real data from database
  List<dynamic> _businesses = [];
  List<dynamic> _categories = [];
  String _userFirstName = '';
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _currentPage);
    _loadHomeData();

    Timer.periodic(const Duration(milliseconds: 100), (timer) {
      if (_percent < 1.0) {
        setState(() {
          _percent = (_percent + 0.01).clamp(0.1, 1.0); // Clamp to [0.0, 1.0]
        });
      } else {
        timer.cancel();
      }
    });
  }

  Future<void> _loadHomeData() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      // Load businesses, categories, and user data in parallel
      final results = await Future.wait([
        ApiService.getBusinesses(limit: viewAll ? 20 : 10),
        ApiService.getServiceCategories(),
        _getCurrentUserName(),
      ]);

      final businessesData = results[0] as Map<String, dynamic>;
      final categoriesData = results[1] as Map<String, dynamic>;
      final userName = results[2] as String;

      setState(() {
        _businesses = List<dynamic>.from(businessesData['businesses'] ?? []);
        _categories = List<dynamic>.from(categoriesData['categories'] ?? []);
        _userFirstName = userName;
        _isLoading = false;
        _error = null;
      });
    } catch (e, stackTrace) {
      //debugPrint('Error loading home data: $e');
      // Only set error if it's an actual error, not just empty data
      // Empty data is handled gracefully in the UI
      setState(() {
        _isLoading = false;
        // Only show error if we have a network/server error
        // Empty arrays are not errors
        if (e.toString().contains('Exception') || e.toString().contains('Error')) {
          _error = 'Unable to load data. Please check your connection.';
        } else {
          _error = null; // Empty data is not an error
        }
      });
    }
  }

  Future<String> _getCurrentUserName() async {
    try {
      final response = await ApiService.getCurrentUser();
      // API returns user data directly (not wrapped in 'user' key)
      return response['first_name'] ?? '';
    } catch (e) {
      return '';
    }
  }

  void openGooglePhotos(BuildContext context) async {
    const googlePhotosUrl = 'https://photos.app.goo.gl/HUvArWzt6jRUvGe38';

    final Uri googlePhotosUri = Uri.parse(googlePhotosUrl);

    if (await canLaunchUrl(googlePhotosUri)) {
      await launchUrl(googlePhotosUri);
    } else {
      const webUrl = 'https://photos.google.com/';
      final Uri webUri = Uri.parse(webUrl);
      await launchUrl(webUri);
    }
    Navigator.pop(context..debugDoingBuild);
  }


  XFile? selectedImage;
  ImagePicker picker = ImagePicker();

  Future pickedImage(ImageSource sources) async {
    try {
      final picked = await picker.pickImage(source: sources);
      setState(() {
        if (picked != null) {
          selectedImage = picked;
        } else {
          //debugPrint("did not pick an image!!");
        }
      });
    } catch (e) {
      //debugPrint("======================= ${e.toString()}");
    }
  }

  double _percent = 0.0;

  int _currentPage = 0;
  late PageController _pageController;

  final List<String> walkThroughImages = [
    "Assets/Png/Banner.png",
    "Assets/Png/Offer Banner (1).png",
  ];

  void _handlePageChanged(int page) {
    setState(() {
      _currentPage = page;
    });
  }

  @override
  Widget build(BuildContext context) {
    notifier = Provider.of(context, listen: true);
    return Scaffold(
      backgroundColor: notifier.getBackgroundColor,
      appBar: viewAll == false
          ? PreferredSize(
              preferredSize: const Size.fromHeight(230),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(2, 2, 2, 0),
                child: Container(
                  width: double.maxFinite,
                  height: 220,
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30),
                    ),
                    color: notifier.isDark
                        ? const Color(0xfff8f8f8).withOpacity(0.08)
                        : const Color(0xfff8f8f8),
                  ),
                  child: SafeArea(
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        setState(
                                          () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) {
                                                  return const NotificationScreen();
                                                },
                                              ),
                                            );
                                          },
                                        );
                                      },
                                      child: Container(
                                        height: 40,
                                        width: 40,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: notifier.borderColor,
                                            width: 0.5,
                                          ),
                                        ),
                                        padding: const EdgeInsets.all(10),
                                        child: SvgPicture.asset(
                                          "Assets/Svgs/notification-icons.svg",
                                          colorFilter: ColorFilter.mode(
                                            notifier.mainTextColor,
                                            BlendMode.srcIn,
                                          ),
                                        ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
                          child: Row(
                            children: [
                              Text(
                                "Hi,",
                                style: GoogleFonts.manrope(
                                  color: notifier.mainTextColor,
                                  fontSize: 30,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(
                                _userFirstName.isNotEmpty ? " $_userFirstName" : "",
                                style: GoogleFonts.manrope(
                                  color: notifier.mainTextColor,
                                  fontSize: 30,
                                  fontWeight: FontWeight.w400,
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
            )
          : PreferredSize(
              preferredSize: const Size.fromHeight(1),
              child: Container(
                color: Colors.transparent,
              ),
            ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            viewAll == false
                ? SizedBox(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
                          child: Text(
                            "Services",
                            style: GoogleFonts.manrope(
                              color: notifier.mainTextColor,
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        categoryListview(),
                        const SizedBox(height: 15),
                        Padding(
                          padding: const EdgeInsets.only(left: 10, right: 10),
                          child: Stack(
                            alignment: Alignment.bottomCenter,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                height:
                                    MediaQuery.of(context).size.height * 0.25,
                                width: double.infinity,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(20),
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
                                padding: const EdgeInsets.only(bottom: 10.0),
                                child: _buildPageIndicator(),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 15, 20, 10),
                          child: Text(
                            "Top Specialist",
                            style: GoogleFonts.manrope(
                              color: notifier.mainTextColor,
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 275,
                          child: _businesses.isEmpty
                              ? Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.person_outline,
                                        size: 48,
                                        color: notifier.descriptionText.withOpacity(0.5),
                                      ),
                                      const SizedBox(height: 12),
                                      Text(
                                        'No specialists available',
                                        style: GoogleFonts.manrope(
                                          color: notifier.descriptionText,
                                          fontSize: 14,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  itemCount: _businesses.length > 5 ? 5 : _businesses.length,
                                  padding: const EdgeInsets.only(left: 10, right: 10),
                                  itemBuilder: (context, index) {
                                    return topSpecialistListview(_businesses[index], index);
                                  },
                                ),
                        ),
                      ],
                    ),
                  )
                : const Text(""),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 5, 20, 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Nearest solon",
                    style: GoogleFonts.manrope(
                      color: notifier.mainTextColor,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        viewAll = !viewAll;
                      });
                      // Reload data when toggling view all
                      _loadHomeData();
                    },
                    child: viewAll == true
                        ? Text(
                            "View less",
                            style: GoogleFonts.manrope(
                              color: notifier.descriptionText,
                              fontSize: 18,
                              fontWeight: FontWeight.w400,
                            ),
                          )
                        : Text(
                            "View all",
                            style: GoogleFonts.manrope(
                              color: notifier.descriptionText,
                              fontSize: 18,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                  ),
                ],
              ),
            ),
            _isLoading
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: CircularProgressIndicator(
                        color: notifier.primaryColor,
                      ),
                    ),
                  )
                : _error != null
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.error_outline,
                                size: 48,
                                color: notifier.descriptionText,
                              ),
                              const SizedBox(height: 16),
                              Text(
                                _error!,
                                style: GoogleFonts.manrope(
                                  color: notifier.mainTextColor,
                                  fontSize: 16,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 16),
                              ElevatedButton(
                                onPressed: _loadHomeData,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: notifier.primaryColor,
                                ),
                                child: Text(
                                  'Retry',
                                  style: GoogleFonts.manrope(
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    : _businesses.isEmpty
                        ? Center(
                            child: Padding(
                              padding: const EdgeInsets.all(40.0),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.store_outlined,
                                    size: 64,
                                    color: notifier.descriptionText.withOpacity(0.5),
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                    'No businesses available yet',
                                    style: GoogleFonts.manrope(
                                      color: notifier.mainTextColor,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    'Check back soon for new businesses',
                                    style: GoogleFonts.manrope(
                                      color: notifier.descriptionText,
                                      fontSize: 14,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            ),
                          )
                        : SizedBox(
                            child: ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: viewAll 
                                  ? _businesses.length 
                                  : (_businesses.length > 5 ? 5 : _businesses.length),
                              itemBuilder: (context, index) {
                                return salonListContainer(_businesses[index], index);
                              },
                            ),
                          ),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget advertisementContainer() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(10, 10, 10, 0),
      child: Container(
        height: 220,
        width: double.maxFinite,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(40),
          color: notifier.primaryColor,
        ),
        child: Column(
          children: [
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 20.0, top: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "up to",
                        style: GoogleFonts.manrope(
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                        ),
                      ),
                      SizedBox(
                        height: 45,
                        width: MediaQuery.of(context).size.width * 0.60,
                        child: Row(
                          children: [
                            Text(
                              "25%",
                              style: GoogleFonts.manrope(
                                color: Colors.black,
                                fontWeight: FontWeight.w800,
                                fontSize: 30,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              "Vourcher for you next\n haircut service ",
                              style: GoogleFonts.manrope(
                                color: Colors.black,
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                SvgPicture.asset("Assets/Svgs/Dot bg.svg"),
              ],
            ),
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 15.0),
                  child: SvgPicture.asset(
                    "Assets/Svgs/men-picture.svg",
                    width: 95,
                    height: 95,
                  ),
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.only(
                    top: 60,
                  ),
                  child: Text(
                    "Book now",
                    style: GoogleFonts.manrope(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                ),
                const SizedBox(width: 4),
                Padding(
                  padding: const EdgeInsets.only(top: 60.0, right: 10),
                  child: Container(
                    width: 30,
                    height: 30,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.chevron_right),
                  ),
                ),
                const SizedBox(width: 8),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget categoryListview() {
    if (_categories.isEmpty) {
      return const SizedBox.shrink();
    }
    
    return SizedBox(
      width: double.maxFinite,
      height: 30,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        shrinkWrap: true,
        itemCount: _categories.length,
        itemBuilder: (context, index) {
          bool isSelected = selectedIndex == index;
          final category = _categories[index];
          final categoryName = category['name'] ?? '';
          
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedIndex = index;
                Navigator.push(context, MaterialPageRoute(
                  builder: (context) {
                    return const SearchClass();
                  },
                ));
              });
            },
            child: SizedBox(
              width: 80,
              child: Center(
                child: Text(
                  categoryName,
                  style: GoogleFonts.manrope(
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
                    fontSize: 15,
                    color: isSelected
                        ? notifier.mainTextColor
                        : notifier.descriptionText,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget topSpecialistListview(Map<String, dynamic> business, int index) {
    final businessName = business['business_name'] ?? 'Unknown Business';
    final businessImage = business['profile_image_url'] ?? "Assets/Image/saloner-1.jpg";
    final rating = (business['overall_rating'] ?? 0.0).toDouble();
    final defaultImage = "Assets/Image/saloner-1.jpg";
    
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) {
                return SpecialistDetailPage(
                  name: businessName,
                  imagePath: businessImage.isNotEmpty ? businessImage : defaultImage,
                );
              },
            ),
          );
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
                  child: businessImage.isNotEmpty && businessImage.startsWith('http')
                      ? Image.network(
                          businessImage,
                          alignment: FractionalOffset.center,
                          width: 220,
                          height: 165,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Image.asset(
                              defaultImage,
                              width: 220,
                              height: 165,
                              fit: BoxFit.cover,
                            );
                          },
                        )
                      : Image.asset(
                          defaultImage,
                          alignment: FractionalOffset.center,
                          width: 220,
                          height: 165,
                          fit: BoxFit.cover,
                        ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 8, 10, 5),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        businessName,
                        style: GoogleFonts.manrope(
                          color: notifier.mainTextColor,
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                    const SizedBox(width: 5),
                    SvgPicture.asset(
                      "Assets/Svgs/star for ratting.svg",
                      width: 17,
                      height: 17,
                    ),
                    Text(
                      " ${rating.toStringAsFixed(1)}",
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
                padding: const EdgeInsets.fromLTRB(10, 0, 6, 10),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        "Beauty Specialist",
                        style: GoogleFonts.manrope(
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                          color: notifier.descriptionText,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                    const SizedBox(width: 5),
                    Container(
                      width: 60,
                      height: 30,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: Colors.black,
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
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget salonListContainer(Map<String, dynamic> business, int index) {
    final businessName = business['business_name'] ?? 'Unknown Business';
    final businessAddress = business['business_address'] ?? 'No address';
    final businessImage = business['profile_image_url'] ?? "Assets/Image/salon-10.jpg";
    final rating = (business['overall_rating'] ?? 0.0).toDouble();
    final defaultImage = "Assets/Image/salon-10.jpg";
    
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SizedBox(
        height: 300,
        width: double.maxFinite,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return SalonDetailPage(
                        imagePath: businessImage.isNotEmpty && businessImage.startsWith('http')
                            ? businessImage
                            : defaultImage,
                        salonName: businessName,
                        rating: rating,
                      );
                    },
                  ),
                );
              },
              child: Container(
                height: 205,
                width: double.maxFinite,
                decoration: BoxDecoration(
                  border: Border.all(
                      color: Colors.black.withOpacity(0.30), width: 0.5),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(30),
                      child: businessImage.isNotEmpty && businessImage.startsWith('http')
                          ? Image.network(
                              businessImage,
                              fit: BoxFit.cover,
                              width: double.infinity,
                              height: 205,
                              errorBuilder: (context, error, stackTrace) {
                                return Image.asset(
                                  defaultImage,
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                  height: 205,
                                );
                              },
                            )
                          : Image.asset(
                              defaultImage,
                              fit: BoxFit.cover,
                              width: double.infinity,
                              height: 205,
                            ),
                    ),
                    Align(
                      alignment: Alignment.topRight,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withOpacity(0.30),
                          ),
                          child: Center(
                            child: SvgPicture.asset(
                              "Assets/Svgs/heart-icon.svg",
                              width: 25,
                              height: 25,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(15, 10, 15, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          businessName,
                          style: GoogleFonts.manrope(
                            color: notifier.mainTextColor,
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                      ),
                      const Spacer(),
                      PannableRatingBar(
                        rate: rating,
                        onChanged: (newRating) {
                          // Rating is read-only from database
                        },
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
                              height: 18,
                              width: 18,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 5),
                      Text(
                        rating > 0 ? rating.toStringAsFixed(1) : '0.0',
                        style: GoogleFonts.manrope(
                          color: notifier.mainTextColor,
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    businessAddress,
                    style: GoogleFonts.manrope(
                      color: notifier.descriptionText,
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                  const SizedBox(height: 5),
                  Container(
                    height: 30,
                    width: 150,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        color: notifier.borderColor,
                        width: 0.5,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        "4.6 km away",
                            style: GoogleFonts.manrope(
                              color: notifier.descriptionText,
                              fontSize: 16,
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
      ),
    );
  }

  Widget _buildSlide(String imagePath) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.30,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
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
        growable: true,
        (index) => Container(
          margin: const EdgeInsets.symmetric(horizontal: 3),
          width: _currentPage == index ? 20 : 10,
          height: _currentPage == index ? 10 : 10,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: _currentPage == index
                ? Colors.black
                : Colors.black.withOpacity(0.5),
          ),
        ),
      ),
    );
  }

  Widget _bottomSheetForAssets(int index) {
    return GestureDetector(
      onTap: () {
        setState(
          () {
            index == 0
                ? setState(() {
                    Navigator.pop(context);
                    pickedImage(ImageSource.camera).then(
                      (value) {},
                    );
                  })
                : null;
            index == 1
                ? setState(() {
                    Navigator.pop(context);
                    Navigator.push(context, MaterialPageRoute(
                      builder: (context) {
                        return const GalleryPage();
                      },
                    ));
                  })
                : null;
            index == 3
                ? setState(() {
                    Navigator.pop(context);
                  })
                : null;
            index == 2
                ? setState(() {
                    openGooglePhotos(context);
                  })
                : null;
          },
        );
      },
      child: SizedBox(
        height: 55,
        width: 80,
        child: ListTile(
          contentPadding: EdgeInsets.zero,
          minVerticalPadding: 0,
          title: Container(
            width: 55,
            height: 55,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _assetContainerColorForPhotos[index],
            ),
            child: Center(
              child: SvgPicture.asset(
                _assetSvgIconsForPhotos[index],
              ),
            ),
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 5.0),
            child: Text(
              _assetNamesForPhotos[index],
              textAlign: TextAlign.center,
              style: GoogleFonts.manrope(
                color: notifier.descriptionText,
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ),
      ),
    );
  }

}
