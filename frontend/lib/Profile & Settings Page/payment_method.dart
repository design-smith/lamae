import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:salontreand/Variables/dark_light_color.dart';

import 'add_card.dart';

class PaymentMethod extends StatefulWidget {
  const PaymentMethod({super.key});

  @override
  State<PaymentMethod> createState() => _PaymentMethodState();
}

class _PaymentMethodState extends State<PaymentMethod> {
  late ColorProvider notifier;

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
              "Payment method",
              style: GoogleFonts.manrope(
                color: notifier.mainTextColor,
                fontWeight: FontWeight.w700,
                fontSize: 18,
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 30),
          _paymentMethods(),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const AddCard(),
              ),
            );
          },
          child: Container(
            height: 58,
            width: double.maxFinite,
            decoration: BoxDecoration(
              color: notifier.primaryColor,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Add payment method",
                  style: GoogleFonts.manrope(
                    color: Colors.black,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 5),
                SvgPicture.asset("Assets/Svgs/plus_icon.svg"),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _paymentMethods() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 0),
      child: SizedBox(
        height: 200,
        width: double.maxFinite,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // PayPal Container
            GestureDetector(
              onTap: () {
                setState(() {});
              },
              child: Container(
                width: double.maxFinite,
                height: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(
                    width: 0.5,
                    color: notifier.borderColor,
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
                        color: notifier.descriptionText,
                        fontWeight: FontWeight.w500,
                        fontSize: 15,
                        letterSpacing: 0.3,
                      ),
                    ),
                    const Spacer(),
                    Padding(
                      padding: const EdgeInsets.only(right: 15.0),
                      child: Center(
                        child: SvgPicture.asset(
                          "Assets/Svgs/arrow-right.svg",
                          width: 20,
                          height: 20,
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
            ),
            // Master Card Container
            GestureDetector(
              onTap: () {
                setState(() {});
              },
              child: Container(
                width: double.maxFinite,
                height: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(
                    width: 0.5,
                    color: notifier.borderColor,
                  ),
                ),
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 15, 0),
                      child: SvgPicture.asset(
                          "Assets/Svgs/payment_mastercard.svg"),
                    ),
                    Text(
                      "Master card",
                      style: GoogleFonts.manrope(
                        color: notifier.descriptionText,
                        fontWeight: FontWeight.w500,
                        fontSize: 15,
                        letterSpacing: 0.3,
                      ),
                    ),
                    const Spacer(),
                    Padding(
                      padding: const EdgeInsets.only(right: 15.0),
                      child: Center(
                        child: SvgPicture.asset(
                          "Assets/Svgs/arrow-right.svg",
                          width: 20,
                          height: 20,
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
            ),
            // Visa Container
            GestureDetector(
              onTap: () {
                setState(() {});
              },
              child: Container(
                width: double.maxFinite,
                height: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(
                    width: 0.5,
                    color: notifier.borderColor,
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
                          color: notifier.descriptionText,
                          fontWeight: FontWeight.w500,
                          fontSize: 15,
                          letterSpacing: 0.3),
                    ),
                    const Spacer(),
                    Padding(
                      padding: const EdgeInsets.only(right: 15.0),
                      child: Center(
                        child: SvgPicture.asset(
                          "Assets/Svgs/arrow-right.svg",
                          width: 20,
                          height: 20,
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
            ),
          ],
        ),
      ),
    );
  }
}
