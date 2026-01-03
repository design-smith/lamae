import 'package:blur/blur.dart';
import 'package:flutter/material.dart';
import 'package:flutter_pannable_rating_bar/flutter_pannable_rating_bar.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:salontreand/Variables/dark_light_color.dart';

import 'book_appoint_successfull.dart';

class BookAppointPayment extends StatefulWidget {
  const BookAppointPayment({super.key});

  @override
  State<BookAppointPayment> createState() => _BookAppointPaymentState();
}

class _BookAppointPaymentState extends State<BookAppointPayment> {
  late ColorProvider notifier;
  int? selectedIndex;

  double rating = 4.0; // Initial rating

  void updateRating(double value) {
    setState(() {
      rating = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    notifier = Provider.of<ColorProvider>(context, listen: true);
    return Scaffold(
      backgroundColor: notifier.getBackgroundColor,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(160),
        child: Padding(
          padding: const EdgeInsets.only(top: 40),
          child: Column(
            children: [
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          Navigator.pop(context);
                        });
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
                            height: 25,
                            width: 25,
                            colorFilter: ColorFilter.mode(
                              notifier.mainTextColor,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 3),
                  Text(
                    "Payment",
                    style: GoogleFonts.manrope(
                      color: notifier.mainTextColor,
                      fontWeight: FontWeight.w700,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              _timeProcessContainer(context),
            ],
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 50),
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _showContainBox(),
              const SizedBox(height: 20),
              Text(
                "Service",
                style: GoogleFonts.manrope(
                  color: notifier.mainTextColor,
                  fontWeight: FontWeight.w700,
                  fontSize: 18,
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(0, 2, 0, 2),
                child: Container(
                  width: double.maxFinite,
                  height: 75,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    // Change color if selected
                  ),
                  child: Center(
                    child: ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          border: Border.all(
                              color: notifier.borderColor, width: 0.5),
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: Center(
                          child: Image.asset(
                            height: 22,
                            width: 22,
                            "Assets/Image/category-01.png",
                            color: notifier.mainTextColor,
                          ),
                        ),
                      ),
                      title: Text(
                        "Hair Cut",
                        // Replace with dynamic title if needed
                        style: GoogleFonts.manrope(
                          color: notifier.mainTextColor,
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                        ),
                      ),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 3),
                        child: Row(
                          children: [
                            SvgPicture.asset(
                              "Assets/Svgs/clock-icon.svg",
                              height: 15,
                              width: 15,
                              colorFilter: ColorFilter.mode(
                                  notifier.mainTextColor, BlendMode.srcIn),
                            ),
                            const SizedBox(width: 3),
                            Text(
                              "02:30 pm - 05 Jun,2024",
                              // Replace with dynamic subtitle if needed
                              style: GoogleFonts.manrope(
                                color: notifier.descriptionText,
                                fontWeight: FontWeight.w400,
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                      ),
                      trailing: Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: Text(
                          "\$5.00",
                          style: GoogleFonts.manrope(
                            color: notifier.mainTextColor,
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(0, 10, 0, 20),
                child: Container(
                  width: double.maxFinite,
                  height: 0.5,
                  color: notifier.borderColor,
                ),
              ),
              Text(
                "Payment method",
                style: GoogleFonts.manrope(
                  color: notifier.mainTextColor,
                  fontWeight: FontWeight.w700,
                  fontSize: 18,
                ),
              ),
              const SizedBox(height: 15),
              _paymentMethods(),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Padding(
        padding: const EdgeInsets.all(10.0),
        child: GestureDetector(
          onTap: () {
            setState(
              () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return const BookAppointSuccessful();
                    },
                  ),
                );
              },
            );
          },
          child: Container(
            width: double.maxFinite,
            height: 60,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(50),
              color: notifier.primaryColor,
            ),
            child: Center(
              child: Text(
                "Continue",
                style: GoogleFonts.manrope(
                  color: Colors.black,
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _timeProcessContainer(context) {
    return Container(
      width: double.maxFinite,
      height: 75,
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [
          Colors.grey.withOpacity(0.10),
          Colors.grey.withOpacity(0.10),
          Colors.grey.withOpacity(0.10),
        ]),
      ),
      child: Padding(
        padding: const EdgeInsets.all(5.0),
        child: Center(
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    height: 4,
                    width: MediaQuery.of(context).size.width * 0.12,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          const Color(0xfff8f8f8),
                          notifier.primaryColor,
                        ],
                      ),
                    ),
                  ),
                  Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: notifier.primaryColor,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white,
                        width: 2,
                      ),
                    ),
                    child: Center(
                      child: SvgPicture.asset(
                        "Assets/Svgs/True_Icon.svg",
                        colorFilter: const ColorFilter.mode(
                          Colors.white,
                          BlendMode
                              .srcIn, // Use srcIn to apply the color effectively
                        ),
                        height: 10,
                        width: 10,
                      ),
                    ),
                  ),
                  Container(
                    height: 4,
                    width: MediaQuery.of(context).size.width * 0.23,
                    color: notifier.primaryColor,
                  ),
                  Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: notifier.primaryColor,
                      // color: notifier.borderColor.withOpacity(0.30),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white,
                        width: 2,
                      ),
                    ),
                    child: Center(
                      child: SvgPicture.asset(
                        "Assets/Svgs/True_Icon.svg",
                        colorFilter: const ColorFilter.mode(
                          Colors.white,
                          BlendMode
                              .srcIn, // Use srcIn to apply the color effectively
                        ),
                        height: 10,
                        width: 10,
                      ),
                    ),
                  ),
                  Container(
                    height: 4,
                    width: MediaQuery.of(context).size.width * 0.23,
                    color: notifier.primaryColor,
                  ),
                  Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      // color: notifier.primaryColor,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: notifier.borderColor.withOpacity(0.30),
                        width: 3,
                      ),
                    ),
                  ),
                  Container(
                    height: 4,
                    width: MediaQuery.of(context).size.width * 0.14,
                    color: notifier.borderColor.withOpacity(0.30),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(
                      "Book Appointment",
                      style: GoogleFonts.manrope(
                        color: notifier.mainTextColor,
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Text(
                      "Payment",
                      style: GoogleFonts.manrope(
                        color: notifier.descriptionText,
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Text(
                      "Booking Successfully",
                      style: GoogleFonts.manrope(
                        color: notifier.descriptionText,
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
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

  Widget _showContainBox() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
      child: Stack(
        children: [
          Container(
            width: double.maxFinite,
            height: 240,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              image: const DecorationImage(
                image: AssetImage("Assets/Image/salon-4.jpg"),
                fit: BoxFit.cover,
              ),
              border: Border.all(
                color: notifier.borderColor,
                width: 0.5,
                style: BorderStyle.solid,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.only(top: 145),
              child: Blur(
                colorOpacity: 0.50,
                blur: 18,
                overlay: Padding(
                  padding: const EdgeInsets.fromLTRB(10, 4, 10, 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            "Lotus Salon",
                            style: GoogleFonts.manrope(
                              color: Colors.black,
                              fontSize: 18,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 0.3,
                            ),
                          ),
                          const Spacer(),
                          PannableRatingBar(
                            rate: rating,
                            onChanged: (newRating) {
                              updateRating(
                                newRating,
                              ); // Update rating based on user input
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
                                  height: 15,
                                  width: 15,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 5),
                          Text(
                            '$rating',
                            style: GoogleFonts.manrope(
                              color: Colors.black,
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "1901 Thornridge Cir. Shiloh, Hawaii 81063",
                        style: GoogleFonts.manrope(
                          color: Colors.black,
                          fontSize: 15,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.watch_later_outlined,
                            size: 18,
                            color: Colors.black.withOpacity(0.60),
                          ),
                          const SizedBox(width: 3),
                          Text(
                            "8.5 min(4.6 km)",
                            style: GoogleFonts.manrope(
                              color: Colors.black,
                              fontSize: 15,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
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
            left: 360,
            top: 15,
            child: SvgPicture.asset(
              "Assets/Svgs/heart-icon.svg",
              height: 25,
              width: 25,
            ),
          ),
        ],
      ),
    );
  }

  Widget _paymentMethods() {
    return SizedBox(
      height: 200,
      width: double.maxFinite,
      child: Padding(
        padding: const EdgeInsets.only(right: 2.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // PayPal Container
            GestureDetector(
              onTap: () {
                setState(() {
                  selectedIndex = 0;
                });
              },
              child: Container(
                width: double.maxFinite,
                height: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(
                    width: 0.5,
                    color: selectedIndex == 0
                        ? notifier.mainTextColor
                        : notifier.borderColor,
                  ),
                ),
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 15, 0),
                      child: SvgPicture.asset("Assets/Svgs/payment_paypal.svg"),
                    ),
                    Text(
                      "PayPal",
                      style: GoogleFonts.manrope(
                        color: notifier.mainTextColor,
                        fontWeight: selectedIndex == 0
                            ? FontWeight.w800
                            : FontWeight.w500,
                        fontSize: 15,
                        letterSpacing: 0.3,
                      ),
                    ),
                    const Spacer(),
                    Checkbox(
                      activeColor: notifier.primaryColor,
                      side: BorderSide(width: 0.5, color: notifier.borderColor),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      value: selectedIndex == 0,
                      // Check if PayPal is selected
                      onChanged: (value) {
                        setState(() {
                          selectedIndex =
                              value! ? 0 : null; // Set PayPal as selected
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),
            // Master Card Container
            GestureDetector(
              onTap: () {
                setState(() {
                  selectedIndex = 1;
                });
              },
              child: Container(
                width: double.maxFinite,
                height: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(
                    width: 0.5,
                    color: selectedIndex == 1
                        ? notifier.mainTextColor
                        : notifier.borderColor,
                  ),
                ),
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 15, 0),
                      child:
                          SvgPicture.asset("Assets/Svgs/payment_mastercard.svg"),
                    ),
                    Text(
                      "Master card",
                      style: GoogleFonts.manrope(
                        color: notifier.mainTextColor,
                        fontWeight: selectedIndex == 1
                            ? FontWeight.w800
                            : FontWeight.w500,
                        fontSize: 15,
                        letterSpacing: 0.3,
                      ),
                    ),
                    const Spacer(),
                    Checkbox(
                      side: BorderSide(width: 0.5, color: notifier.borderColor),
                      activeColor: notifier.primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      value: selectedIndex == 1,
                      // Check if Master card is selected
                      onChanged: (value) {
                        setState(() {
                          selectedIndex =
                              value! ? 1 : null; // Set Master card as selected
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),
            // Visa Container
            GestureDetector(
              onTap: () {
                setState(() {
                  selectedIndex = 2;
                });
              },
              child: Container(
                width: double.maxFinite,
                height: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(
                    width: 0.5,
                    color: selectedIndex == 2
                        ? notifier.mainTextColor
                        : notifier.borderColor,
                  ),
                ),
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 15, 0),
                      child: SvgPicture.asset("Assets/Svgs/paymetn_visa.svg"),
                    ),
                    Text(
                      "Visa",
                      style: GoogleFonts.manrope(
                          color: notifier.mainTextColor,
                          fontWeight: selectedIndex == 2
                              ? FontWeight.w800
                              : FontWeight.w500,
                          fontSize: 15,
                          letterSpacing: 0.3),
                    ),
                    const Spacer(),
                    Checkbox(
                      side: BorderSide(width: 0.5, color: notifier.borderColor),
                      activeColor: notifier.primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      value: selectedIndex == 2,
                      // Check if Visa is selected
                      onChanged: (value) {
                        setState(() {
                          selectedIndex =
                              value! ? 2 : null; // Set Visa as selected
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
