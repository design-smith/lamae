import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:salontreand/Variables/dark_light_color.dart';

class FAndQPage extends StatefulWidget {
  const FAndQPage({super.key});

  @override
  State<FAndQPage> createState() => _FAndQPageState();
}

class _FAndQPageState extends State<FAndQPage> {
  late ColorProvider notifier;

  List<String> questions = [
    "What kind of haircut would you recommend for my hair type and face shape?",
    "What products do you recommend for my hair type?",
    "How often do you typically get your hair done? ",
    "How can I style my hair at home to achieve a salon-quality look?",
  ];

  List<String> answers = [
    "Given your fine hair and round face, a layered bob would be a great option.",
    "For your fine, wavy hair, I recommend a volumizing shampoo and conditioner, as well as a heat protectant spray.",
    "I usually get my hair cut every 6-8 weeks and color it every 3 months.",
    "Start with a heat protectant spray, then use a round brush to blow dry your hair, adding volume at the roots. Finish with a texturizing spray for added waves and movement.",
  ];

  late List<bool> isOpen;

  @override
  void initState() {
    super.initState();
    isOpen = List.filled(answers.length, false);
  }

  void toggleAccordion(int index) {
    setState(() {
      isOpen[index] = !isOpen[index];
    });
  }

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
              "FAQs",
              style: GoogleFonts.manrope(
                color: notifier.mainTextColor,
                fontWeight: FontWeight.w700,
                fontSize: 18,
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.maxFinite,
                    height: MediaQuery.of(context).size.height * 0.90,
                    decoration: BoxDecoration(
                      color: notifier.getBackgroundColor,
                      borderRadius: const BorderRadius.only(
                        topRight: Radius.circular(25),
                        topLeft: Radius.circular(25),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(8, 10, 8, 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 55,
                            width: double.maxFinite,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50),
                              border: Border.all(
                                width: 0.6,
                                color: notifier.borderColor,
                              ),
                            ),
                            child: Center(
                              child: TextField(
                                keyboardType: TextInputType.name,
                                decoration: InputDecoration(
                                  contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 20, vertical: 16.5),
                                  border: InputBorder.none,
                                  prefixIcon: SizedBox(
                                    width: 60,
                                    height: 50,
                                    child: Center(
                                      child: SvgPicture.asset(
                                        "Assets/Svgs/Search.svg",
                                        height: 30,
                                        width: 30,
                                        colorFilter: ColorFilter.mode(
                                          notifier.mainTextColor,
                                          BlendMode.srcIn,
                                        ),
                                      ),
                                    ),
                                  ),
                                  hintText: "Search",
                                  hintStyle: GoogleFonts.manrope(
                                    color: notifier.descriptionText,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  suffixIcon: Padding(
                                    padding: const EdgeInsets.all(3.0),
                                    child: Container(
                                      width: 50,
                                      height: 50,
                                      decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Colors.black,
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Center(
                                          child: SvgPicture.asset(
                                            "Assets/Svgs/Microphone.svg",
                                            height: 25,
                                            width: 25,
                                            colorFilter: const ColorFilter.mode(
                                              Colors.white,
                                              BlendMode.srcIn,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          Expanded(
                            child: ListView.builder(
                              physics: const BouncingScrollPhysics(),
                              itemCount: questions.length,
                              itemBuilder: (context, index) {
                                return AccordionSection(
                                  isOpen: isOpen[index],
                                  leftIcon: isOpen[index]
                                      ? SvgPicture.asset(
                                          "Assets/Svgs/arrow-down.svg",
                                          height: 20,
                                          width: 20,
                                          colorFilter: ColorFilter.mode(
                                            notifier.mainTextColor,
                                            BlendMode.srcIn,
                                          ),
                                        )
                                      : SvgPicture.asset(
                                          "Assets/Svgs/arrow-right.svg",
                                          height: 20,
                                          width: 20,
                                          colorFilter: ColorFilter.mode(
                                            notifier.mainTextColor,
                                            BlendMode.srcIn,
                                          ),
                                        ),
                                  headerBackgroundColor:
                                      notifier.getBackgroundColor,
                                  headerBackgroundColorOpened:
                                      notifier.getBackgroundColor,
                                  headerBorderWidth: 0,
                                  contentBackgroundColor:
                                      notifier.getBackgroundColor,
                                  contentBorderWidth: 0,
                                  contentVerticalPadding: 0,
                                  header: Text(
                                    questions[index],
                                    style: GoogleFonts.manrope(
                                      color: notifier.mainTextColor,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 18,
                                    ),
                                  ),
                                  content: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 0,
                                      vertical: 2,
                                    ),
                                    child: Text(
                                      answers[index],
                                      style: GoogleFonts.manrope(
                                        color: notifier.descriptionText,
                                        fontWeight: FontWeight.w400,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ),
                                  onTap: () => toggleAccordion(index),
                                );
                              },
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
        ),
      ),
    );
  }
}

class AccordionSection extends StatelessWidget {
  final bool isOpen;
  final Widget leftIcon;
  final Color headerBackgroundColor;
  final Color headerBackgroundColorOpened;
  final double headerBorderWidth;
  final Color contentBackgroundColor;
  final double contentBorderWidth;
  final double contentVerticalPadding;
  final Widget header;
  final Widget content;
  final VoidCallback onTap;

  const AccordionSection({
    super.key,
    required this.isOpen,
    required this.leftIcon,
    required this.headerBackgroundColor,
    required this.headerBackgroundColorOpened,
    required this.headerBorderWidth,
    required this.contentBackgroundColor,
    required this.contentBorderWidth,
    required this.contentVerticalPadding,
    required this.header,
    required this.content,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final notifier = Provider.of<ColorProvider>(context, listen: true);
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 0),
      decoration: BoxDecoration(
        color: notifier.getBackgroundColor,
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: onTap,
            child: Container(
              padding: const EdgeInsets.only(top: 10, bottom: 10),
              color:
                  isOpen ? headerBackgroundColorOpened : headerBackgroundColor,
              child: Row(
                children: [
                  Expanded(child: header),
                  const SizedBox(width: 10),
                  leftIcon,
                ],
              ),
            ),
          ),
          if (isOpen)
            Container(
              color: contentBackgroundColor,
              padding: EdgeInsets.symmetric(vertical: contentVerticalPadding),
              child: content,
            ),
        ],
      ),
    );
  }
}
