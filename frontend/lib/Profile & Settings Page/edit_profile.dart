import 'dart:developer';

import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../Variables/dark_light_color.dart';

class EditProfile extends StatefulWidget {
  const EditProfile({super.key});

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  late ColorProvider notifier;
  String countryCode = "";
  String _flagEmoji = '🇺🇸';

  @override
  Widget build(BuildContext context) {
    notifier = Provider.of<ColorProvider>(context, listen: true);
    return Scaffold(
      backgroundColor: notifier.getBackgroundColor,
      appBar: AppBar(
        backgroundColor: notifier.getBackgroundColor,
        elevation: 0,
        leadingWidth: 300,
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
                      width: 1,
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
              "Edit profile",
              style: GoogleFonts.manrope(
                color: notifier.mainTextColor,
                fontWeight: FontWeight.w700,
                fontSize: 18,
              ),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              Center(
                child: Container(
                  height: 140,
                  width: 140,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.green,
                    border: Border.all(
                      color: notifier.isDark ? Colors.black54 : Colors.white,
                      width: 4,
                    ),
                    image: const DecorationImage(
                      image: AssetImage("Assets/Image/amelia_kerr.jpg"),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(10, 80, 10, 0),
                        child: Container(
                          height: 40,
                          width: 40,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              width: 2.5,
                              color:
                                  notifier.isDark ? Colors.black : Colors.white,
                            ),
                            color:
                                notifier.isDark ? Colors.black87 : Colors.black,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(5.0),
                            child: Center(
                              child: SvgPicture.asset(
                                "Assets/Svgs/camera.svg",
                                width: 20,
                                height: 20,
                               colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 40),
              //---------------------- Name Container -------------------------
              Container(
                height: 58,
                width: double.maxFinite,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(60),
                  border: Border.all(
                    width: 0.5,
                    color: notifier.borderColor,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(left: 15.0),
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        "Assets/Svgs/Person.svg",
                        width: 25,
                        height: 25,
                        colorFilter: ColorFilter.mode(
                          notifier.mainTextColor,
                          BlendMode.srcIn,
                        ),
                      ),
                      const SizedBox(width: 10),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.80,
                        child: TextField(
                          style: GoogleFonts.manrope(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                            color: notifier.mainTextColor,
                          ),
                          decoration: InputDecoration(
                            contentPadding: EdgeInsets.zero,
                            border: InputBorder.none,
                            hintStyle: GoogleFonts.manrope(
                              color: notifier.descriptionText,
                              fontSize: 17,
                              fontWeight: FontWeight.w500,
                            ),
                            hintText: "Name",
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
              //---------------------- Email Container -------------------------
              Container(
                height: 58,
                width: double.maxFinite,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(60),
                  border: Border.all(
                    width: 0.5,
                    color: notifier.borderColor,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(left: 15.0),
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        "Assets/Svgs/Email.svg",
                        width: 25,
                        height: 25,
                        colorFilter: ColorFilter.mode(
                          notifier.mainTextColor,
                          BlendMode.srcIn,
                        ),
                      ),
                      const SizedBox(width: 10),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.80,
                        child: TextField(
                          style: GoogleFonts.manrope(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                            color: notifier.mainTextColor,
                          ),
                          decoration: InputDecoration(
                            contentPadding: EdgeInsets.zero,
                            border: InputBorder.none,
                            hintStyle: GoogleFonts.manrope(
                              color: notifier.descriptionText,
                              fontSize: 17,
                              fontWeight: FontWeight.w500,
                            ),
                            hintText: "Email",
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
              //---------------------- Phone Container -------------------------
              Container(
                height: 58,
                width: double.maxFinite,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(60),
                  border: Border.all(
                    width: 0.5,
                    color: notifier.borderColor,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(left: 15.0),
                  child: Row(
                    children: [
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
                              textStyle: GoogleFonts.manrope(
                                  fontSize: 18, color: Colors.blueGrey),
                              bottomSheetHeight:
                                  MediaQuery.of(context).size.height * 0.80,
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(20.0),
                                topRight: Radius.circular(20.0),
                              ),
                              inputDecoration: InputDecoration(
                                hintText: 'Search Your Country',
                                prefixIcon: const Icon(CupertinoIcons.search),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30),
                                  borderSide: BorderSide(
                                      color: notifier.borderColor
                                          .withOpacity(0.80),),
                                ),
                              ),
                            ),
                            onSelect: (Country country) {
                              setState(() {
                                _flagEmoji =
                                    country.flagEmoji;
                              });
                            },
                          );
                        },
                        child: Center(
                          child: Text(
                            _flagEmoji,
                            style: const TextStyle(fontSize: 25),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        height: 15,
                        width: 0.5,
                        color: notifier.borderColor,
                      ),
                      const SizedBox(width: 10),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.75,
                        child: TextField(
                          style: GoogleFonts.manrope(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                            color: notifier.mainTextColor,
                          ),
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            contentPadding: EdgeInsets.zero,
                            border: InputBorder.none,
                            hintStyle: GoogleFonts.manrope(
                              color: notifier.descriptionText,
                              fontSize: 17,
                              fontWeight: FontWeight.w500,
                            ),
                            hintText: "Phone number",
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
              //---------------------- Gender Container -------------------------
              _genderPicker(),
              //-------------------- Birth-Date Container ---------------------
              const SizedBox(height: 10),
              Container(
                height: 58,
                width: double.maxFinite,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(60),
                  border: Border.all(
                    width: 0.5,
                    color: notifier.borderColor,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(left: 15.0),
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        "Assets/Svgs/Calender Icon.svg",
                        width: 25,
                        height: 25,
                        colorFilter: ColorFilter.mode(
                          notifier.mainTextColor,
                          BlendMode.srcIn,
                        ),
                      ),
                      const SizedBox(width: 10),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.80,
                        child: TextField(
                          keyboardType: TextInputType.datetime,
                          style: GoogleFonts.manrope(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                            color: notifier.mainTextColor,
                          ),
                          decoration: InputDecoration(
                            contentPadding: EdgeInsets.zero,
                            border: InputBorder.none,
                            hintStyle: GoogleFonts.manrope(
                              color: notifier.descriptionText,
                              fontSize: 17,
                              fontWeight: FontWeight.w500,
                            ),
                            hintText: "Birth of date",
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
              //---------------------- Address Container -------------------------
              Padding(
                padding: MediaQuery.viewInsetsOf(context),
                child: Container(
                  height: 58,
                  width: double.maxFinite,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(60),
                    border: Border.all(
                      width: 0.5,
                      color: notifier.borderColor,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 15.0),
                    child: Row(
                      children: [
                        SvgPicture.asset(
                          "Assets/Svgs/location-01.svg",
                          width: 25,
                          height: 25,
                          colorFilter: ColorFilter.mode(
                            notifier.mainTextColor,
                            BlendMode.srcIn,
                          ),
                        ),
                        const SizedBox(width: 10),
                        SizedBox(
                          width: MediaQuery.of(context).size.width * 0.80,
                          child: TextField(
                            style: GoogleFonts.manrope(
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                              color: notifier.mainTextColor,
                            ),
                            decoration: InputDecoration(
                              contentPadding: EdgeInsets.zero,
                              border: InputBorder.none,
                              hintStyle: GoogleFonts.manrope(
                                color: notifier.descriptionText,
                                fontSize: 17,
                                fontWeight: FontWeight.w500,
                              ),
                              hintText: "Address",
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(12, 0, 12, 20),
        child: GestureDetector(
          onTap: () {
            setState(() {
              Navigator.pop(context);
            });
          },
          child: Container(
            height: 57,
            width: double.maxFinite,
            decoration: BoxDecoration(
              color: notifier.primaryColor,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Center(
              child: Text(
                "Save changes",
                style: GoogleFonts.manrope(
                  color: Colors.black,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _genderPicker() {
    return Container(
      width: double.infinity,
      height: 58,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        border: Border.all(
          color: notifier.borderColor,
          style: BorderStyle.solid,
          width: 0.5,
        ),
      ),
      child: CustomDropdown<String>(
        decoration: CustomDropdownDecoration(
          hintStyle: GoogleFonts.plusJakartaSans(
            color: notifier.descriptionText,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
          prefixIcon: SvgPicture.asset(
            "Assets/Svgs/gender_pick.svg",
            colorFilter: ColorFilter.mode(
              notifier.mainTextColor,
              BlendMode.srcIn,
            ),
          ),
          closedSuffixIcon: SvgPicture.asset("Assets/Svgs/arrow-down.svg",
              colorFilter:
                  ColorFilter.mode(notifier.mainTextColor, BlendMode.srcIn)),
          expandedSuffixIcon: const Icon(
            Icons.keyboard_arrow_up_outlined,
            size: 30,
          ),
          expandedBorderRadius: BorderRadius.circular(10),
          expandedFillColor: notifier.getBackgroundColor,
          closedFillColor: Colors.transparent,
          headerStyle: GoogleFonts.plusJakartaSans(
            color: notifier.mainTextColor,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
          listItemStyle: GoogleFonts.plusJakartaSans(
            color: notifier.mainTextColor,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        hintText: 'Select Gender',
        items: const [
          'Male',
          'Female',
          'Other',
        ],
        onChanged: (value) {
          setState(() {});
          log('Selected value: $value');
        },
      ),
    );
  }
}
