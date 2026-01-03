import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:salontreand/Create%20New%20Account/sign_up.dart';
import 'package:salontreand/Create%20New%20Account/signinwithphone.dart';
import 'package:salontreand/Variables/dark_light_color.dart';
import 'package:salontreand/services/api_service.dart';

import '../bottomnavigationbar.dart';
import '../business_bottom_navigation_bar.dart';
import 'forgetpassbyemail.dart';
import 'forgetpassbyphone.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  late ColorProvider notifier;
  int? selectedIndex = 0;
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleSignIn() async {
    if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please fill in all fields'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final response = await ApiService.login(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );

      // Login successful - navigate to appropriate home based on user type
      if (mounted) {
        final userType = response['user']?['user_type']?.toString() ?? 'customer';
        // Check if user has business status (can be 'business' or 'customer,business')
        final isBusiness = userType == 'business' || userType.contains('business');
        
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => isBusiness 
                ? const BusinessBottomBar() 
                : const BottomBar(),
          ),
        );
      }
    } on ApiException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(e.message),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('An error occurred. Please try again.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    notifier = Provider.of(context, listen: true);
    return Scaffold(
      backgroundColor: notifier.getBackgroundColor,
      appBar: PreferredSize(
        preferredSize:
            Size.fromHeight(MediaQuery.of(context).size.height * 0.065),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(8, 5, 8, 0),
          child: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () {
                    setState(() {
                      Navigator.pop(context);
                    });
                  },
                  child: Container(
                    width: 45,
                    height: 45,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      color: notifier.getBackgroundColor,
                      border:
                          Border.all(color: notifier.borderColor, width: 0.5),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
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
              ],
            ),
          ),
        ),
      ),
      body: SizedBox(
        height: MediaQuery.of(context).size.height * 0.92,
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Sign in ",
                  style: GoogleFonts.manrope(
                    color: notifier.mainTextColor,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 35),
                //-------------- Email Text Field --------------------------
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
                //-------------- Password Text Field --------------------------
                Padding(
                  padding: const EdgeInsets.only(left: 8, right: 8),
                  child: TextField(
                    controller: _passwordController,
                    obscureText: _obscurePassword,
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
                      suffixIcon: GestureDetector(
                        onTap: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        },
                        child: Icon(
                          _obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                          color: notifier.descriptionText,
                        ),
                      ),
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
                //-------------- Forget Password --------------------------
                Padding(
                  padding: const EdgeInsets.only(right: 12, top: 10),
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        openDilogeforForgetPassword();
                      });
                    },
                    child: Align(
                      alignment: Alignment.bottomRight,
                      child: Text(
                        "Forget your password?",
                        style: GoogleFonts.manrope(
                          fontWeight: FontWeight.w400,
                          fontSize: 15,
                          color: notifier.descriptionText,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 25),
                //--------------- Sign In Button ---------------------
                Padding(
                  padding: const EdgeInsets.only(left: 8, right: 8),
                  child: GestureDetector(
                    onTap: _isLoading ? null : _handleSignIn,
                    child: Container(
                      decoration: BoxDecoration(
                        color: _isLoading
                            ? notifier.primaryColor.withOpacity(0.6)
                            : notifier.primaryColor,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      height: 60,
                      width: double.maxFinite,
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
                                "Sign in",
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
                //--------------- Sign Up By Phone  ------------------
                Padding(
                  padding: const EdgeInsets.only(left: 8, right: 8),
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) {
                              return const SignInWithPhone();
                            },
                          ),
                        );
                      });
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      height: 60,
                      width: double.maxFinite,
                      child: Center(
                        child: Text(
                          "Sign up with phone number",
                          style: GoogleFonts.manrope(
                            color: notifier.mainTextColor,
                            fontWeight: FontWeight.w500,
                            fontSize: 17,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Container(
                      height: 0.5,
                      width: MediaQuery.of(context).size.width * 0.42,
                      color: notifier.descriptionText.withOpacity(0.80),
                    ),
                    Text(
                      "\t or \t",
                      style: GoogleFonts.manrope(
                        fontWeight: FontWeight.w500,
                        color: notifier.descriptionText.withOpacity(0.80),
                        fontSize: 18,
                      ),
                    ),
                    Container(
                      height: 0.5,
                      width: MediaQuery.of(context).size.width * 0.42,
                      color: notifier.descriptionText.withOpacity(0.80),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                //-------------- Google Button -----------------------
                Padding(
                  padding: const EdgeInsets.only(left: 8, right: 8, top: 10),
                  child: GestureDetector(
                    onTap: () {
                      setState(() {});
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        color: notifier.isDark
                            ? Colors.white.withOpacity(0.09)
                            : Colors.black,
                      ),
                      height: 60,
                      width: double.maxFinite,
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.only(left: 30.0, right: 10),
                          child: Row(
                            children: [
                              SvgPicture.asset(
                                "Assets/Svgs/Icon-google.svg",
                                width: 28,
                                height: 28,
                              ),
                              const SizedBox(width: 10),
                              Text(
                                "Continue with Google",
                                style: GoogleFonts.manrope(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 18,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                //-------------- Facebook Button ---------------------
                Padding(
                  padding: const EdgeInsets.only(left: 8, right: 8, top: 10),
                  child: GestureDetector(
                    onTap: () {
                      setState(() {});
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        color: notifier.isDark
                            ? Colors.white.withOpacity(0.09)
                            : Colors.black,
                      ),
                      height: 60,
                      width: double.maxFinite,
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.only(left: 30.0, right: 10),
                          child: Row(
                            children: [
                              SvgPicture.asset(
                                "Assets/Svgs/Icon-facebook.svg",
                                width: 28,
                                height: 28,
                              ),
                              const SizedBox(width: 10),
                              Text(
                                "Continue with Facebook",
                                style: GoogleFonts.manrope(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 18,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                //-------------- Apple Button ------------------------
                Padding(
                  padding: const EdgeInsets.only(left: 8, right: 8, top: 10),
                  child: GestureDetector(
                    onTap: () {
                      setState(() {});
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        color: notifier.isDark
                            ? Colors.white.withOpacity(0.09)
                            : Colors.black,
                      ),
                      height: 60,
                      width: double.maxFinite,
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.only(left: 30.0, right: 10),
                          child: Row(
                            children: [
                              SvgPicture.asset(
                                "Assets/Svgs/Icon-apple.svg",
                                width: 28,
                                height: 28,
                              ),
                              const SizedBox(width: 10),
                              Text(
                                "Continue with Apple",
                                style: GoogleFonts.manrope(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 18,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 25),
                Padding(
                  padding: const EdgeInsets.only(bottom: 10.0),
                  child: InkWell(
                    onTap: () {
                      setState(
                            () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) {
                                return const SignUpPage();
                              },
                            ),
                          );
                        },
                      );
                    },
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Don't have an account? ",
                          style: GoogleFonts.manrope(
                            color: notifier.descriptionText,
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            letterSpacing: 0.5,
                          ),
                        ),
                        Text(
                          " Sign up ",
                          style: GoogleFonts.manrope(
                            color: notifier.mainTextColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            letterSpacing: 0.5,
                          ),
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

  Future openDilogeforForgetPassword() {
    return showDialog(
      context: context,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.only(left: 8, right: 8),
          child: StatefulBuilder(
            builder: (context, setState) {
              return AlertDialog(
                contentPadding: const EdgeInsets.all(0),
                // actionsPadding: EdgeInsets.all(0),
                insetPadding: EdgeInsets.zero,
                backgroundColor: notifier.isDark ? Colors.black : Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30)),
                title: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Align(
                      alignment: Alignment.topRight,
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            Navigator.pop(context);
                          });
                        },
                        child: Icon(
                          Icons.close,
                          color: notifier.mainTextColor,
                        ),
                      ),
                    ),
                    Text(
                      "Forgot password",
                      style: GoogleFonts.manrope(
                        fontSize: 18,
                        color: notifier.mainTextColor,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "Select which contact details should we use to reset your password",
                      style: GoogleFonts.manrope(
                        fontSize: 16,
                        color: notifier.descriptionText,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
                actions: [
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedIndex = 0; // Set selected index to 0
                              Navigator.pop(context);
                              Navigator.push(context, MaterialPageRoute(
                                builder: (context) {
                                  return const ForgetByEmail();
                                },
                              ));
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 42, vertical: 20),
                            margin: const EdgeInsets.symmetric(
                                vertical: 5, horizontal: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(
                                  color: notifier.borderColor, width: 0.5),
                            ),
                            child: Column(
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    color: selectedIndex == 0
                                        ? notifier.primaryColor
                                        : const Color(0xffF8F8F8),
                                    shape: BoxShape.circle,
                                  ),
                                  padding: const EdgeInsets.all(30),
                                  child: SvgPicture.asset(
                                    "Assets/Svgs/Email_Icons.svg",
                                    colorFilter: ColorFilter.mode(
                                      selectedIndex == 0
                                          ? Colors.white
                                          : Colors.black,
                                      BlendMode
                                          .srcIn, // Use srcIn to apply the color effectively
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 20),
                                Text(
                                  "Via Email",
                                  style: GoogleFonts.manrope(
                                    fontSize: 18,
                                    color: selectedIndex == 0
                                        ? notifier.mainTextColor
                                        : notifier.descriptionText,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedIndex = 1;
                              Navigator.pop(context);
                              Navigator.push(context, MaterialPageRoute(
                                builder: (context) {
                                  return const ForgetByPhone();
                                },
                              ));
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 42, vertical: 20),
                            margin: const EdgeInsets.symmetric(
                                vertical: 5, horizontal: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(
                                  color: notifier.borderColor, width: 0.5),
                            ),
                            child: Column(
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    color: selectedIndex == 1
                                        ? notifier.primaryColor
                                        : const Color(0xffF8F8F8),
                                    shape: BoxShape.circle,
                                  ),
                                  padding: const EdgeInsets.all(30),
                                  child: SvgPicture.asset(
                                    "Assets/Svgs/phone-icon.svg",
                                    colorFilter: ColorFilter.mode(
                                      selectedIndex == 1
                                          ? Colors.white
                                          : Colors.black,
                                      BlendMode
                                          .srcIn, // Use srcIn to apply the color effectively
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 20),
                                Text(
                                  "Via SMS",
                                  style: GoogleFonts.manrope(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                    color: selectedIndex == 1
                                        ? notifier.mainTextColor
                                        : notifier.descriptionText,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        );
      },
    );
  }
}
