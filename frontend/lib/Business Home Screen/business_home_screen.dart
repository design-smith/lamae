import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_pannable_rating_bar/flutter_pannable_rating_bar.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:salontreand/Appointment%20Pages/summary_page.dart';
import 'package:salontreand/Home%20Screen/Salon%20Detail%20Pages/salon_detail_page.dart';
import 'package:salontreand/Home%20Screen/Salon%20Detail%20Pages/specialist_detail_page.dart';
import 'package:salontreand/Home%20Screen/search_page.dart';
import 'package:salontreand/Massage_Page/message_galary_page.dart';
import 'package:salontreand/Profile%20&%20Settings%20Page/notification_screen.dart';
import 'package:salontreand/Variables/dark_light_color.dart';
import 'package:salontreand/services/api_service.dart';
import 'package:url_launcher/url_launcher.dart';

import '../Business Profile & Settings Page/business_profile_page.dart';
import '../Home Screen/address_page.dart';

/// Business Home Screen
/// This is identical to the customer home screen
/// Uses the same UI styling as the customer home screen
class BusinessHomeScreen extends StatefulWidget {
  const BusinessHomeScreen({super.key});

  @override
  State<BusinessHomeScreen> createState() => _BusinessHomeScreenState();
}

class _BusinessHomeScreenState extends State<BusinessHomeScreen> {
  late ColorProvider notifier;
  int selectedIndex = 1;
  var selectIndex = 0;

  // Real data from database
  String _businessOwnerName = '';
  String _businessLink = '';
  List<dynamic> _upcomingAppointments = [];
  bool _isLoading = true;
  String? _error;

  // To-do list completion tracking
  Map<String, dynamic>? _businessProfile;
  List<dynamic> _services = [];
  List<dynamic> _availability = [];
  
  // Calculate to-do items
  List<Map<String, dynamic>> get _todoItems {
    final items = <Map<String, dynamic>>[];
    
    // 1. Business profile created (always done if we're past setup)
    items.add({
      'title': 'Create business profile',
      'isComplete': _businessProfile != null,
    });
    
    // 2. Add services
    items.add({
      'title': 'Add your services',
      'isComplete': _services.isNotEmpty,
    });
    
    // 3. Set availability
    items.add({
      'title': 'Set your hours',
      'isComplete': _availability.isNotEmpty,
    });
    
    // 4. Add profile photo
    items.add({
      'title': 'Add a profile photo',
      'isComplete': _businessProfile?['profile_image_url'] != null && 
                    _businessProfile!['profile_image_url'].toString().isNotEmpty,
    });
    
    // 5. Add business description
    items.add({
      'title': 'Write a description',
      'isComplete': _businessProfile?['description'] != null && 
                    _businessProfile!['description'].toString().isNotEmpty,
    });
    
    return items;
  }
  
  int get _completedTodoCount => _todoItems.where((item) => item['isComplete'] == true).length;
  double get _todoProgress => _todoItems.isEmpty ? 0 : _completedTodoCount / _todoItems.length;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _currentPage);
    _loadBusinessData();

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

  bool _needsBusinessSetup = false;

  // Controllers for quick business setup
  final TextEditingController _setupBusinessNameController = TextEditingController();
  final TextEditingController _setupAddressController = TextEditingController();

  Widget _buildBusinessSetupScreen() {
    return Scaffold(
      backgroundColor: notifier.getBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Icon(
                Icons.store_outlined,
                size: 80,
                color: notifier.primaryColor,
              ),
              const SizedBox(height: 24),
              Text(
                'Complete Your Business Setup',
                style: GoogleFonts.manrope(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: notifier.mainTextColor,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                'Hi $_businessOwnerName! Let\'s set up your business profile to get started.',
                style: GoogleFonts.manrope(
                  fontSize: 14,
                  color: notifier.descriptionText,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              TextField(
                controller: _setupBusinessNameController,
                style: TextStyle(color: notifier.mainTextColor),
                decoration: InputDecoration(
                  labelText: 'Business Name',
                  labelStyle: TextStyle(color: notifier.descriptionText),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: notifier.borderColor),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _setupAddressController,
                style: TextStyle(color: notifier.mainTextColor),
                decoration: InputDecoration(
                  labelText: 'Business Address',
                  labelStyle: TextStyle(color: notifier.descriptionText),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: notifier.borderColor),
                  ),
                ),
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: _isLoading ? null : _createQuickBusinessProfile,
                style: ElevatedButton.styleFrom(
                  backgroundColor: notifier.primaryColor,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: _isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : Text(
                        'Create Business Profile',
                        style: GoogleFonts.manrope(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _createQuickBusinessProfile() async {
    final businessName = _setupBusinessNameController.text.trim();
    final address = _setupAddressController.text.trim();

    if (businessName.isEmpty || address.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill in both fields'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      await ApiService.createBusiness(
        businessName: businessName,
        address: address,
      );

      // Reload business data
      setState(() {
        _needsBusinessSetup = false;
      });
      _loadBusinessData();
    } on ApiException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(e.message),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Widget _buildTodoList() {
    // Only show incomplete items
    final incompleteItems = _todoItems.where((item) => item['isComplete'] == false).toList();
    
    if (incompleteItems.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          Text(
            'You are almost done setting up',
            style: GoogleFonts.manrope(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: notifier.mainTextColor,
            ),
          ),
          const SizedBox(height: 16),
          // Todo items
          ...incompleteItems.map((item) => _buildTodoItem(item)).toList(),
        ],
      ),
    );
  }

  Widget _buildTodoItem(Map<String, dynamic> item) {
    return InkWell(
      onTap: () => _navigateToProfile(),
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            // Radio button (empty circle) - faint grey
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: notifier.isDark 
                      ? Colors.grey.shade600 
                      : Colors.grey.shade400,
                  width: 2,
                ),
              ),
            ),
            const SizedBox(width: 14),
            // Title
            Expanded(
              child: Text(
                item['title'],
                style: GoogleFonts.manrope(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: notifier.mainTextColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _navigateToProfile() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const BusinessProfilePage(),
      ),
    );
  }

  Future<void> _loadBusinessData() async {
    try {
      setState(() {
        _isLoading = true;
        _error = null;
        _needsBusinessSetup = false;
      });

      // First get user profile
      final userResponse = await ApiService.getCurrentUser();
      // API returns user data directly (not wrapped in 'user' key)
      _businessOwnerName = userResponse['first_name'] ?? '';

      // Try to get business profile
      try {
        final businessResponse = await ApiService.getBusinessProfile();
        // The response IS the business object (not wrapped in 'business' key)
        _businessProfile = businessResponse;
        final businessId = businessResponse['id'] ?? '';
        _businessLink = 'https://stylecity.app/b/$businessId';
        
        // Fetch services, availability, and appointments in parallel
        final additionalData = await Future.wait([
          ApiService.getBusinessAppointments(status: 'confirmed'),
          ApiService.getBusinessServices(),
          ApiService.getBusinessAvailability(),
        ]);
        
        _upcomingAppointments = additionalData[0]['appointments'] ?? [];
        _services = additionalData[1]['services'] ?? [];
        _availability = additionalData[2]['availability'] ?? [];
      } on ApiException catch (e) {
        if (e.code == 'BUSINESS_NOT_FOUND') {
          // User needs to complete business setup
          setState(() {
            _needsBusinessSetup = true;
            _isLoading = false;
          });
          return;
        }
        rethrow;
      }

      setState(() {
        _isLoading = false;
      });
    } on ApiException catch (e) {
      setState(() {
        _error = e.message;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = 'Failed to load data: ${e.toString()}';
        _isLoading = false;
      });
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

  void updateRating(int index, double value) {
    setState(() {
      ratings[index] = value;
    });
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

  // Using a single promotional banner instead of image files
  final List<String> walkThroughImages = [
    "promo", // Placeholder - we'll create a custom banner
  ];

  void _handlePageChanged(int page) {
    setState(() {
      _currentPage = page;
    });
  }

  @override
  Widget build(BuildContext context) {
    notifier = Provider.of(context, listen: true);
    
    // Show setup screen if business profile is missing
    if (_needsBusinessSetup) {
      return _buildBusinessSetupScreen();
    }
    
    return Scaffold(
      backgroundColor: notifier.getBackgroundColor,
      appBar: PreferredSize(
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
                                " $_businessOwnerName",
                                style: GoogleFonts.manrope(
                                  color: notifier.mainTextColor,
                                  fontSize: 30,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Share your services",
                                style: GoogleFonts.manrope(
                                  color: notifier.mainTextColor,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: notifier.borderColor,
                                    width: 0.5,
                                  ),
                                  color: notifier.isDark
                                      ? const Color(0xfff8f8f8).withOpacity(0.05)
                                      : Colors.white,
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Padding(
                                        padding: const EdgeInsets.fromLTRB(12, 12, 8, 12),
                                        child: Text(
                                          _businessLink.isEmpty ? "Loading..." : _businessLink,
                                          style: GoogleFonts.manrope(
                                            color: notifier.descriptionText,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w400,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        if (_businessLink.isNotEmpty) {
                                          Clipboard.setData(
                                            ClipboardData(text: _businessLink),
                                          );
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                "Link copied to clipboard",
                                                style: GoogleFonts.manrope(
                                                  color: Colors.white,
                                                  fontSize: 14,
                                                ),
                                              ),
                                              backgroundColor: notifier.primaryColor,
                                              duration: const Duration(seconds: 2),
                                            ),
                                          );
                                        }
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.all(10),
                                        child: Icon(
                                          Icons.copy,
                                          size: 18,
                                          color: notifier.mainTextColor,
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
                ),
              ),
            ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 10, right: 10, top: 20),
              child: Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(40),
                    ),
                    height: 220,
                    width: double.infinity,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(40),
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
            // To-do list for setup completion
            _buildTodoList(),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
              child: Text(
                "Upcoming appointments",
                style: GoogleFonts.manrope(
                  color: notifier.mainTextColor,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            _isLoading
                ? const Center(
                    child: Padding(
                      padding: EdgeInsets.all(20.0),
                      child: CircularProgressIndicator(),
                    ),
                  )
                : _error != null
                    ? Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Text(
                          _error!,
                          style: GoogleFonts.manrope(
                            color: Colors.red,
                            fontSize: 14,
                          ),
                        ),
                      )
                    : _upcomingAppointments.isEmpty
                        ? Padding(
                            padding: const EdgeInsets.all(20.0),
                            child: Center(
                              child: Text(
                                "No upcoming appointments",
                                style: GoogleFonts.manrope(
                                  color: notifier.descriptionText,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          )
                        : SizedBox(
                            child: ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: _upcomingAppointments.length > 5
                                  ? 5
                                  : _upcomingAppointments.length,
                              itemBuilder: (context, index) {
                                return _upcomingAppointmentCard(
                                    _upcomingAppointments[index]);
                              },
                            ),
                          ),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _upcomingAppointmentCard(Map<String, dynamic> appointment) {
    // Extract customer info
    final customer = appointment['customer'] ?? {};
    final customerName =
        '${customer['first_name'] ?? ''} ${customer['last_name'] ?? ''}'.trim();
    final customerImage = customer['profile_image_url'];

    // Extract appointment details
    final totalPrice = appointment['total_price'] ?? 0;
    final appointmentDate = appointment['appointment_date'] ?? '';
    final startTime = appointment['start_time'] ?? '';

    // Format date and time
    String formattedDateTime = '';
    if (appointmentDate.isNotEmpty && startTime.isNotEmpty) {
      try {
        final date = DateTime.parse(appointmentDate);
        final timeParts = startTime.split(':');
        final hour = int.parse(timeParts[0]);
        final minute = int.parse(timeParts[1]);
        final dateTime =
            DateTime(date.year, date.month, date.day, hour, minute);
        formattedDateTime = DateFormat('h:mm a - dd MMM').format(dateTime);
      } catch (e) {
        formattedDateTime = '$startTime - $appointmentDate';
      }
    }

    // Extract services
    final services = appointment['services'] as List<dynamic>? ?? [];
    final serviceNames =
        services.map((s) => s['service_name'] ?? '').join(', ');

    return Padding(
      padding: const EdgeInsets.only(left: 6, right: 6, top: 5),
      child: GestureDetector(
        onTap: () {
          setState(() {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) {
                  return SummaryPage(
                    appointmentStatus: 'upcoming',
                    appointmentData: appointment,
                  );
                },
              ),
            );
          });
        },
        child: SizedBox(
          height: MediaQuery.of(context).size.height * 0.18,
          width: double.maxFinite,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: MediaQuery.of(context).size.height * 0.12,
                  width: MediaQuery.of(context).size.width * 0.32,
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.all(
                      Radius.circular(15),
                    ),
                    color: notifier.borderColor,
                    image: customerImage != null
                        ? DecorationImage(
                            image: NetworkImage(customerImage),
                            fit: BoxFit.cover,
                          )
                        : null,
                  ),
                  child: customerImage == null
                      ? Center(
                          child: Icon(
                            Icons.person,
                            size: 40,
                            color: notifier.descriptionText,
                          ),
                        )
                      : null,
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 12, top: 5),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Customer name with price on the same line
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                customerName.toUpperCase(),
                                style: GoogleFonts.manrope(
                                  color: notifier.mainTextColor,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 15,
                                ),
                                textAlign: TextAlign.left,
                              ),
                            ),
                            Text(
                              "\$${totalPrice.toStringAsFixed(2)}",
                              style: GoogleFonts.manrope(
                                color: notifier.mainTextColor,
                                fontWeight: FontWeight.w600,
                                fontSize: 15,
                              ),
                              textAlign: TextAlign.right,
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        // Date and time
                        Row(
                          children: [
                            SvgPicture.asset(
                              "Assets/Svgs/clock-icon.svg",
                              height: 16,
                              width: 16,
                              colorFilter: ColorFilter.mode(
                                notifier.descriptionText,
                                BlendMode.srcIn,
                              ),
                            ),
                            const SizedBox(width: 5),
                            Text(
                              formattedDateTime,
                              style: GoogleFonts.manrope(
                                color: notifier.descriptionText,
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        // Service(s) only (no label)
                        Text(
                          serviceNames.isEmpty
                              ? "No services specified"
                              : serviceNames,
                          style: GoogleFonts.manrope(
                            color: notifier.descriptionText,
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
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
                        "Apply",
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
                              "discount to your\n services & get more customers",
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
                    "Apply now",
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
    return SizedBox(
      width: double.maxFinite,
      height: 30,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        shrinkWrap: true,
        itemCount: categoryName.length,
        itemBuilder: (context, index) {
          bool isSelected = selectedIndex == index;
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedIndex = index; // Update the selected index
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
                  categoryName[index],
                  style: GoogleFonts.manrope(
                    fontWeight:
                        isSelected ? FontWeight.w700 : FontWeight.w400,
                    fontSize: 15,
                    color: isSelected
                        ? notifier.mainTextColor
                        : notifier
                            .descriptionText, // Change color based on selection
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget topSpecialistListview(int index) {
    // Job titles for specialists (matching the style from search page)
    final List<String> specialistJobs = [
      "Hair Specialist",
      "Face Specialist",
      "Massage Specialist",
      "Hair Specialist",
      "Face Specialist",
    ];
    
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: GestureDetector(
        onTap: () {
          setState(
            () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return SpecialistDetailPage(
                      name: salonerNames[index],
                      imagePath: salonerImages[index],
                    );
                  },
                ),
              );
            },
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
                  child: Image.asset(
                    salonerImages[index],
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
                    Text(
                      salonerNames[index],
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
                padding: const EdgeInsets.fromLTRB(10, 0, 6, 10),
                child: Row(
                  children: [
                    SizedBox(
                      width: 90,
                      child: Text(
                        specialistJobs[index % specialistJobs.length],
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

  Widget salonListContainer(int index) {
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
                      // Pass the selected image to the SalonDetailPage
                      return SalonDetailPage(
                        // imagePath: salonImages[index]
                        imagePath: salonImages[index],
                        // Pass the selected image path
                        salonName: salonNames[index],
                        // Pass the selected salon name
                        rating: ratings[index], // Pass the selected rating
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
                  image: DecorationImage(
                    image: AssetImage(salonImages[index]),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Align(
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
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(15, 10, 15, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        salonNames[index],
                        style: GoogleFonts.manrope(
                          color: notifier.mainTextColor,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const Spacer(),
                      PannableRatingBar(
                        rate: ratings[index],
                        onChanged: (newRating) {
                          updateRating(index,
                              newRating); // Update rating based on user input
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
                              height: 18,
                              width: 18,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 5),
                      Text(
                        '${ratings[index]}',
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
                    salonsAddress[index],
                    style: GoogleFonts.manrope(
                      color: notifier.descriptionText,
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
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
      height: 220,
      width: double.infinity,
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
                      "Apply",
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
                            "discount to your\n services & get more customers",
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
                  "Apply now",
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
              color: assetContainerColorForPhotos[index],
            ),
            child: Center(
              child: SvgPicture.asset(
                assetSvgIconsForPhotos[index],
              ),
            ),
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 5.0),
            child: Text(
              assetNamesForPhotos[index],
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

// UI Constants
final List<String> categoryName = [
  "Haircut",
  "Make up",
  "Hair Styling",
  "Nails",
  "Massage",
  "Skincare",
];

final List<String> salonNames = [
  'Salon de Luxe',
  'The Hair Studio',
  'Glamour & Glow',
  'Chic Cuts',
  'Blissful Beauty',
  'Urban Oasis Salon',
  'Style & Shine',
  'Shear Perfection',
  'Lavish Locks',
  'Elegance Hair Spa',
];

final List<String> salonsAddress = [
  '123 Luxes St, NY',
  '456 Studio Ave, CA',
  '789 Glow Rd, TX',
  '101 Chic Blvd, FL',
  '202 Bliss Ln, WA',
  '303 Oasis Ct, IL',
  '404 Style Dr, NV',
  '505 Shear St, AZ',
  '606 Lavish Pl, CO',
  '707 Elegance St, MA',
];

final List<String> salonImages = [
  "Assets/Image/salon-10.jpg",
  "Assets/Image/saloon1.jpg",
  "Assets/Image/salon-2.jpg",
  "Assets/Image/salon-9.jpg",
  "Assets/Image/salon-8.jpg",
  "Assets/Image/salon-9.jpg",
  "Assets/Image/saloon1.jpg",
  "Assets/Image/salon-3.jpeg",
  "Assets/Image/salon-8.jpg",
  "Assets/Image/salon-9.jpg",
];

final List<String> salonerImages = [
  "Assets/Image/saloner-1.jpg",
  "Assets/Image/saloner-2.jpeg",
  "Assets/Image/saloner-3.jpg",
  "Assets/Image/saloner-4.jpg",
  "Assets/Image/saloner-5.jpg",
];

final List<String> salonerNames = [
  "Mason William",
  "Liam James",
  "Grace Johnson",
  "Noah Alexander",
  "Olivia Marie",
];

List<double> ratings = [4.0, 4.5, 3.5, 5.0, 4.2, 4.8, 3.9, 4.6, 4.3, 4.1];

List<String> assetSvgIconsForPhotos = [
  "Assets/Svgs/assetIcon01.svg",
  "Assets/Svgs/assetIcon02.svg",
  "Assets/Svgs/google_photo_icon.svg",
  "Assets/Svgs/snapchat_icon.svg",
];

List<String> assetNamesForPhotos = [
  "Camera",
  "Gallery",
  "Google photo",
  "Snapchat",
];

List<Color> assetContainerColorForPhotos = [
  const Color(0XFFFF9B9B),
  const Color(0XFFB3FF78),
  const Color(0XFFF0B2FF),
  const Color(0XFFFFF7B2),
];
