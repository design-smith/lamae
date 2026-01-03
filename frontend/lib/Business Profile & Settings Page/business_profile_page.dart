import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:salontreand/Business%20Profile%20%26%20Settings%20Page/business_reviews_page.dart';
import 'package:salontreand/Variables/dark_light_color.dart';
import 'package:flutter_pannable_rating_bar/flutter_pannable_rating_bar.dart';
import 'package:salontreand/services/api_service.dart';
import 'dart:io';

/// Business Profile Page
/// Allows businesses to manage services:
/// - Add new services
/// - Edit existing services
/// - Delete services
/// - Set pricing for services
class BusinessProfilePage extends StatefulWidget {
  const BusinessProfilePage({super.key});

  @override
  State<BusinessProfilePage> createState() => _BusinessProfilePageState();
}

class _BusinessProfilePageState extends State<BusinessProfilePage> {
  late ColorProvider notifier;
  
  // Business profile data - loaded from API
  String businessName = "";
  String businessAddress = "";
  String businessPhone = "";
  String businessBio = "";
  String profileImage = "Assets/Image/amelia_kerr.jpg";
  String shareableLink = "";
  double overallRating = 0.0;
  int totalReviews = 0;
  bool isLoading = true;
  String? error;
  
  XFile? selectedProfileImage; // For storing picked image
  final ImagePicker _picker = ImagePicker();
  
  // Reviews data from API
  List<Map<String, dynamic>> reviews = [];
  
  // Services list from API
  List<Map<String, dynamic>> services = [];

  // Available times/schedule from API
  List<Map<String, dynamic>> availableTimes = [];

  @override
  void initState() {
    super.initState();
    _loadBusinessData();
  }

  Future<void> _loadBusinessData() async {
    setState(() {
      isLoading = true;
      error = null;
    });

    try {
      // Load all business data in parallel
      final results = await Future.wait([
        ApiService.getBusinessProfile(),
        ApiService.getBusinessServices(),
        ApiService.getBusinessReviews(),
        ApiService.getBusinessAvailability(),
      ]);

      final businessData = results[0];
      final servicesData = results[1];
      final reviewsData = results[2];
      final availabilityData = results[3];

      setState(() {
        // Business profile
        businessName = businessData['business_name'] ?? '';
        businessAddress = businessData['business_address'] ?? '';
        businessPhone = businessData['business_phone'] ?? '';
        businessBio = businessData['business_bio'] ?? '';
        profileImage = businessData['profile_image_url'] ?? "Assets/Image/amelia_kerr.jpg";
        shareableLink = businessData['shareable_link'] ?? '';
        overallRating = (businessData['overall_rating'] ?? 0.0).toDouble();
        totalReviews = businessData['total_reviews'] ?? 0;

        // Services
        services = List<Map<String, dynamic>>.from(
          (servicesData['services'] as List<dynamic>?) ?? []
        ).map((service) => {
          'id': service['id'],
          'name': service['name'] ?? '',
          'price': (service['price'] ?? 0.0).toDouble(),
          'duration': '${service['duration_minutes'] ?? 0} min',
          'mainImage': service['main_image_url'],
          'galleryImages': [],
        }).toList();

        // Reviews
        reviews = List<Map<String, dynamic>>.from(
          (reviewsData['reviews'] as List<dynamic>?) ?? []
        );

        // Availability
        availableTimes = List<Map<String, dynamic>>.from(
          (availabilityData['availability'] as List<dynamic>?) ?? []
        ).map((avail) => {
          'id': avail['id'],
          'day': avail['day'] ?? '',
          'startTime': avail['start_time'] ?? '',
          'endTime': avail['end_time'] ?? '',
          'isAvailable': avail['is_available'] ?? false,
        }).toList();

        isLoading = false;
      });
    } catch (e) {
      //debugPrint('Error loading business data: $e');
      setState(() {
        error = 'Failed to load business data';
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    notifier = Provider.of<ColorProvider>(context, listen: true);
    return Scaffold(
      backgroundColor: notifier.getBackgroundColor,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(100),
        child: AppBar(
          backgroundColor: notifier.getBackgroundColor,
          elevation: 0,
          automaticallyImplyLeading: false,
          title: Padding(
            padding: const EdgeInsets.only(top: 5),
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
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
                          height: 22,
                          width: 22,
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
                  "Business Profile",
                  style: GoogleFonts.manrope(
                    color: notifier.mainTextColor,
                    fontWeight: FontWeight.w700,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: isLoading
          ? Center(
              child: CircularProgressIndicator(
                color: notifier.primaryColor,
              ),
            )
          : error != null
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        error!,
                        style: GoogleFonts.manrope(
                          color: notifier.mainTextColor,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: _loadBusinessData,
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
                )
              : RefreshIndicator(
                  onRefresh: _loadBusinessData,
                  color: notifier.primaryColor,
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: Column(
                      children: [
            // Profile Section
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
              child: Column(
                children: [
                  // Profile Image
                  GestureDetector(
                    onTap: () {
                      _showImagePickerOptions(context);
                    },
                    child: Stack(
                      children: [
                        Container(
                          height: 120,
                          width: 120,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: notifier.borderColor,
                              width: 2,
                            ),
                            image: selectedProfileImage != null
                                ? DecorationImage(
                                    image: FileImage(File(selectedProfileImage!.path)),
                                    fit: BoxFit.cover,
                                  )
                                : DecorationImage(
                                    image: AssetImage(profileImage),
                                    fit: BoxFit.cover,
                                  ),
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: Container(
                            height: 36,
                            width: 36,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: notifier.primaryColor,
                              border: Border.all(
                                color: notifier.getBackgroundColor,
                                width: 2,
                              ),
                            ),
                            child: Center(
                              child: Icon(
                                Icons.camera_alt,
                                color: Colors.black,
                                size: 18,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 15),
                  // Business Name
                  GestureDetector(
                    onTap: () {
                      _showEditNameDialog(context);
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          businessName,
                          style: GoogleFonts.manrope(
                            color: notifier.mainTextColor,
                            fontWeight: FontWeight.w700,
                            fontSize: 22,
                          ),
                        ),
                        const SizedBox(width: 8),
                        SvgPicture.asset(
                          "Assets/Svgs/pen_edit.svg",
                          width: 18,
                          height: 18,
                          colorFilter: ColorFilter.mode(
                            notifier.descriptionText,
                            BlendMode.srcIn,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  // Address
                  GestureDetector(
                    onTap: () {
                      _showEditAddressDialog(context);
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          "Assets/Svgs/location-01.svg",
                          height: 18,
                          width: 18,
                          colorFilter: ColorFilter.mode(
                            notifier.descriptionText,
                            BlendMode.srcIn,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            businessAddress,
                            style: GoogleFonts.manrope(
                              color: notifier.descriptionText,
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 15),
                  // Phone Number
                  GestureDetector(
                    onTap: () {
                      _showEditPhoneDialog(context);
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.phone_outlined,
                          size: 18,
                          color: notifier.descriptionText,
                        ),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            businessPhone,
                            style: GoogleFonts.manrope(
                              color: notifier.descriptionText,
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        const SizedBox(width: 8),
                        SvgPicture.asset(
                          "Assets/Svgs/pen_edit.svg",
                          width: 16,
                          height: 16,
                          colorFilter: ColorFilter.mode(
                            notifier.descriptionText,
                            BlendMode.srcIn,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 15),
                  // Shareable Link
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: notifier.borderColor,
                        width: 0.5,
                      ),
                      color: notifier.isDark
                          ? const Color(0xfff8f8f8).withOpacity(0.05)
                          : Colors.grey.withOpacity(0.1),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Shareable Link",
                                style: GoogleFonts.manrope(
                                  color: notifier.descriptionText,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                shareableLink,
                                style: GoogleFonts.manrope(
                                  color: notifier.mainTextColor,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 13,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 10),
                        GestureDetector(
                          onTap: () {
                            Clipboard.setData(ClipboardData(text: shareableLink));
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  "Link copied to clipboard!",
                                  style: GoogleFonts.manrope(),
                                ),
                                duration: const Duration(seconds: 2),
                                backgroundColor: notifier.primaryColor,
                              ),
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: notifier.primaryColor,
                            ),
                            child: Icon(
                              Icons.copy,
                              size: 18,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 15),
                  // Bio
                  Container(
                    width: double.maxFinite,
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        color: notifier.borderColor,
                        width: 0.5,
                      ),
                    ),
                    child: Text(
                      businessBio,
                      style: GoogleFonts.manrope(
                        color: notifier.mainTextColor,
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        height: 1.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
            // Services Section
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Services",
                    style: GoogleFonts.manrope(
                      color: notifier.mainTextColor,
                      fontWeight: FontWeight.w700,
                      fontSize: 18,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      _showAddServiceDialog(context);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: notifier.primaryColor,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.add,
                            color: Colors.black,
                            size: 18,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            "Add",
                            style: GoogleFonts.manrope(
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Services List
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
              child: ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: services.length,
                itemBuilder: (context, index) {
                  return _serviceCard(index);
                },
              ),
            ),
            // Reviews Section
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Reviews",
                    style: GoogleFonts.manrope(
                      color: notifier.mainTextColor,
                      fontWeight: FontWeight.w700,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 15),
                  // Overall Rating Card
                  GestureDetector(
                    onTap: () {
                      _showRatingBreakdown();
                    },
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(
                          color: notifier.borderColor,
                          width: 0.5,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    "Overall Rating",
                                    style: GoogleFonts.manrope(
                                      color: notifier.descriptionText,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                  const SizedBox(width: 5),
                                  Icon(
                                    Icons.info_outline,
                                    size: 16,
                                    color: notifier.descriptionText,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 5),
                              Row(
                                children: [
                                  Text(
                                    overallRating.toStringAsFixed(1),
                                    style: GoogleFonts.manrope(
                                      color: notifier.mainTextColor,
                                      fontSize: 32,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  PannableRatingBar(
                                    rate: overallRating,
                                    onChanged: null,
                                    spacing: 0,
                                    minRating: 1.00,
                                    maxRating: 5.00,
                                    items: List.generate(
                                      5,
                                      (i) => RatingWidget(
                                        selectedColor: const Color(0xffFF8300),
                                        unSelectedColor: const Color(0xFFC0C0C0),
                                        child: SvgPicture.asset(
                                          "Assets/Svgs/star for ratting.svg",
                                          height: 24,
                                          width: 24,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                "${reviews.length}",
                                style: GoogleFonts.manrope(
                                  color: notifier.mainTextColor,
                                  fontSize: 24,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(
                                "Total Reviews",
                                style: GoogleFonts.manrope(
                                  color: notifier.descriptionText,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Available Times Section
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
              child: Row(
                children: [
                  Text(
                    "Available Times",
                    style: GoogleFonts.manrope(
                      color: notifier.mainTextColor,
                      fontWeight: FontWeight.w700,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),
            // Available Times List
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
              child: ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: availableTimes.length,
                itemBuilder: (context, index) {
                  return _availableTimeCard(index);
                },
              ),
            ),
            const SizedBox(height: 100),
                      ],
                    ),
                  ),
                ),
    );
  }

  Widget _serviceCard(int index) {
    final service = services[index];
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: GestureDetector(
        onTap: () {
          _showEditServiceDialog(context, index);
        },
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: notifier.borderColor,
              width: 0.5,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Row(
              children: [
              // Service Image
              if (service['mainImage'] != null && service['mainImage'] is XFile)
                Container(
                  width: 80,
                  height: 80,
                  margin: const EdgeInsets.only(right: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: notifier.borderColor,
                      width: 0.5,
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.file(
                      File((service['mainImage'] as XFile).path),
                      fit: BoxFit.cover,
                    ),
                  ),
                )
              else
                Container(
                  width: 80,
                  height: 80,
                  margin: const EdgeInsets.only(right: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: notifier.borderColor,
                      width: 0.5,
                    ),
                    color: notifier.isDark
                        ? const Color(0xfff8f8f8).withOpacity(0.05)
                        : Colors.grey.withOpacity(0.1),
                  ),
                  child: Icon(
                    Icons.image,
                    color: notifier.descriptionText,
                    size: 30,
                  ),
                ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      service['name'],
                      style: GoogleFonts.manrope(
                        color: notifier.mainTextColor,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        Text(
                          "\$${service['price'].toStringAsFixed(2)}",
                          style: GoogleFonts.manrope(
                            color: notifier.descriptionText,
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          "•",
                          style: GoogleFonts.manrope(
                            color: notifier.descriptionText,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          service['duration'],
                          style: GoogleFonts.manrope(
                            color: notifier.descriptionText,
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // Edit button
              GestureDetector(
                onTap: () {
                  _showEditServiceDialog(context, index);
                },
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: notifier.borderColor,
                      width: 0.5,
                    ),
                  ),
                  child: SvgPicture.asset(
                    "Assets/Svgs/pen_edit.svg",
                    width: 18,
                    height: 18,
                    colorFilter: ColorFilter.mode(
                      notifier.mainTextColor,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              // Delete button
              GestureDetector(
                onTap: () {
                  _showDeleteConfirmDialog(context, index);
                },
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.redAccent,
                      width: 0.5,
                    ),
                  ),
                  child: SvgPicture.asset(
                    "Assets/Svgs/Delete_Dustbin.svg",
                    width: 18,
                    height: 18,
                    colorFilter: const ColorFilter.mode(
                      Colors.red,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
            ],
            ),
          ),
        ),
      ),
    );
  }

  void _showImagePickerOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: notifier.getBackgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                "Change Profile Image",
                style: GoogleFonts.manrope(
                  color: notifier.mainTextColor,
                  fontWeight: FontWeight.w700,
                  fontSize: 18,
                ),
              ),
            ),
            ListTile(
              leading: Icon(
                Icons.photo_library,
                color: notifier.mainTextColor,
              ),
              title: Text(
                "Choose from Gallery",
                style: GoogleFonts.manrope(
                  color: notifier.mainTextColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
              onTap: () async {
                Navigator.pop(context);
                final picked = await _picker.pickImage(source: ImageSource.gallery);
                if (picked != null) {
                  setState(() {
                    selectedProfileImage = picked;
                  });
                }
              },
            ),
            ListTile(
              leading: Icon(
                Icons.camera_alt,
                color: notifier.mainTextColor,
              ),
              title: Text(
                "Take Photo",
                style: GoogleFonts.manrope(
                  color: notifier.mainTextColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
              onTap: () async {
                Navigator.pop(context);
                final picked = await _picker.pickImage(source: ImageSource.camera);
                if (picked != null) {
                  setState(() {
                    selectedProfileImage = picked;
                  });
                }
              },
            ),
            if (selectedProfileImage != null)
              ListTile(
                leading: Icon(
                  Icons.delete_outline,
                  color: Colors.red,
                ),
                title: Text(
                  "Remove Photo",
                  style: GoogleFonts.manrope(
                    color: Colors.red,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                onTap: () {
                  Navigator.pop(context);
                  setState(() {
                    selectedProfileImage = null;
                  });
                },
              ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  void _showEditPhoneDialog(BuildContext context) {
    final phoneController = TextEditingController(text: businessPhone);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: notifier.getBackgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Text(
          "Edit Phone Number",
          style: GoogleFonts.manrope(
            color: notifier.mainTextColor,
            fontWeight: FontWeight.w700,
            fontSize: 18,
          ),
        ),
        content: TextField(
          controller: phoneController,
          keyboardType: TextInputType.phone,
          decoration: InputDecoration(
            labelText: "Phone Number",
            hintText: "+1 (555) 123-4567",
            labelStyle: GoogleFonts.manrope(
              color: notifier.descriptionText,
            ),
            hintStyle: GoogleFonts.manrope(
              color: notifier.descriptionText,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          style: GoogleFonts.manrope(
            color: notifier.mainTextColor,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              "Cancel",
              style: GoogleFonts.manrope(
                color: notifier.descriptionText,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              if (phoneController.text.isNotEmpty) {
                setState(() {
                  businessPhone = phoneController.text;
                });
                Navigator.pop(context);
              }
            },
            child: Text(
              "Save",
              style: GoogleFonts.manrope(
                color: notifier.primaryColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showEditNameDialog(BuildContext context) {
    final nameController = TextEditingController(text: businessName);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: notifier.getBackgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Text(
          "Edit Business Name",
          style: GoogleFonts.manrope(
            color: notifier.mainTextColor,
            fontWeight: FontWeight.w700,
            fontSize: 18,
          ),
        ),
        content: TextField(
          controller: nameController,
          decoration: InputDecoration(
            labelText: "Business Name",
            labelStyle: GoogleFonts.manrope(
              color: notifier.descriptionText,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          style: GoogleFonts.manrope(
            color: notifier.mainTextColor,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              "Cancel",
              style: GoogleFonts.manrope(
                color: notifier.descriptionText,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              if (nameController.text.isNotEmpty) {
                setState(() {
                  businessName = nameController.text;
                });
                Navigator.pop(context);
              }
            },
            child: Text(
              "Save",
              style: GoogleFonts.manrope(
                color: notifier.primaryColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showEditAddressDialog(BuildContext context) {
    final addressController = TextEditingController(text: businessAddress);
    List<String> suggestions = [];
    bool showSuggestions = false;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) {
          // Function to get location suggestions (mock - replace with Google Places API)
          void _getSuggestions(String query) {
            if (query.isEmpty) {
              setDialogState(() {
                suggestions = [];
                showSuggestions = false;
              });
              return;
            }
            
            // Mock suggestions - Replace with actual Google Places API call
            setDialogState(() {
              suggestions = [
                "$query, New York, NY, USA",
                "$query, Los Angeles, CA, USA",
                "$query, Chicago, IL, USA",
                "$query, Houston, TX, USA",
              ];
              showSuggestions = true;
            });
          }

          // Function to use current location
          void _useCurrentLocation() async {
            // TODO: Implement actual location fetching using geolocator package
            // For now, using a placeholder
            setDialogState(() {
              addressController.text = "Current Location (to be implemented)";
              showSuggestions = false;
            });
            
            // Show a message that this feature needs implementation
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  "Location feature requires geolocator package setup",
                  style: GoogleFonts.manrope(),
                ),
                duration: const Duration(seconds: 2),
              ),
            );
          }

          return AlertDialog(
            backgroundColor: notifier.getBackgroundColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            title: Text(
              "Edit Address",
              style: GoogleFonts.manrope(
                color: notifier.mainTextColor,
                fontWeight: FontWeight.w700,
                fontSize: 18,
              ),
            ),
            content: SizedBox(
              width: double.maxFinite,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Use Current Location Button
                  GestureDetector(
                    onTap: _useCurrentLocation,
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: notifier.borderColor,
                          width: 0.5,
                        ),
                        color: notifier.isDark
                            ? const Color(0xfff8f8f8).withOpacity(0.05)
                            : Colors.grey.withOpacity(0.1),
                      ),
                      child: Row(
                        children: [
                          SvgPicture.asset(
                            "Assets/Svgs/location-01.svg",
                            height: 20,
                            width: 20,
                            colorFilter: ColorFilter.mode(
                              notifier.primaryColor,
                              BlendMode.srcIn,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            "Use my current location",
                            style: GoogleFonts.manrope(
                              color: notifier.mainTextColor,
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  // Search Bar
                  TextField(
                    controller: addressController,
                    onChanged: (value) {
                      _getSuggestions(value);
                    },
                    onTap: () {
                      setDialogState(() {
                        if (addressController.text.isNotEmpty) {
                          showSuggestions = true;
                        }
                      });
                    },
                    decoration: InputDecoration(
                      labelText: "Search address",
                      hintText: "Type to search...",
                      prefixIcon: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: SvgPicture.asset(
                          "Assets/Svgs/location-01.svg",
                          height: 20,
                          width: 20,
                          colorFilter: ColorFilter.mode(
                            notifier.descriptionText,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                      suffixIcon: addressController.text.isNotEmpty
                          ? IconButton(
                              icon: Icon(
                                Icons.clear,
                                color: notifier.descriptionText,
                              ),
                              onPressed: () {
                                setDialogState(() {
                                  addressController.clear();
                                  suggestions = [];
                                  showSuggestions = false;
                                });
                              },
                            )
                          : null,
                      labelStyle: GoogleFonts.manrope(
                        color: notifier.descriptionText,
                      ),
                      hintStyle: GoogleFonts.manrope(
                        color: notifier.descriptionText,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          color: notifier.primaryColor,
                          width: 1.5,
                        ),
                      ),
                    ),
                    style: GoogleFonts.manrope(
                      color: notifier.mainTextColor,
                    ),
                  ),
                  // Suggestions List
                  if (showSuggestions && suggestions.isNotEmpty)
                    Container(
                      constraints: const BoxConstraints(maxHeight: 200),
                      margin: const EdgeInsets.only(top: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: notifier.borderColor,
                          width: 0.5,
                        ),
                        color: notifier.getBackgroundColor,
                      ),
                      child: ListView.builder(
                        shrinkWrap: true,
                        itemCount: suggestions.length,
                        itemBuilder: (context, index) {
                          return InkWell(
                            onTap: () {
                              setDialogState(() {
                                addressController.text = suggestions[index];
                                showSuggestions = false;
                              });
                            },
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 15,
                                vertical: 12,
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.location_on_outlined,
                                    size: 20,
                                    color: notifier.descriptionText,
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      suggestions[index],
                                      style: GoogleFonts.manrope(
                                        color: notifier.mainTextColor,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(
                  "Cancel",
                  style: GoogleFonts.manrope(
                    color: notifier.descriptionText,
                  ),
                ),
              ),
              TextButton(
                onPressed: () {
                  if (addressController.text.isNotEmpty) {
                    setState(() {
                      businessAddress = addressController.text;
                    });
                    Navigator.pop(context);
                  }
                },
                child: Text(
                  "Save",
                  style: GoogleFonts.manrope(
                    color: notifier.primaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  void _showAddServiceDialog(BuildContext context) {
    final nameController = TextEditingController();
    final priceController = TextEditingController();
    final durationController = TextEditingController();
    XFile? mainImage;
    List<XFile> galleryImages = [];

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          backgroundColor: notifier.getBackgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Text(
            "Add Service",
            style: GoogleFonts.manrope(
              color: notifier.mainTextColor,
              fontWeight: FontWeight.w700,
              fontSize: 18,
            ),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: InputDecoration(
                    labelText: "Service Name",
                    labelStyle: GoogleFonts.manrope(
                      color: notifier.descriptionText,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  style: GoogleFonts.manrope(
                    color: notifier.mainTextColor,
                  ),
                ),
                const SizedBox(height: 15),
                TextField(
                  controller: priceController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "Price (\$)",
                    labelStyle: GoogleFonts.manrope(
                      color: notifier.descriptionText,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  style: GoogleFonts.manrope(
                    color: notifier.mainTextColor,
                  ),
                ),
                const SizedBox(height: 15),
                TextField(
                  controller: durationController,
                  decoration: InputDecoration(
                    labelText: "Duration (e.g., 30 min)",
                    labelStyle: GoogleFonts.manrope(
                      color: notifier.descriptionText,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  style: GoogleFonts.manrope(
                    color: notifier.mainTextColor,
                  ),
                ),
                const SizedBox(height: 15),
                // Main Image
                Text(
                  "Main Image",
                  style: GoogleFonts.manrope(
                    color: notifier.mainTextColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),
                GestureDetector(
                  onTap: () async {
                    final picked = await _picker.pickImage(source: ImageSource.gallery);
                    if (picked != null) {
                      setDialogState(() {
                        mainImage = picked;
                      });
                    }
                  },
                  child: Container(
                    height: 100,
                    width: double.maxFinite,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: notifier.borderColor,
                        width: 0.5,
                      ),
                      color: notifier.isDark
                          ? const Color(0xfff8f8f8).withOpacity(0.05)
                          : Colors.grey.withOpacity(0.1),
                    ),
                    child: mainImage == null
                        ? Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.add_photo_alternate,
                                color: notifier.descriptionText,
                                size: 30,
                              ),
                              const SizedBox(height: 5),
                              Text(
                                "Tap to add main image",
                                style: GoogleFonts.manrope(
                                  color: notifier.descriptionText,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          )
                        : ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.file(
                              File(mainImage!.path),
                              fit: BoxFit.cover,
                            ),
                          ),
                  ),
                ),
                const SizedBox(height: 15),
                // Gallery Images
                Text(
                  "Gallery Images",
                  style: GoogleFonts.manrope(
                    color: notifier.mainTextColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  height: 80,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: galleryImages.length + 1,
                    itemBuilder: (context, index) {
                      if (index == galleryImages.length) {
                        return GestureDetector(
                          onTap: () async {
                            final picked = await _picker.pickImage(source: ImageSource.gallery);
                            if (picked != null) {
                              setDialogState(() {
                                galleryImages.add(picked);
                              });
                            }
                          },
                          child: Container(
                            width: 80,
                            margin: const EdgeInsets.only(right: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: notifier.borderColor,
                                width: 0.5,
                              ),
                              color: notifier.isDark
                                  ? const Color(0xfff8f8f8).withOpacity(0.05)
                                  : Colors.grey.withOpacity(0.1),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.add,
                                  color: notifier.descriptionText,
                                  size: 24,
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  "Add",
                                  style: GoogleFonts.manrope(
                                    color: notifier.descriptionText,
                                    fontSize: 10,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }
                      return Container(
                        width: 80,
                        margin: const EdgeInsets.only(right: 10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: notifier.borderColor,
                            width: 0.5,
                          ),
                        ),
                        child: Stack(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.file(
                                File(galleryImages[index].path),
                                width: 80,
                                height: 80,
                                fit: BoxFit.cover,
                              ),
                            ),
                            Positioned(
                              top: 5,
                              right: 5,
                              child: GestureDetector(
                                onTap: () {
                                  setDialogState(() {
                                    galleryImages.removeAt(index);
                                  });
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(4),
                                  decoration: const BoxDecoration(
                                    color: Colors.red,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.close,
                                    color: Colors.white,
                                    size: 14,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                "Cancel",
                style: GoogleFonts.manrope(
                  color: notifier.descriptionText,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                if (nameController.text.isNotEmpty &&
                    priceController.text.isNotEmpty &&
                    durationController.text.isNotEmpty) {
                  setState(() {
                    services.add({
                      'id': services.length + 1,
                      'name': nameController.text,
                      'price': double.tryParse(priceController.text) ?? 0.0,
                      'duration': durationController.text,
                      'mainImage': mainImage,
                      'galleryImages': galleryImages,
                    });
                  });
                  Navigator.pop(context);
                }
              },
              child: Text(
                "Add",
                style: GoogleFonts.manrope(
                  color: notifier.primaryColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showEditServiceDialog(BuildContext context, int index) {
    final service = services[index];
    final nameController = TextEditingController(text: service['name']);
    final priceController = TextEditingController(text: service['price'].toString());
    final durationController = TextEditingController(text: service['duration']);

    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        // Initialize state variables inside the builder
        XFile? mainImage = service['mainImage'] is XFile ? service['mainImage'] as XFile : null;
        List<XFile> galleryImages = (service['galleryImages'] is List)
            ? (service['galleryImages'] as List).whereType<XFile>().toList()
            : <XFile>[];

        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              backgroundColor: notifier.getBackgroundColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: Text(
                "Edit Service",
                style: GoogleFonts.manrope(
                  color: notifier.mainTextColor,
                  fontWeight: FontWeight.w700,
                  fontSize: 18,
                ),
              ),
              content: ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(context).size.height * 0.7,
                ),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                TextField(
                  controller: nameController,
                  decoration: InputDecoration(
                    labelText: "Service Name",
                    labelStyle: GoogleFonts.manrope(
                      color: notifier.descriptionText,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  style: GoogleFonts.manrope(
                    color: notifier.mainTextColor,
                  ),
                ),
                const SizedBox(height: 15),
                TextField(
                  controller: priceController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "Price (\$)",
                    labelStyle: GoogleFonts.manrope(
                      color: notifier.descriptionText,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  style: GoogleFonts.manrope(
                    color: notifier.mainTextColor,
                  ),
                ),
                const SizedBox(height: 15),
                TextField(
                  controller: durationController,
                  decoration: InputDecoration(
                    labelText: "Duration (e.g., 30 min)",
                    labelStyle: GoogleFonts.manrope(
                      color: notifier.descriptionText,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  style: GoogleFonts.manrope(
                    color: notifier.mainTextColor,
                  ),
                ),
                const SizedBox(height: 15),
                // Main Image
                Text(
                  "Main Image",
                  style: GoogleFonts.manrope(
                    color: notifier.mainTextColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),
                GestureDetector(
                  onTap: () async {
                    final picked = await _picker.pickImage(source: ImageSource.gallery);
                    if (picked != null) {
                      setDialogState(() {
                        mainImage = picked;
                      });
                    }
                  },
                  child: Container(
                    height: 100,
                    width: double.maxFinite,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: notifier.borderColor,
                        width: 0.5,
                      ),
                      color: notifier.isDark
                          ? const Color(0xfff8f8f8).withOpacity(0.05)
                          : Colors.grey.withOpacity(0.1),
                    ),
                    child: mainImage == null
                        ? Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.add_photo_alternate,
                                color: notifier.descriptionText,
                                size: 30,
                              ),
                              const SizedBox(height: 5),
                              Text(
                                "Tap to add main image",
                                style: GoogleFonts.manrope(
                                  color: notifier.descriptionText,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          )
                        : ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.file(
                              File(mainImage!.path),
                              fit: BoxFit.cover,
                            ),
                          ),
                  ),
                ),
                const SizedBox(height: 15),
                // Gallery Images
                Text(
                  "Gallery Images",
                  style: GoogleFonts.manrope(
                    color: notifier.mainTextColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  height: 80,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: galleryImages.length + 1,
                    itemBuilder: (context, imgIndex) {
                      if (imgIndex == galleryImages.length) {
                        return GestureDetector(
                          onTap: () async {
                            final picked = await _picker.pickImage(source: ImageSource.gallery);
                            if (picked != null) {
                              setDialogState(() {
                                galleryImages.add(picked);
                              });
                            }
                          },
                          child: Container(
                            width: 80,
                            margin: const EdgeInsets.only(right: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: notifier.borderColor,
                                width: 0.5,
                              ),
                              color: notifier.isDark
                                  ? const Color(0xfff8f8f8).withOpacity(0.05)
                                  : Colors.grey.withOpacity(0.1),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.add,
                                  color: notifier.descriptionText,
                                  size: 24,
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  "Add",
                                  style: GoogleFonts.manrope(
                                    color: notifier.descriptionText,
                                    fontSize: 10,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }
                      return Container(
                        width: 80,
                        margin: const EdgeInsets.only(right: 10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: notifier.borderColor,
                            width: 0.5,
                          ),
                        ),
                        child: Stack(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.file(
                                File(galleryImages[imgIndex].path),
                                width: 80,
                                height: 80,
                                fit: BoxFit.cover,
                              ),
                            ),
                            Positioned(
                              top: 5,
                              right: 5,
                              child: GestureDetector(
                                onTap: () {
                                  setDialogState(() {
                                    galleryImages.removeAt(imgIndex);
                                  });
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(4),
                                  decoration: const BoxDecoration(
                                    color: Colors.red,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.close,
                                    color: Colors.white,
                                    size: 14,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
                    ),
                  ),
                ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                "Cancel",
                style: GoogleFonts.manrope(
                  color: notifier.descriptionText,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                if (nameController.text.isNotEmpty &&
                    priceController.text.isNotEmpty &&
                    durationController.text.isNotEmpty) {
                  setState(() {
                    services[index] = {
                      'id': service['id'],
                      'name': nameController.text,
                      'price': double.tryParse(priceController.text) ?? 0.0,
                      'duration': durationController.text,
                      'mainImage': mainImage,
                      'galleryImages': galleryImages,
                    };
                  });
                  Navigator.pop(context);
                }
              },
              child: Text(
                "Save",
                style: GoogleFonts.manrope(
                  color: notifier.primaryColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        );
          },
        );
      },
    );
  }

  void _showDeleteConfirmDialog(BuildContext context, int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: notifier.getBackgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Text(
          "Delete Service",
          style: GoogleFonts.manrope(
            color: notifier.mainTextColor,
            fontWeight: FontWeight.w700,
            fontSize: 18,
          ),
        ),
        content: Text(
          "Are you sure you want to delete \"${services[index]['name']}\"?",
          style: GoogleFonts.manrope(
            color: notifier.descriptionText,
            fontSize: 14,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              "Cancel",
              style: GoogleFonts.manrope(
                color: notifier.descriptionText,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                services.removeAt(index);
              });
              Navigator.pop(context);
            },
            child: Text(
              "Delete",
              style: GoogleFonts.manrope(
                color: Colors.red,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _availableTimeCard(int index) {
    final timeSlot = availableTimes[index];
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: notifier.borderColor,
            width: 0.5,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          timeSlot['day'],
                          style: GoogleFonts.manrope(
                            color: notifier.mainTextColor,
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: timeSlot['isAvailable']
                                ? Colors.green.withOpacity(0.1)
                                : Colors.grey.withOpacity(0.1),
                          ),
                          child: Text(
                            timeSlot['isAvailable'] ? 'Available' : 'Closed',
                            style: GoogleFonts.manrope(
                              color: timeSlot['isAvailable'] ? Colors.green : Colors.grey,
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                    if (timeSlot['isAvailable']) ...[
                      const SizedBox(height: 5),
                      Text(
                        "${timeSlot['startTime']} - ${timeSlot['endTime']}",
                        style: GoogleFonts.manrope(
                          color: notifier.descriptionText,
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              // Toggle availability
              Switch(
                value: timeSlot['isAvailable'],
                onChanged: (value) {
                  setState(() {
                    availableTimes[index]['isAvailable'] = value;
                    if (!value) {
                      availableTimes[index]['startTime'] = '';
                      availableTimes[index]['endTime'] = '';
                    } else if (availableTimes[index]['startTime'] == '') {
                      availableTimes[index]['startTime'] = '09:00';
                      availableTimes[index]['endTime'] = '17:00';
                    }
                  });
                },
                activeColor: notifier.primaryColor,
              ),
              const SizedBox(width: 10),
              // Edit button
              GestureDetector(
                onTap: () {
                  if (timeSlot['isAvailable']) {
                    _showEditTimeDialog(context, index);
                  }
                },
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: timeSlot['isAvailable']
                          ? notifier.borderColor
                          : Colors.grey.withOpacity(0.3),
                      width: 0.5,
                    ),
                  ),
                  child: SvgPicture.asset(
                    "Assets/Svgs/pen_edit.svg",
                    width: 18,
                    height: 18,
                    colorFilter: ColorFilter.mode(
                      timeSlot['isAvailable']
                          ? notifier.mainTextColor
                          : Colors.grey,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showEditTimeDialog(BuildContext context, int index) {
    final timeSlot = availableTimes[index];
    final startTimeController = TextEditingController(text: timeSlot['startTime']);
    final endTimeController = TextEditingController(text: timeSlot['endTime']);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: notifier.getBackgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Text(
          "Edit ${timeSlot['day']} Hours",
          style: GoogleFonts.manrope(
            color: notifier.mainTextColor,
            fontWeight: FontWeight.w700,
            fontSize: 18,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: startTimeController,
              decoration: InputDecoration(
                labelText: "Start Time (HH:mm)",
                hintText: "09:00",
                labelStyle: GoogleFonts.manrope(
                  color: notifier.descriptionText,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              style: GoogleFonts.manrope(
                color: notifier.mainTextColor,
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: endTimeController,
              decoration: InputDecoration(
                labelText: "End Time (HH:mm)",
                hintText: "17:00",
                labelStyle: GoogleFonts.manrope(
                  color: notifier.descriptionText,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              style: GoogleFonts.manrope(
                color: notifier.mainTextColor,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              "Cancel",
              style: GoogleFonts.manrope(
                color: notifier.descriptionText,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              if (startTimeController.text.isNotEmpty &&
                  endTimeController.text.isNotEmpty) {
                setState(() {
                  availableTimes[index]['startTime'] = startTimeController.text;
                  availableTimes[index]['endTime'] = endTimeController.text;
                });
                Navigator.pop(context);
              }
            },
            child: Text(
              "Save",
              style: GoogleFonts.manrope(
                color: notifier.primaryColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showRatingBreakdown() {
    // Calculate breakdown by rating
    Map<int, int> ratingCounts = {5: 0, 4: 0, 3: 0, 2: 0, 1: 0};
    for (var review in reviews) {
      int rating = (review['rating'] as double).round();
      if (rating >= 1 && rating <= 5) {
        ratingCounts[rating] = (ratingCounts[rating] ?? 0) + 1;
      }
    }

    showModalBottomSheet(
      context: context,
      backgroundColor: notifier.getBackgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Rating Breakdown",
                    style: GoogleFonts.manrope(
                      color: notifier.mainTextColor,
                      fontWeight: FontWeight.w700,
                      fontSize: 20,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Icon(
                      Icons.close,
                      color: notifier.mainTextColor,
                      size: 24,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              // Rating breakdown list (5 stars to 1 star)
              ...List.generate(5, (index) {
                int starLevel = 5 - index;
                int count = ratingCounts[starLevel] ?? 0;
                double percentage = reviews.isNotEmpty
                    ? (count / reviews.length) * 100
                    : 0.0;

                return Padding(
                  padding: const EdgeInsets.only(bottom: 15),
                  child: Row(
                    children: [
                      // Star rating
                      Row(
                        children: [
                          Text(
                            "$starLevel",
                            style: GoogleFonts.manrope(
                              color: notifier.mainTextColor,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(width: 5),
                          PannableRatingBar(
                            rate: starLevel.toDouble(),
                            onChanged: null,
                            spacing: 0,
                            minRating: 1.00,
                            maxRating: 5.00,
                            items: List.generate(
                              1,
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
                        ],
                      ),
                      const SizedBox(width: 15),
                      // Progress bar
                      Expanded(
                        child: Stack(
                          children: [
                            Container(
                              height: 8,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(4),
                                color: notifier.borderColor.withOpacity(0.2),
                              ),
                            ),
                            FractionallySizedBox(
                              widthFactor: percentage / 100,
                              child: Container(
                                height: 8,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(4),
                                  color: notifier.primaryColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 15),
                      // Count and percentage
                      SizedBox(
                        width: 80,
                        child: Text(
                          "$count (${percentage.toStringAsFixed(0)}%)",
                          style: GoogleFonts.manrope(
                            color: notifier.descriptionText,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.right,
                        ),
                      ),
                    ],
                  ),
                );
              }),
              const SizedBox(height: 20),
              // View All Button
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const BusinessReviewsPage(),
                    ),
                  );
                },
                child: Container(
                  width: double.maxFinite,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    color: notifier.primaryColor,
                  ),
                  child: Center(
                    child: Text(
                      "View All Reviews",
                      style: GoogleFonts.manrope(
                        color: Colors.black,
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
