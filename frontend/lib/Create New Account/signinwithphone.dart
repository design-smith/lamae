import 'package:country_picker/country_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:salontreand/Create%20New%20Account/verifycode.dart';

import '../Variables/dark_light_color.dart';

class SignInWithPhone extends StatefulWidget {
  const SignInWithPhone({super.key});

  @override
  State<SignInWithPhone> createState() => _SignInWithPhoneState();
}

class _SignInWithPhoneState extends State<SignInWithPhone> {
  TextEditingController phoneNumberController = TextEditingController();

  String countryCode = "";
  String _flagEmoji = '🇺🇸';

  late ColorProvider notifier;
  bool _isChecked = false;
  bool _isPhoneNumberFilled = false;

  String _phoneNumber = '';

  bool get _isPhoneNumberValid =>
      _phoneNumber.length > 6 && _phoneNumber.length <= 10; // Check validity

  void _updatePhoneNumber(String value) {
    setState(() {
      _phoneNumber = value; // Update phone number
      _isPhoneNumberFilled = _phoneNumber.isNotEmpty;
    });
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
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Your phone!",
                style: GoogleFonts.manrope(
                  color: notifier.mainTextColor,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "You will receive a 4 digit code for phone verification number",
                style: GoogleFonts.manrope(
                  color: notifier.descriptionText,
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 35),
              phonenumbertextfield(),
              const SizedBox(height: 15),
              validationMethod(),
              const SizedBox(height: 30),
              //--------------------- Sign in Button ---------------------------
              Padding(
                padding: const EdgeInsets.only(left: 8, right: 8),
                child: GestureDetector(
                  onTap: _isPhoneNumberValid && _isChecked == true
                      ? () {
                          setState(() {
                            Navigator.push(context, MaterialPageRoute(
                              builder: (context) {
                                return  VerifyCode(phoneNumber: phoneNumberController.text);
                              },
                            ));
                          });
                        }
                      : null,
                  child: Container(
                    decoration: BoxDecoration(
                      color: _isPhoneNumberValid
                          ? notifier.primaryColor
                          : notifier.descriptionText.withOpacity(0.10),
                      // Change button color
                      borderRadius: BorderRadius.circular(30),
                    ),
                    height: 60,
                    width: double.maxFinite,
                    child: Center(
                      child: Text(
                        "Sign up",
                        style: GoogleFonts.manrope(
                          color: _isPhoneNumberValid
                              ? Colors.black
                              : Colors.grey, // Change text color
                          fontWeight: FontWeight.w700,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              if (!_isPhoneNumberFilled) otherwaytosignin(),
            ],
          ),
        ),
      ),
    );
  }

  Widget otherwaytosignin() {
    return SizedBox(
      child: Column(
        children: [
          const SizedBox(height: 40),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Container(
                height: 0.5,
                width: MediaQuery.of(context).size.width * 0.40,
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
                width: MediaQuery.of(context).size.width * 0.40,
                color: notifier.descriptionText.withOpacity(0.80),
              ),
            ],
          ),
          const SizedBox(height: 20),
          //-------------- Google Button ----------------
          Padding(
            padding: const EdgeInsets.only(left: 8, right: 8, top: 10),
            child: GestureDetector(
              onTap: () {
                setState(() {});
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  color: notifier.isDark ? notifier.descriptionText.withOpacity(0.10) : Colors.black,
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
          //-------------- Facebook Button ----------------
          Padding(
            padding: const EdgeInsets.only(left: 8, right: 8, top: 10),
            child: GestureDetector(
              onTap: () {
                setState(() {});
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  color: notifier.isDark ? notifier.descriptionText.withOpacity(0.10) : Colors.black,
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
          //-------------- Apple Button ----------------
          Padding(
            padding: const EdgeInsets.only(left: 8, right: 8, top: 10),
            child: GestureDetector(
              onTap: () {
                setState(() {});
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  color: notifier.isDark ? notifier.descriptionText.withOpacity(0.10) : Colors.black,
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
        ],
      ),
    );
  }

  Widget phonenumbertextfield() {
    return Padding(
      padding: const EdgeInsets.only(left: 4, right: 4),
      child: Container(
        height: 60,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50),
          border: Border.all(
            color: _phoneNumber.isNotEmpty
                ? (_isPhoneNumberValid ? notifier.borderColor : Colors.red)
                : notifier.borderColor,
            width: 0.5,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: Row(
                children: [
                  const Padding(padding: EdgeInsets.only(left: 15)),
                  GestureDetector(
                    onTap: () {
                      showCountryPicker(
                        showWorldWide: true,
                        context: context,
                        countryListTheme: CountryListThemeData(
                          flagSize: 35,
                          searchTextStyle: GoogleFonts.manrope(
                            color: notifier.mainTextColor,
                            fontWeight: FontWeight.w500,
                            fontSize: 18,
                          ),
                          backgroundColor: notifier.getBackgroundColor,
                          textStyle:  GoogleFonts.manrope(fontSize: 18, color: Colors.blueGrey),
                          bottomSheetHeight: MediaQuery.of(context).size.height*0.80, // Adjust as needed
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(20.0),
                            topRight: Radius.circular(20.0),
                          ),
                          inputDecoration: InputDecoration(
                            // labelText: 'Search',
                            hintText: 'Search Your Country',
                            prefixIcon: const Icon(CupertinoIcons.search),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide: BorderSide(color: notifier.borderColor.withOpacity(0.80)),
                            ),
                          ),
                        ),
                        onSelect: (Country country) {
                          setState(() {
                            _flagEmoji = country.flagEmoji; // Update the flag emoji
                          });
                        },
                      );
                    },
                    child: SizedBox(
                      height: 35,
                      width: 35,
                      // decoration: BoxDecoration(
                      //   border: Border.all(color: Colors.black87, width: 1),
                      //   borderRadius: BorderRadius.circular(50),
                      // ),
                      child: Center(
                        child: Text(
                          _flagEmoji,
                          style: const TextStyle(fontSize: 25),
                        ),
                      ),
                    ),
                  ),
                  const Padding(padding: EdgeInsets.only(left: 10)),
                  Container(
                    height: 15,
                    width: 1.5,
                    decoration: BoxDecoration(
                      color: _phoneNumber.isNotEmpty
                          ? (_isPhoneNumberValid ? notifier.mainTextColor.withOpacity(0.70) : Colors.red)
                          : notifier.borderColor,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ],
              ),
            ),
            const Padding(padding: EdgeInsets.only(left: 15)),
            Expanded(
              child: Center(
                child: TextField(
                  controller: phoneNumberController,
                  keyboardType: TextInputType.number,
                  style: GoogleFonts.manrope(
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                    color: _phoneNumber.isNotEmpty
                        ? (_isPhoneNumberValid ? notifier.mainTextColor : Colors.red)
                        : notifier.borderColor,
                  ),
                  textAlign: TextAlign.start,
                  onChanged: _updatePhoneNumber,
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.all(0),
                    border: InputBorder.none,
                    hintText: "Phone number",
                    hintStyle: TextStyle(
                      color: notifier.descriptionText,
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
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

  Widget validationMethod() {
    return SizedBox(
      child: _phoneNumber.isEmpty
          ? Container() // Display nothing when the phone number is empty
          : !_isPhoneNumberValid
              ? Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: Text(
                    " ⓘ Please enter a valid phone number",
                    style: GoogleFonts.manrope(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.red,
                    ),
                  ),
                )
              : Row(
                  children: [
                    Checkbox(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                      checkColor: Colors.white,
                      side: BorderSide(
                        color: notifier.descriptionText,
                        width: 1,
                      ),
                      activeColor: notifier.primaryColor,
                      value: _isChecked,
                      onChanged: (value) {
                        setState(() {
                          _isChecked = value!; // Toggle checkbox state
                        });
                      },
                    ),
                    Text(
                      "I agree with ",
                      style: GoogleFonts.manrope(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: notifier.descriptionText,
                      ),
                    ),
                    Text(
                      "Terms and Privacy",
                      style: GoogleFonts.manrope(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: notifier.mainTextColor,
                      ),
                    ),
                  ],
                ),
    );
  }
}
