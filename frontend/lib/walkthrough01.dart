import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:salontreand/Create%20New%20Account/sign_up.dart';
import 'package:salontreand/Variables/dark_light_color.dart';

class BoardingPage extends StatefulWidget {
  const BoardingPage({super.key});

  @override
  BoardingScreenState createState() => BoardingScreenState();
}

class BoardingScreenState extends State<BoardingPage> {
  late ColorProvider notifier;
  int _currentPage = 0;
  late PageController _pageController;

  final List<String> walkThroughImages = [
    "Assets/Image/Walkthrough-1.jpg",
    "Assets/Image/Walkthrough-2.jpg",
    "Assets/Image/Walkthrough-3.jpg",
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _currentPage);
  }

  void _goToNextPage() {
    if (_currentPage < walkThroughImages.length - 1) {
      _pageController.animateToPage(
        _currentPage + 1,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const SignUpPage(),
        ),
      );
    }
  }

  void _handlePageChanged(int page) {
    setState(() {
      _currentPage = page;
    });
  }

  Widget _buildPageIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        walkThroughImages.length,
        (index) => Container(
          margin: const EdgeInsets.symmetric(horizontal: 5),
          width: _currentPage == index ? 25 : 10,
          height: _currentPage == index ? 10 : 10,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: _currentPage == index
                ? Colors.white
                : Colors.white.withOpacity(0.5),
          ),
        ),
      ),
    );
  }

  Widget _buildSliderText() {
    List<String> descriptions = [
      "Discover Your Perfect Style with Our Expert Stylists",
      "Elevate Your Beauty Routine with Premium Services",
      "Unleash Your Inner Glam with Luxury Treatments",
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Text(
        descriptions[_currentPage],
        textAlign: TextAlign.center,
        style: GoogleFonts.manrope(
          fontSize: 24,
          fontWeight: FontWeight.w800,
          color: notifier.mainTextColor,
        ),
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  Widget _buildSliderTextDes() {
    List<String> descriptions = [
      "Transform your look with our curated salon services, designed to bring out your unique beauty.",
      "Experience top-notch salon services tailored to your needs, ensuring you leave feeling fabulous.",
      "Step into a world of luxury and let our expert stylists craft the perfect look just for you.",
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Text(
        descriptions[_currentPage],
        textAlign: TextAlign.center,
        style: GoogleFonts.manrope(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: notifier.descriptionText,
        ),
        overflow: TextOverflow.ellipsis,
        maxLines: 2,
      ),
    );
  }

  Widget _buildSlide(String imagePath) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.70,
      width: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(imagePath),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    notifier = Provider.of<ColorProvider>(context, listen: true);
    return Scaffold(
      backgroundColor: notifier.getBackgroundColor,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Stack(
            alignment: Alignment.bottomCenter,
            children: [
              Container(
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(50),
                  ),
                ),
                height: MediaQuery.of(context).size.height * 0.70,
                width: double.infinity,
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(50),
                  ),
                  child: PageView.builder(
                    controller: _pageController,
                    onPageChanged: _handlePageChanged,
                    physics: const BouncingScrollPhysics(),
                    itemCount: walkThroughImages.length,
                    itemBuilder: (context, index) {
                      return _buildSlide(
                        walkThroughImages[index],
                      );
                    },
                  ),
                ),
              ),
              Positioned(
                bottom: 40,
                child: _buildPageIndicator(),
              ),
              Positioned(
                bottom: MediaQuery.of(context).size.height * 0.61,
                left: MediaQuery.of(context).size.width * 0.85,
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      Navigator.push(context, MaterialPageRoute(
                        builder: (context) {
                          return const SignUpPage();
                        },
                      ));
                    });
                  },
                  child: SizedBox(
                    width: 65,
                    height: 40,
                    child: Center(
                      child: Text(
                        "Skip",
                        style: GoogleFonts.manrope(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          _buildSliderText(),
          const SizedBox(height: 10),
          _buildSliderTextDes(),
          const Spacer(),
          _currentPage == 2
              ? SizedBox(
                  height: 60,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
                    child: ElevatedButton(
                      style: ButtonStyle(
                        elevation: WidgetStateProperty.all(0),
                        backgroundColor:
                            WidgetStateProperty.all(notifier.primaryColor),
                        fixedSize: WidgetStateProperty.all(
                            const Size.fromWidth(double.maxFinite)),
                        shape: WidgetStateProperty.all(
                          RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(50),
                          ),
                        ),
                      ),
                      onPressed: _goToNextPage,
                      child: Text(
                        "Get Started",
                        style: GoogleFonts.manrope(
                          color: Colors.black,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                )
              : ElevatedButton(
                  style: ButtonStyle(
                    elevation: WidgetStateProperty.all(0),
                    backgroundColor:
                        WidgetStateProperty.all(notifier.primaryColor),
                    fixedSize:
                        WidgetStateProperty.all(const Size.fromRadius(32)),
                    shape: WidgetStateProperty.all(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(50),
                      ),
                    ),
                  ),
                  onPressed: _goToNextPage,
                  child: SvgPicture.asset(
                    "Assets/Svgs/arrow-right.svg",
                    height: 25,
                    width: 25,
                    colorFilter:
                        const ColorFilter.mode(Colors.black, BlendMode.srcIn),
                  ),
                ),
          const Spacer(),
        ],
      ),
    );
  }
}
