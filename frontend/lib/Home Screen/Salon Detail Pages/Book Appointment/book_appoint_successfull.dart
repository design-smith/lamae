import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:salontreand/Variables/dark_light_color.dart';

import '../../../bottomnavigationbar.dart';

class BookAppointSuccessful extends StatefulWidget {
  const BookAppointSuccessful({super.key});

  @override
  State<BookAppointSuccessful> createState() => _BookAppointSuccessfulState();
}

class _BookAppointSuccessfulState extends State<BookAppointSuccessful> {
  late ColorProvider notifier;
  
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
                    "Booking successfully",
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
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const SizedBox(height: 30),
            SizedBox(
              child: Column(
                children: [
                  Center(
                    child: Container(
                      height: 65,
                      width: 65,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: notifier.primaryColor,
                        border: Border.all(
                          width: 6,
                          strokeAlign: BorderSide.strokeAlignOutside,
                          color: const Color(0xffB3FF78).withOpacity(0.50),
                        ),
                      ),
                      child: Center(
                        child: SvgPicture.asset("Assets/Svgs/Tick_double.svg"),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.80,
                    child: Text(
                      "Your appointment booking is successfully.",
                      style: GoogleFonts.manrope(
                        color: notifier.mainTextColor,
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: 330,
                    child: Text(
                      "You can view the appointment booking info in the “Appointment” section.",
                      style: GoogleFonts.manrope(
                        color: notifier.descriptionText,
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 50),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Container(
                height: 200,
                width: double.maxFinite,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: notifier.borderColor,
                    width: 0.5,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            "ID:",
                            style: GoogleFonts.manrope(
                              fontWeight: FontWeight.w500,
                              color: notifier.descriptionText,
                              fontSize: 15,
                              letterSpacing: 1,
                            ),
                          ),
                          Text(
                            "#654321",
                            style: GoogleFonts.manrope(
                              fontWeight: FontWeight.w500,
                              color: notifier.mainTextColor,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      Text(
                        "Lotus Salon",
                        style: GoogleFonts.manrope(
                          fontWeight: FontWeight.w700,
                          color: notifier.mainTextColor,
                          fontSize: 18,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        "1901 Thornridge Cir. Shiloh, Hawaii 81063",
                        style: GoogleFonts.manrope(
                          fontWeight: FontWeight.w500,
                          color: notifier.descriptionText,
                          fontSize: 15,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(0, 20, 0, 10),
                        child: Container(
                          height: 0.5,
                          width: double.maxFinite,
                          color: notifier.borderColor,
                        ),
                      ),
                      Container(
                        width: double.maxFinite,
                        height: 60,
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
                                  color: notifier.primaryColor,
                                  shape: BoxShape.circle),
                              child: Center(
                                child: Image.asset(
                                  "Assets/Image/category-01.png",
                                  height: 23,
                                  width: 23,
                                ),
                              ),
                            ),
                            title: Row(
                              children: [
                                Text(
                                  "Hair Cut",
                                  // Replace with dynamic title if needed
                                  style: GoogleFonts.manrope(
                                    color: notifier.mainTextColor,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 16,
                                  ),
                                ),
                                const Spacer(),
                                Text(
                                  "\$5.00",
                                  style: GoogleFonts.manrope(
                                    color: notifier.mainTextColor,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                            subtitle: SizedBox(
                              width: MediaQuery.of(context).size.width * 0.90,
                              child: Padding(
                                padding: const EdgeInsets.only(top: 2),
                                child: Row(
                                  children: [
                                    SvgPicture.asset(
                                      "Assets/Svgs/clock-icon.svg",
                                      height: 15,
                                      width: 15,
                                      colorFilter: ColorFilter.mode(
                                          notifier.mainTextColor,
                                          BlendMode.srcIn),
                                    ),
                                    const SizedBox(width: 5),
                                    Text(
                                      "02:30 pm - 05 Jun,2024",
                                      // Replace with dynamic subtitle if needed
                                      style: GoogleFonts.manrope(
                                        color: notifier.descriptionText,
                                        fontWeight: FontWeight.w400,
                                        fontSize: 15,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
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
                ),
              ),
            ),
            const SizedBox(height: 50),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Padding(
        padding: const EdgeInsets.all(10.0),
        child: GestureDetector(
          onTap: () {
            setState(
              () {
                Navigator.pushReplacement(context, MaterialPageRoute(
                  builder: (context) {
                    return const BottomBar();
                  },
                ));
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
                    width: MediaQuery.of(context).size.width * 0.14,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          notifier.primaryColor,
                          const Color(0xfff8f8f8),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 8, 10, 5),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(
                      "Book Appointment",
                      style: GoogleFonts.manrope(
                        fontSize: 12,
                        color: notifier.mainTextColor,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Text(
                      "Payment",
                      style: GoogleFonts.manrope(
                        fontSize: 12,
                        color: notifier.mainTextColor,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Text(
                      "Booking Successfully",
                      style: GoogleFonts.manrope(
                        fontSize: 12,
                        color: notifier.mainTextColor,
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
    );
  }
}
