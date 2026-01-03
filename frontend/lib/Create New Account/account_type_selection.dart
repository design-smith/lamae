import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:salontreand/Create%20New%20Account/business_onboarding.dart';
import 'package:salontreand/Create%20New%20Account/customer_onboarding.dart';
import 'package:salontreand/Variables/dark_light_color.dart';
import 'package:salontreand/services/api_service.dart';

class AccountTypeSelectionPage extends StatefulWidget {
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? password;

  const AccountTypeSelectionPage({
    super.key,
    this.firstName,
    this.lastName,
    this.email,
    this.password,
  });

  @override
  State<AccountTypeSelectionPage> createState() => _AccountTypeSelectionPageState();
}

class _AccountTypeSelectionPageState extends State<AccountTypeSelectionPage> {
  late ColorProvider notifier;
  bool _isLoading = false;

  Future<void> _registerAndNavigate(String selectedType) async {
    if (widget.email == null || widget.password == null || 
        widget.firstName == null || widget.lastName == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Missing required information'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      // Always register as customer first
      // If business is selected, it will be added as 'customer,business'
      final userType = selectedType == 'business' 
          ? 'customer,business' 
          : 'customer';
      
      // Register user - all users start as customer, business adds to it
      final response = await ApiService.register(
        email: widget.email!,
        password: widget.password!,
        firstName: widget.firstName!,
        lastName: widget.lastName!,
        userType: userType,
      );

      if (response['user'] != null && mounted) {
        // Registration successful - navigate to appropriate onboarding
        if (selectedType == 'business') {
          // Business selected - go to business onboarding
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => BusinessOnboardingPage(
                firstName: widget.firstName,
                lastName: widget.lastName,
                email: widget.email,
                password: widget.password,
              ),
            ),
          );
        } else {
          // Customer selected - go to customer onboarding
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => CustomerOnboardingPage(
                firstName: widget.firstName,
                lastName: widget.lastName,
                email: widget.email,
                password: widget.password,
              ),
            ),
          );
        }
      }
    } catch (e) {
      //debugPrint('Error registering user: $e');
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Registration failed: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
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
              ],
            ),
          ),
        ),
      ),
      body: _isLoading
          ? Center(
              child: CircularProgressIndicator(
                color: notifier.primaryColor,
              ),
            )
          : SizedBox(
              height: MediaQuery.of(context).size.height * 0.92,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 5, 12, 10),
                child: SingleChildScrollView(
                  child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Choose Account Type",
                  style: GoogleFonts.manrope(
                    color: notifier.mainTextColor,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  "Select the type of account you want to create",
                  style: GoogleFonts.manrope(
                    color: notifier.descriptionText,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 40),
                // Customer Option
                GestureDetector(
                  onTap: _isLoading ? null : () => _registerAndNavigate('customer'),
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: notifier.borderColor,
                        width: 0.5,
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.black,
                              width: 2,
                            ),
                          ),
                          child: Icon(
                            Icons.person_outline,
                            size: 30,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Customer",
                                style: GoogleFonts.manrope(
                                  color: notifier.mainTextColor,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                "Book appointments and discover beauty services",
                                style: GoogleFonts.manrope(
                                  color: notifier.descriptionText,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.arrow_forward_ios,
                          size: 20,
                          color: notifier.descriptionText,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                // Business Option
                GestureDetector(
                  onTap: _isLoading ? null : () => _registerAndNavigate('business'),
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.black,
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: notifier.primaryColor,
                              width: 2,
                            ),
                          ),
                          child: Icon(
                            Icons.business_outlined,
                            size: 30,
                            color: notifier.primaryColor,
                          ),
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Business",
                                style: GoogleFonts.manrope(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                "List your services and manage appointments",
                                style: GoogleFonts.manrope(
                                  color: Colors.white.withOpacity(0.7),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.arrow_forward_ios,
                          size: 20,
                          color: Colors.white,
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
}

