import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'Variables/dark_light_color.dart';
import 'walkthrough01.dart';
import 'services/auth_service.dart';
import 'bottomnavigationbar.dart';
import 'business_bottom_navigation_bar.dart';

class SplaceScreen02 extends StatefulWidget {
  const SplaceScreen02({super.key});

  @override
  State<SplaceScreen02> createState() => _SplaceScreen02State();
}

class _SplaceScreen02State extends State<SplaceScreen02> {
  @override
  void initState() {
    super.initState();
    _checkAuthAndNavigate();
  }

  void _checkAuthAndNavigate() async {
    // Wait for splash screen duration
    await Future.delayed(const Duration(seconds: 3));
    
    if (!mounted) return;

    // Check if user is already logged in
    final isLoggedIn = await AuthService.isLoggedIn();
    
    if (isLoggedIn) {
      // User is logged in - get user type and navigate to appropriate home screen
      final userType = await AuthService.getUserType();
      
      if (mounted) {
        // Check if user has business status (can be 'business' or 'customer,business')
        final isBusiness = userType != null && 
            (userType == 'business' || userType.contains('business'));
        
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => isBusiness 
                ? const BusinessBottomBar() 
                : const BottomBar(),
          ),
        );
      }
    } else {
      // User is not logged in - go to walkthrough/boarding
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const BoardingPage(),
          ),
        );
      }
    }
  }

  late ColorProvider notifier;

  @override
  Widget build(BuildContext context) {
    notifier = Provider.of(context, listen: true);
    return Scaffold(
      backgroundColor: notifier.primaryColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 70,
              width: double.maxFinite,
              child: Center(
                child: SvgPicture.asset(
                  "Assets/Image/main_logo.svg",
                  width: 80,
                  height: 70,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 5),
            Text(
              "BeautyNest AI",
              style: GoogleFonts.inter(
                fontWeight: FontWeight.w400,
                fontSize: 35,
                color: Colors.black,
              ),
            ),
            Text(
              "Where innovation meets elegance".toUpperCase(),
              style: GoogleFonts.inter(
                fontWeight: FontWeight.w400,
                fontSize: 12,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
