import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:salontreand/Variables/dark_light_color.dart';
import 'package:salontreand/business_bottom_navigation_bar.dart';
import 'package:salontreand/services/api_service.dart';
import 'dart:io';

class BusinessOnboardingPage extends StatefulWidget {
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? password;

  const BusinessOnboardingPage({
    super.key,
    this.firstName,
    this.lastName,
    this.email,
    this.password,
  });

  @override
  State<BusinessOnboardingPage> createState() => _BusinessOnboardingPageState();
}

class _BusinessOnboardingPageState extends State<BusinessOnboardingPage> {
  late ColorProvider notifier;
  final PageController _pageController = PageController();
  int _currentPage = 0;
  bool _isLoading = false;
  final ImagePicker _picker = ImagePicker();

  // Page 1 - Personal Info
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // Page 2 - Business Info
  final TextEditingController _businessNameController = TextEditingController();
  final TextEditingController _businessAddressController = TextEditingController();
  final TextEditingController _businessPhoneController = TextEditingController();
  final TextEditingController _businessBioController = TextEditingController();
  XFile? _profileImage;

  // Page 3 - Services & Availability
  final List<Map<String, dynamic>> _services = [];
  final List<Map<String, dynamic>> _availableTimes = [
    {'day': 'Monday', 'startTime': '09:00', 'endTime': '17:00', 'isAvailable': true},
    {'day': 'Tuesday', 'startTime': '09:00', 'endTime': '17:00', 'isAvailable': true},
    {'day': 'Wednesday', 'startTime': '09:00', 'endTime': '17:00', 'isAvailable': true},
    {'day': 'Thursday', 'startTime': '09:00', 'endTime': '17:00', 'isAvailable': true},
    {'day': 'Friday', 'startTime': '09:00', 'endTime': '17:00', 'isAvailable': true},
    {'day': 'Saturday', 'startTime': '10:00', 'endTime': '15:00', 'isAvailable': true},
    {'day': 'Sunday', 'startTime': '', 'endTime': '', 'isAvailable': false},
  ];

  @override
  void initState() {
    super.initState();
    // Pre-fill fields if provided
    if (widget.firstName != null) {
      _firstNameController.text = widget.firstName!;
    }
    if (widget.lastName != null) {
      _lastNameController.text = widget.lastName!;
    }
    if (widget.email != null) {
      _emailController.text = widget.email!;
    }
    if (widget.password != null) {
      _passwordController.text = widget.password!;
    }
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _businessNameController.dispose();
    _businessAddressController.dispose();
    _businessPhoneController.dispose();
    _businessBioController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _goToNextPage() async {
    if (_currentPage < 2) {
      // Validate current page before moving forward
      if (_currentPage == 0) {
        if (_firstNameController.text.isEmpty ||
            _lastNameController.text.isEmpty ||
            _emailController.text.isEmpty ||
            _passwordController.text.isEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Please fill in all fields'),
              backgroundColor: Colors.red,
            ),
          );
          return;
        }
      } else if (_currentPage == 1) {
        if (_businessNameController.text.isEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Please enter your business name'),
              backgroundColor: Colors.red,
            ),
          );
          return;
        }
      }

      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      // Complete onboarding - register business user
      setState(() {
        _isLoading = true;
      });

      try {
        // Validate email format
        if (!_emailController.text.trim().contains('@')) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Please enter a valid email address'),
                backgroundColor: Colors.red,
              ),
            );
          }
          setState(() {
            _isLoading = false;
          });
          return;
        }

        // Validate password length
        if (_passwordController.text.length < 6) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Password must be at least 6 characters'),
                backgroundColor: Colors.red,
              ),
            );
          }
          setState(() {
            _isLoading = false;
          });
          return;
        }

        // Step 1: Update user profile (user_type already set during registration)
        await ApiService.updateUserProfile(
          firstName: _firstNameController.text.trim(),
          lastName: _lastNameController.text.trim(),
          phone: _businessPhoneController.text.trim().isNotEmpty
              ? _businessPhoneController.text.trim()
              : null,
        );

        // Step 2: Create business profile with all collected data
        final businessResponse = await ApiService.createBusiness(
          businessName: _businessNameController.text.trim().isNotEmpty 
              ? _businessNameController.text.trim() 
              : '${_firstNameController.text.trim()}\'s Business',
          address: _businessAddressController.text.trim().isNotEmpty 
              ? _businessAddressController.text.trim() 
              : 'Address not set',
          phone: _businessPhoneController.text.trim().isNotEmpty
              ? _businessPhoneController.text.trim()
              : null,
          description: _businessBioController.text.trim().isNotEmpty
              ? _businessBioController.text.trim()
              : null,
          services: _services.isNotEmpty ? _services : null,
          availability: _availableTimes,
        );

        // Check if business creation was successful
        if (businessResponse['business'] != null) {
          // Business created - navigate to business home
          if (mounted) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => const BusinessBottomBar(),
              ),
            );
          }
        } else {
          // Handle creation error
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(businessResponse['error']?['message'] ?? 'Failed to create business profile. Please try again.'),
                backgroundColor: Colors.red,
                duration: const Duration(seconds: 4),
              ),
            );
          }
        }
      } on ApiException catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(e.message),
              backgroundColor: Colors.red,
              duration: const Duration(seconds: 4),
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error: ${e.toString()}'),
              backgroundColor: Colors.red,
              duration: const Duration(seconds: 4),
            ),
          );
        }
        //debugPrint('Business registration error: $e');
      } finally {
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
        }
      }
    }
  }

  void _goToPreviousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _handlePageChanged(int page) {
    setState(() {
      _currentPage = page;
    });
  }

  void _showImagePickerOptions() {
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
                "Select Profile Image",
                style: GoogleFonts.manrope(
                  color: notifier.mainTextColor,
                  fontWeight: FontWeight.w700,
                  fontSize: 18,
                ),
              ),
            ),
            ListTile(
              leading: Icon(Icons.photo_library, color: notifier.mainTextColor),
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
                    _profileImage = picked;
                  });
                }
              },
            ),
            ListTile(
              leading: Icon(Icons.camera_alt, color: notifier.mainTextColor),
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
                    _profileImage = picked;
                  });
                }
              },
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  void _showAddServiceDialog() {
    final nameController = TextEditingController();
    final priceController = TextEditingController();
    final durationController = TextEditingController();
    XFile? mainImage;
    List<XFile> galleryImages = [];

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) {
          return AlertDialog(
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
            content: ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.of(context).size.height * 0.7,
              ),
              child: SingleChildScrollView(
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
                    const SizedBox(height: 20),
                    // Main Image Section
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Main Image",
                        style: GoogleFonts.manrope(
                          color: notifier.mainTextColor,
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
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
                        height: 120,
                        width: double.maxFinite,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: notifier.borderColor,
                            width: 0.5,
                          ),
                          color: mainImage == null
                              ? notifier.borderColor.withOpacity(0.1)
                              : null,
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
                            : Stack(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(10),
                                    child: Image.file(
                                      File(mainImage!.path),
                                      width: double.maxFinite,
                                      height: 120,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  Positioned(
                                    top: 5,
                                    right: 5,
                                    child: GestureDetector(
                                      onTap: () {
                                        setDialogState(() {
                                          mainImage = null;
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
                      ),
                    ),
                    const SizedBox(height: 20),
                    // Gallery Images Section
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Gallery Images",
                        style: GoogleFonts.manrope(
                          color: notifier.mainTextColor,
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 100,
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
                                height: 80,
                                margin: const EdgeInsets.only(right: 10),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: notifier.borderColor,
                                    width: 0.5,
                                  ),
                                  color: notifier.borderColor.withOpacity(0.1),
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
                      _services.add({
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
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    notifier = Provider.of(context, listen: true);
    return Scaffold(
      backgroundColor: notifier.getBackgroundColor,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(MediaQuery.of(context).size.height * 0.065),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(8, 5, 8, 0),
          child: SafeArea(
            child: Row(
              children: [
                GestureDetector(
                  onTap: _currentPage == 0 ? () => Navigator.pop(context) : _goToPreviousPage,
                  child: Container(
                    width: 45,
                    height: 45,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      color: notifier.getBackgroundColor,
                      border: Border.all(color: notifier.borderColor, width: 0.5),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SvgPicture.asset(
                        "Assets/Svgs/arrow_left.svg",
                        colorFilter: ColorFilter.mode(
                            notifier.mainTextColor, BlendMode.srcIn),
                      ),
                    ),
                  ),
                ),
                const Spacer(),
                // Page Indicator
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    3,
                    (index) => Container(
                      margin: const EdgeInsets.symmetric(horizontal: 5),
                      width: _currentPage == index ? 25 : 10,
                      height: 10,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: _currentPage == index
                            ? notifier.primaryColor
                            : notifier.borderColor,
                      ),
                    ),
                  ),
                ),
                const Spacer(),
                const SizedBox(width: 45),
              ],
            ),
          ),
        ),
      ),
      body: PageView(
        controller: _pageController,
        onPageChanged: _handlePageChanged,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          _buildPersonalInfoPage(),
          _buildBusinessInfoPage(),
          _buildServicesPage(),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(15.0),
        child: GestureDetector(
          onTap: _isLoading ? null : _goToNextPage,
          child: Container(
            height: 60,
            decoration: BoxDecoration(
              color: _isLoading
                  ? notifier.primaryColor.withOpacity(0.6)
                  : notifier.primaryColor,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Center(
              child: _isLoading
                  ? SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.black),
                      ),
                    )
                  : Text(
                      _currentPage == 2 ? "Complete" : "Next",
                      style: GoogleFonts.manrope(
                        color: Colors.black,
                        fontWeight: FontWeight.w700,
                        fontSize: 18,
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPersonalInfoPage() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 5, 12, 10),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Personal Information",
              style: GoogleFonts.manrope(
                color: notifier.mainTextColor,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "Let's start with your basic information",
              style: GoogleFonts.manrope(
                color: notifier.descriptionText,
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(height: 35),
            // First Name Field
            Padding(
              padding: const EdgeInsets.only(left: 8, right: 8),
              child: TextField(
                controller: _firstNameController,
                style: GoogleFonts.manrope(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: notifier.mainTextColor,
                ),
                decoration: InputDecoration(
                  contentPadding: const EdgeInsetsDirectional.symmetric(
                      horizontal: 20, vertical: 20),
                  border: InputBorder.none,
                  hintText: "First Name",
                  hintStyle: GoogleFonts.manrope(
                    color: notifier.descriptionText,
                    fontWeight: FontWeight.w400,
                    fontSize: 16,
                  ),
                  prefixIcon: Padding(
                    padding: const EdgeInsets.only(left: 20, right: 10),
                    child: SvgPicture.asset(
                      "Assets/Svgs/Person.svg",
                      colorFilter: ColorFilter.mode(
                          notifier.mainTextColor, BlendMode.srcIn),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(
                      color: notifier.borderColor,
                      width: 0.5,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(
                      color: notifier.borderColor,
                      width: 0.5,
                    ),
                  ),
                  disabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(
                      color: notifier.borderColor,
                      width: 0.5,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            // Last Name Field
            Padding(
              padding: const EdgeInsets.only(left: 8, right: 8),
              child: TextField(
                controller: _lastNameController,
                style: GoogleFonts.manrope(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: notifier.mainTextColor,
                ),
                decoration: InputDecoration(
                  contentPadding: const EdgeInsetsDirectional.symmetric(
                      horizontal: 20, vertical: 20),
                  border: InputBorder.none,
                  hintText: "Last Name",
                  hintStyle: GoogleFonts.manrope(
                    color: notifier.descriptionText,
                    fontWeight: FontWeight.w400,
                    fontSize: 16,
                  ),
                  prefixIcon: Padding(
                    padding: const EdgeInsets.only(left: 20, right: 10),
                    child: SvgPicture.asset(
                      "Assets/Svgs/Person.svg",
                      colorFilter: ColorFilter.mode(
                          notifier.mainTextColor, BlendMode.srcIn),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(
                      color: notifier.borderColor,
                      width: 0.5,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(
                      color: notifier.borderColor,
                      width: 0.5,
                    ),
                  ),
                  disabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(
                      color: notifier.borderColor,
                      width: 0.5,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            // Email Field
            Padding(
              padding: const EdgeInsets.only(left: 8, right: 8),
              child: TextField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                style: GoogleFonts.manrope(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: notifier.mainTextColor,
                ),
                decoration: InputDecoration(
                  contentPadding: const EdgeInsetsDirectional.symmetric(
                      horizontal: 20, vertical: 20),
                  border: InputBorder.none,
                  hintText: "Email",
                  hintStyle: GoogleFonts.manrope(
                    color: notifier.descriptionText,
                    fontWeight: FontWeight.w400,
                    fontSize: 16,
                  ),
                  prefixIcon: Padding(
                    padding: const EdgeInsets.only(left: 20, right: 10),
                    child: SvgPicture.asset(
                      "Assets/Svgs/Email.svg",
                      colorFilter: ColorFilter.mode(
                          notifier.mainTextColor, BlendMode.srcIn),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(
                      color: notifier.borderColor,
                      width: 0.5,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(
                      color: notifier.borderColor,
                      width: 0.5,
                    ),
                  ),
                  disabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(
                      color: notifier.borderColor,
                      width: 0.5,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            // Password Field
            Padding(
              padding: const EdgeInsets.only(left: 8, right: 8),
              child: TextField(
                controller: _passwordController,
                obscureText: true,
                style: GoogleFonts.manrope(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: notifier.mainTextColor,
                ),
                decoration: InputDecoration(
                  contentPadding: const EdgeInsetsDirectional.symmetric(
                      horizontal: 20, vertical: 20),
                  border: InputBorder.none,
                  hintText: "Password",
                  hintStyle: GoogleFonts.manrope(
                    color: notifier.descriptionText,
                    fontWeight: FontWeight.w400,
                    fontSize: 16,
                  ),
                  prefixIcon: Padding(
                    padding: const EdgeInsets.only(left: 20, right: 10),
                    child: SvgPicture.asset(
                      "Assets/Svgs/Lock.svg",
                      colorFilter: ColorFilter.mode(
                        notifier.mainTextColor,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(
                      color: notifier.borderColor,
                      width: 0.5,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(
                      color: notifier.borderColor,
                      width: 0.5,
                    ),
                  ),
                  disabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(
                      color: notifier.borderColor,
                      width: 0.5,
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

  Widget _buildBusinessInfoPage() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 5, 12, 10),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Business Information",
              style: GoogleFonts.manrope(
                color: notifier.mainTextColor,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "Tell us about your business",
              style: GoogleFonts.manrope(
                color: notifier.descriptionText,
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(height: 35),
            // Profile Image
            Center(
              child: GestureDetector(
                onTap: _showImagePickerOptions,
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
                        image: _profileImage != null
                            ? DecorationImage(
                                image: FileImage(File(_profileImage!.path)),
                                fit: BoxFit.cover,
                              )
                            : null,
                        color: _profileImage == null
                            ? notifier.borderColor.withOpacity(0.1)
                            : null,
                      ),
                      child: _profileImage == null
                          ? Icon(
                              Icons.add_photo_alternate,
                              size: 40,
                              color: notifier.descriptionText,
                            )
                          : null,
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
            ),
            const SizedBox(height: 30),
            // Business Name
            Padding(
              padding: const EdgeInsets.only(left: 8, right: 8),
              child: TextField(
                controller: _businessNameController,
                style: GoogleFonts.manrope(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: notifier.mainTextColor,
                ),
                decoration: InputDecoration(
                  contentPadding: const EdgeInsetsDirectional.symmetric(
                      horizontal: 20, vertical: 20),
                  border: InputBorder.none,
                  hintText: "Business Name",
                  hintStyle: GoogleFonts.manrope(
                    color: notifier.descriptionText,
                    fontWeight: FontWeight.w400,
                    fontSize: 16,
                  ),
                  prefixIcon: Padding(
                    padding: const EdgeInsets.only(left: 20, right: 10),
                    child: Icon(
                      Icons.business,
                      color: notifier.mainTextColor,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(
                      color: notifier.borderColor,
                      width: 0.5,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(
                      color: notifier.borderColor,
                      width: 0.5,
                    ),
                  ),
                  disabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(
                      color: notifier.borderColor,
                      width: 0.5,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            // Business Address
            Padding(
              padding: const EdgeInsets.only(left: 8, right: 8),
              child: TextField(
                controller: _businessAddressController,
                maxLines: 2,
                style: GoogleFonts.manrope(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: notifier.mainTextColor,
                ),
                decoration: InputDecoration(
                  contentPadding: const EdgeInsetsDirectional.symmetric(
                      horizontal: 20, vertical: 20),
                  border: InputBorder.none,
                  hintText: "Business Address",
                  hintStyle: GoogleFonts.manrope(
                    color: notifier.descriptionText,
                    fontWeight: FontWeight.w400,
                    fontSize: 16,
                  ),
                  prefixIcon: Padding(
                    padding: const EdgeInsets.only(left: 20, right: 10, top: 10),
                    child: SvgPicture.asset(
                      "Assets/Svgs/location-01.svg",
                      colorFilter: ColorFilter.mode(
                          notifier.mainTextColor, BlendMode.srcIn),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(
                      color: notifier.borderColor,
                      width: 0.5,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(
                      color: notifier.borderColor,
                      width: 0.5,
                    ),
                  ),
                  disabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(
                      color: notifier.borderColor,
                      width: 0.5,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            // Business Phone
            Padding(
              padding: const EdgeInsets.only(left: 8, right: 8),
              child: TextField(
                controller: _businessPhoneController,
                keyboardType: TextInputType.phone,
                style: GoogleFonts.manrope(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: notifier.mainTextColor,
                ),
                decoration: InputDecoration(
                  contentPadding: const EdgeInsetsDirectional.symmetric(
                      horizontal: 20, vertical: 20),
                  border: InputBorder.none,
                  hintText: "Phone Number",
                  hintStyle: GoogleFonts.manrope(
                    color: notifier.descriptionText,
                    fontWeight: FontWeight.w400,
                    fontSize: 16,
                  ),
                  prefixIcon: Padding(
                    padding: const EdgeInsets.only(left: 20, right: 10),
                    child: Icon(
                      Icons.phone_outlined,
                      color: notifier.mainTextColor,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(
                      color: notifier.borderColor,
                      width: 0.5,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(
                      color: notifier.borderColor,
                      width: 0.5,
                    ),
                  ),
                  disabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(
                      color: notifier.borderColor,
                      width: 0.5,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            // Business Bio
            Padding(
              padding: const EdgeInsets.only(left: 8, right: 8),
              child: TextField(
                controller: _businessBioController,
                maxLines: 4,
                style: GoogleFonts.manrope(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: notifier.mainTextColor,
                ),
                decoration: InputDecoration(
                  contentPadding: const EdgeInsetsDirectional.symmetric(
                      horizontal: 20, vertical: 20),
                  border: InputBorder.none,
                  hintText: "Business Description",
                  hintStyle: GoogleFonts.manrope(
                    color: notifier.descriptionText,
                    fontWeight: FontWeight.w400,
                    fontSize: 16,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(
                      color: notifier.borderColor,
                      width: 0.5,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(
                      color: notifier.borderColor,
                      width: 0.5,
                    ),
                  ),
                  disabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(
                      color: notifier.borderColor,
                      width: 0.5,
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

  Widget _buildServicesPage() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 5, 12, 10),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Services & Availability",
              style: GoogleFonts.manrope(
                color: notifier.mainTextColor,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "Add your services and set your availability",
              style: GoogleFonts.manrope(
                color: notifier.descriptionText,
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(height: 35),
            // Add Service Button
            Padding(
              padding: const EdgeInsets.only(left: 8, right: 8),
              child: GestureDetector(
                onTap: _showAddServiceDialog,
                child: Container(
                  height: 55,
                  width: double.maxFinite,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    color: notifier.primaryColor,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.add,
                        color: Colors.black,
                        size: 24,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        "Add Service",
                        style: GoogleFonts.manrope(
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                          fontSize: 17,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            // Services List
            if (_services.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(left: 8, right: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Services",
                      style: GoogleFonts.manrope(
                        color: notifier.mainTextColor,
                        fontWeight: FontWeight.w700,
                        fontSize: 18,
                      ),
                    ),
                    const SizedBox(height: 10),
                    ..._services.map((service) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Container(
                          padding: const EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(
                              color: notifier.borderColor,
                              width: 0.5,
                            ),
                          ),
                          child: Row(
                            children: [
                              // Service Image
                              if (service['mainImage'] != null)
                                Container(
                                  width: 60,
                                  height: 60,
                                  margin: const EdgeInsets.only(right: 15),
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
                                      width: 60,
                                      height: 60,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                )
                              else
                                Container(
                                  width: 60,
                                  height: 60,
                                  margin: const EdgeInsets.only(right: 15),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                      color: notifier.borderColor,
                                      width: 0.5,
                                    ),
                                    color: notifier.borderColor.withOpacity(0.1),
                                  ),
                                  child: Icon(
                                    Icons.image_outlined,
                                    color: notifier.descriptionText,
                                    size: 24,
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
                                    Text(
                                      "\$${service['price'].toStringAsFixed(2)} • ${service['duration']}",
                                      style: GoogleFonts.manrope(
                                        color: notifier.descriptionText,
                                        fontWeight: FontWeight.w400,
                                        fontSize: 14,
                                      ),
                                    ),
                                    if (service['galleryImages'] != null &&
                                        (service['galleryImages'] as List).isNotEmpty)
                                      Padding(
                                        padding: const EdgeInsets.only(top: 5),
                                        child: Text(
                                          "${(service['galleryImages'] as List).length} gallery images",
                                          style: GoogleFonts.manrope(
                                            color: notifier.primaryColor,
                                            fontWeight: FontWeight.w500,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _services.remove(service);
                                  });
                                },
                                child: Icon(
                                  Icons.delete_outline,
                                  color: Colors.red,
                                  size: 24,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ],
                ),
              ),
            const SizedBox(height: 30),
            // Availability Section
            Padding(
              padding: const EdgeInsets.only(left: 8, right: 8),
              child: Text(
                "Availability",
                style: GoogleFonts.manrope(
                  color: notifier.mainTextColor,
                  fontWeight: FontWeight.w700,
                  fontSize: 18,
                ),
              ),
            ),
            const SizedBox(height: 15),
            // Availability List
            Padding(
              padding: const EdgeInsets.only(left: 8, right: 8),
              child: ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _availableTimes.length,
                itemBuilder: (context, index) {
                  final timeSlot = _availableTimes[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Container(
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(
                          color: notifier.borderColor,
                          width: 0.5,
                        ),
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      timeSlot['day'],
                                      style: GoogleFonts.manrope(
                                        color: notifier.mainTextColor,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 16,
                                      ),
                                    ),
                                    if (timeSlot['isAvailable'])
                                      const SizedBox(height: 5),
                                    if (timeSlot['isAvailable'])
                                      Text(
                                        "${timeSlot['startTime']} - ${timeSlot['endTime']}",
                                        style: GoogleFonts.manrope(
                                          color: notifier.descriptionText,
                                          fontWeight: FontWeight.w400,
                                          fontSize: 14,
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                              Switch(
                                value: timeSlot['isAvailable'],
                                onChanged: (value) {
                                  setState(() {
                                    _availableTimes[index]['isAvailable'] = value;
                                    if (!value) {
                                      _availableTimes[index]['startTime'] = '';
                                      _availableTimes[index]['endTime'] = '';
                                    } else if (_availableTimes[index]['startTime'] == '') {
                                      _availableTimes[index]['startTime'] = '09:00';
                                      _availableTimes[index]['endTime'] = '17:00';
                                    }
                                  });
                                },
                                activeColor: notifier.primaryColor,
                              ),
                            ],
                          ),
                          if (timeSlot['isAvailable'])
                            Padding(
                              padding: const EdgeInsets.only(top: 10),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: GestureDetector(
                                      onTap: () {
                                        _showEditTimeDialog(index);
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(vertical: 8),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(10),
                                          border: Border.all(
                                            color: notifier.borderColor,
                                            width: 0.5,
                                          ),
                                        ),
                                        child: Center(
                                          child: Text(
                                            "Edit Time",
                                            style: GoogleFonts.manrope(
                                              color: notifier.mainTextColor,
                                              fontWeight: FontWeight.w600,
                                              fontSize: 14,
                                            ),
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
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showEditTimeDialog(int index) {
    final timeSlot = _availableTimes[index];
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
                labelText: "Start Time (e.g., 09:00)",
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
                labelText: "End Time (e.g., 17:00)",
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
                  _availableTimes[index]['startTime'] = startTimeController.text;
                  _availableTimes[index]['endTime'] = endTimeController.text;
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
}

