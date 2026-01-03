import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../Variables/dark_light_color.dart';

class AddCard extends StatefulWidget {
  const AddCard({super.key});

  @override
  State<AddCard> createState() => _AddCardState();
}

class _AddCardState extends State<AddCard> {
  late ColorProvider notifier;
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    notifier = Provider.of<ColorProvider>(context, listen: true);
    return Scaffold(
      backgroundColor: notifier.getBackgroundColor,
      appBar: AppBar(
        backgroundColor: notifier.getBackgroundColor,
        elevation: 0,
        leadingWidth: 250,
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
                      width: 0.5,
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
              "Add card",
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
        padding: const EdgeInsets.fromLTRB(8, 0, 8, 5),
        child: Column(
          children: [
            const SizedBox(height: 30),
            Container(
              height: 60,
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
                      "Assets/Svgs/card_plus.svg",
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
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.zero,
                          border: InputBorder.none,
                          hintStyle: GoogleFonts.manrope(
                            color: notifier.descriptionText,
                            fontSize: 17,
                            fontWeight: FontWeight.w500,
                          ),
                          hintText: "Card number",
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            Container(
              height: 60,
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
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.zero,
                          border: InputBorder.none,
                          hintStyle: GoogleFonts.manrope(
                            color: notifier.descriptionText,
                            fontSize: 17,
                            fontWeight: FontWeight.w500,
                          ),
                          hintText: "Card holder name",
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            Container(
              height: 60,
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
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.zero,
                          border: InputBorder.none,
                          hintStyle: GoogleFonts.manrope(
                            color: notifier.descriptionText,
                            fontSize: 17,
                            fontWeight: FontWeight.w500,
                          ),
                          hintText: "Exp. date",
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            Container(
              height: 60,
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
                      "Assets/Svgs/card_icon.svg",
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
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.zero,
                          border: InputBorder.none,
                          hintStyle: GoogleFonts.manrope(
                            color: notifier.descriptionText,
                            fontSize: 17,
                            fontWeight: FontWeight.w500,
                          ),
                          hintText: "CVV",
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Spacer(),
            Row(
              children: [
                Checkbox(
                  side: BorderSide(
                    color: notifier.borderColor,
                    width: 0.5,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                  activeColor: notifier.primaryColor,
                  value: isChecked,
                  onChanged: (bool? value) {
                    setState(() {
                      isChecked = value ?? false;
                    });
                  },
                ),
                Text(
                  "Set as your default payment method",
                  style: GoogleFonts.manrope(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: notifier.mainTextColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 90),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Padding(
        padding: const EdgeInsets.fromLTRB(12, 0, 12, 20),
        child: GestureDetector(
          onTap: () {
            setState(() {
              Navigator.pop(context);
            });
          },
          child: Container(
            height: 58,
            width: double.maxFinite,
            decoration: BoxDecoration(
              color: notifier.primaryColor,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Center(
              child: Text(
                "Add card",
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
}
