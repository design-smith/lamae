import 'package:flutter/material.dart';
import 'package:flutter_pannable_rating_bar/flutter_pannable_rating_bar.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:salontreand/Home%20Screen/Salon%20Detail%20Pages/salon_detail_page.dart';
import 'package:salontreand/Home%20Screen/Salon%20Detail%20Pages/specialist_detail_page.dart';
import 'package:salontreand/Home%20Screen/activesearchtab.dart';
import 'package:salontreand/Variables/dark_light_color.dart';
import 'package:salontreand/services/api_service.dart';

class SearchClass extends StatefulWidget {
  const SearchClass({super.key});

  @override
  State<SearchClass> createState() => _SearchClassState();
}

class _SearchClassState extends State<SearchClass> {
  final TextEditingController _searchController = TextEditingController();
  late ColorProvider notifier;
  int? selectedIndex;

  // Real data from database
  List<dynamic> _categories = [];
  List<dynamic> _businesses = [];
  List<dynamic> _specialists = [];
  bool _isLoading = true;
  String? _error;

  List<String> ratingList = [
    "5.0 - 4.0",
    "4.0 - 3.0",
    "3.0 - 2.0",
  ];

  double _value = 50.0;
  bool _isManChecked = false;
  bool _isWomenChecked = false;
  bool _isOtherChecked = false;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final results = await Future.wait([
        ApiService.getServiceCategories(),
        ApiService.getBusinesses(limit: 20),
      ]);

      final categoriesData = results[0] as Map<String, dynamic>;
      final businessesData = results[1] as Map<String, dynamic>;

      setState(() {
        _categories = List<dynamic>.from(categoriesData['categories'] ?? []);
        _businesses = List<dynamic>.from(businessesData['businesses'] ?? []);
        // Use businesses as specialists for now (they represent service providers)
        _specialists = _businesses.take(5).toList();
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = 'Failed to load data';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    notifier = Provider.of<ColorProvider>(context, listen: true);
    return Scaffold(
      backgroundColor: notifier.getBackgroundColor,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(80),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                const SizedBox(width: 4),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      Navigator.pop(context);
                    });
                  },
                  child: SizedBox(
                    width: 25,
                    height: 25,
                    child: SvgPicture.asset(
                      "Assets/Svgs/arrow_left.svg",
                      colorFilter: ColorFilter.mode(
                          notifier.mainTextColor, BlendMode.srcIn),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Container(
                    height: 55,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      border: Border.all(
                        width: 0.5,
                        color: notifier.borderColor,
                      ),
                    ),
                    child: Center(
                      child: TextField(
                        keyboardType: TextInputType.none,
                        onTap: () {
                          setState(() {
                            Navigator.push(context, MaterialPageRoute(
                              builder: (context) {
                                return const ActiveSearch(searchText: "");
                              },
                            ));
                          });
                        },
                        controller: _searchController,
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 16.5,
                          ),
                          border: InputBorder.none,
                          prefixIcon: SizedBox(
                            width: 50,
                            height: 50,
                            child: Center(
                              child: SvgPicture.asset(
                                "Assets/Svgs/Search.svg",
                                height: 30,
                                width: 30,
                                colorFilter: ColorFilter.mode(
                                    notifier.mainTextColor, BlendMode.srcIn),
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
                            child: GestureDetector(
                              onTap: () {
                                showModalBottomSheet(
                                  enableDrag: true,
                                  isDismissible: true,
                                  constraints: BoxConstraints.loose(
                                    Size.fromHeight(
                                      MediaQuery.of(context).size.height * 0.70,
                                    ),
                                  ),
                                  isScrollControlled: true,
                                  shape: const OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(30),
                                      topRight: Radius.circular(30),
                                    ),
                                  ),
                                  backgroundColor: notifier.getBackgroundColor,
                                  context: context,
                                  builder: (context) {
                                    return StatefulBuilder(
                                      builder: (context, setState) {
                                        return _filterShowModel();
                                      },
                                    );
                                  },
                                );
                              },
                              child: Container(
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.grey.shade200.withOpacity(0.70),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Center(
                                    child: SvgPicture.asset(
                                      "Assets/Svgs/Filter-menu.svg",
                                      height: 20,
                                      width: 20,
                                      colorFilter: const ColorFilter.mode(
                                        Colors.black,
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
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: _isLoading
          ? Center(
              child: CircularProgressIndicator(color: notifier.primaryColor),
            )
          : _error != null
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(_error!,
                          style: GoogleFonts.manrope(
                              color: notifier.mainTextColor)),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: _loadData,
                        style: ElevatedButton.styleFrom(
                            backgroundColor: notifier.primaryColor),
                        child: Text('Retry',
                            style:
                                GoogleFonts.manrope(color: Colors.black)),
                      ),
                    ],
                  ),
                )
              : RefreshIndicator(
                  onRefresh: _loadData,
                  color: notifier.primaryColor,
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: Column(
                      children: [
                        // Categories
                        if (_categories.isNotEmpty)
                          SizedBox(
                            width: double.maxFinite,
                            height: 30,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              shrinkWrap: true,
                              itemCount: _categories.length,
                              itemBuilder: (context, index) {
                                final category = _categories[index];
                                bool isSelected = selectedIndex == index;
                                return GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      selectedIndex = index;
                                    });
                                  },
                                  child: SizedBox(
                                    width: 80,
                                    child: Center(
                                      child: Text(
                                        category['name'] ?? '',
                                        style: GoogleFonts.manrope(
                                          fontWeight: isSelected
                                              ? FontWeight.w700
                                              : FontWeight.w400,
                                          fontSize: 15,
                                          color: isSelected
                                              ? notifier.mainTextColor
                                              : notifier.descriptionText,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        Padding(
                          padding: const EdgeInsets.only(left: 20, top: 20),
                          child: Align(
                            alignment: AlignmentDirectional.topStart,
                            child: Text(
                              "Top specialist",
                              style: GoogleFonts.manrope(
                                color: notifier.mainTextColor,
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ),
                        // Specialists
                        _specialists.isEmpty
                            ? Padding(
                                padding: const EdgeInsets.all(20.0),
                                child: Text(
                                  'No specialists found',
                                  style: GoogleFonts.manrope(
                                      color: notifier.descriptionText),
                                ),
                              )
                            : SizedBox(
                                height: 275,
                                child: ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  shrinkWrap: true,
                                  itemCount: _specialists.length,
                                  itemBuilder: (context, index) {
                                    return showContainerTopSpecialist(
                                        _specialists[index], index);
                                  },
                                ),
                              ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(10, 20, 10, 20),
                          child: Center(
                            child: Container(
                              width: double.maxFinite,
                              height: 0.5,
                              color: notifier.borderColor,
                            ),
                          ),
                        ),
                        // Businesses
                        _businesses.isEmpty
                            ? Padding(
                                padding: const EdgeInsets.all(20.0),
                                child: Text(
                                  'No businesses found',
                                  style: GoogleFonts.manrope(
                                      color: notifier.descriptionText),
                                ),
                              )
                            : SizedBox(
                                child: ListView.builder(
                                  physics: const NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  itemCount: _businesses.length,
                                  itemBuilder: (context, index) {
                                    return _buildBusinessCard(
                                        _businesses[index], index);
                                  },
                                ),
                              ),
                        const SizedBox(height: 100),
                      ],
                    ),
                  ),
                ),
    );
  }

  Widget showContainerTopSpecialist(Map<String, dynamic> business, int index) {
    final businessName = business['business_name'] ?? 'Unknown';
    final businessImage = business['profile_image_url'];
    final rating = (business['overall_rating'] ?? 0.0).toDouble();
    const defaultImage = "Assets/Image/saloner-1.jpg";

    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: GestureDetector(
        onTap: () {
          setState(() {
            Navigator.push(context, MaterialPageRoute(
              builder: (context) {
                return SpecialistDetailPage(
                  imagePath: businessImage ?? defaultImage,
                  name: businessName,
                );
              },
            ));
          });
        },
        child: Container(
          width: 200,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25),
            border: Border.all(color: notifier.borderColor, width: 0.5),
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(4.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: businessImage != null &&
                          businessImage.toString().startsWith('http')
                      ? Image.network(
                          businessImage,
                          alignment: FractionalOffset.center,
                          width: 220,
                          height: 165,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Image.asset(
                              defaultImage,
                              width: 220,
                              height: 165,
                              fit: BoxFit.cover,
                            );
                          },
                        )
                      : Image.asset(
                          defaultImage,
                          alignment: FractionalOffset.center,
                          width: 220,
                          height: 165,
                          fit: BoxFit.cover,
                        ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 8, 10, 5),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        businessName,
                        style: GoogleFonts.manrope(
                          color: notifier.mainTextColor,
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 5),
                    SvgPicture.asset(
                      "Assets/Svgs/star for ratting.svg",
                      width: 17,
                      height: 17,
                    ),
                    Text(
                      " ${rating.toStringAsFixed(1)}",
                      style: GoogleFonts.manrope(
                        color: notifier.descriptionText,
                        fontWeight: FontWeight.w400,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 0, 6, 0),
                child: Row(
                  children: [
                    SizedBox(
                      width: 90,
                      child: Text(
                        "Beauty Specialist",
                        style: GoogleFonts.manrope(
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                          color: notifier.descriptionText,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      width: 60,
                      height: 30,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: Colors.black,
                      ),
                      child: Center(
                        child: Text(
                          "Book",
                          style: GoogleFonts.manrope(
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                            fontSize: 15,
                          ),
                        ),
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

  Widget _buildBusinessCard(Map<String, dynamic> business, int index) {
    final businessName = business['business_name'] ?? 'Unknown';
    final businessAddress = business['business_address'] ?? 'No address';
    final businessImage = business['profile_image_url'];
    final rating = (business['overall_rating'] ?? 0.0).toDouble();
    const defaultImage = "Assets/Image/salon-10.jpg";

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
        onTap: () {
          setState(() {
            Navigator.push(context, MaterialPageRoute(
              builder: (context) {
                return SalonDetailPage(
                  imagePath: businessImage ?? defaultImage,
                  salonName: businessName,
                  rating: rating,
                );
              },
            ));
          });
        },
        child: Row(
          children: [
            Container(
              width: MediaQuery.of(context).size.width * 0.35,
              height: MediaQuery.of(context).size.height * 0.13,
              decoration: BoxDecoration(
                color: notifier.borderColor,
                borderRadius: BorderRadius.circular(15),
                image: businessImage != null &&
                        businessImage.toString().startsWith('http')
                    ? DecorationImage(
                        image: NetworkImage(businessImage),
                        fit: BoxFit.cover,
                      )
                    : const DecorationImage(
                        image: AssetImage(defaultImage),
                        fit: BoxFit.cover,
                      ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      PannableRatingBar(
                        rate: rating,
                        onChanged: null,
                        spacing: 0,
                        minRating: 0.00,
                        maxRating: 5.00,
                        items: List.generate(
                          5,
                          (i) => RatingWidget(
                            selectedColor: const Color(0xffFF8300),
                            unSelectedColor: const Color(0xffC0C0C0),
                            child: SvgPicture.asset(
                              "Assets/Svgs/star for ratting.svg",
                              height: 14,
                              width: 14,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 5),
                      Text(
                        rating.toStringAsFixed(1),
                        style: GoogleFonts.manrope(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          color: notifier.mainTextColor,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Text(
                    businessName,
                    style: GoogleFonts.manrope(
                      color: notifier.mainTextColor,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 5),
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.50,
                    child: Text(
                      businessAddress,
                      style: GoogleFonts.manrope(
                        color: notifier.descriptionText,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 25,
                    width: MediaQuery.of(context).size.width * 0.55,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(
                          child: Text(
                            " 🕒 Nearby",
                            style: GoogleFonts.manrope(
                              color: notifier.descriptionText,
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: notifier.isDark
                                ? const Color(0xfff8f8f8).withOpacity(0.20)
                                : Colors.black,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(15, 2, 15, 2),
                            child: Center(
                              child: Text(
                                "Book",
                                style: GoogleFonts.manrope(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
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

  Widget _filterShowModel() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(10, 8, 10, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.all(6.0),
              child: Container(
                height: 4,
                width: 40,
                decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          ListTile(
            contentPadding: const EdgeInsets.all(0),
            leading: Text(
              "Filter",
              style: GoogleFonts.manrope(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: notifier.mainTextColor,
              ),
            ),
            trailing: GestureDetector(
                onTap: () {
                  setState(() {
                    Navigator.pop(context);
                  });
                },
                child: Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: Icon(Icons.close, color: notifier.mainTextColor),
                )),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(2, 2, 2, 15),
            child: Container(
              color: notifier.descriptionText,
              width: double.maxFinite,
              height: 1,
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  Text(
                    "Services",
                    style: GoogleFonts.manrope(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: notifier.mainTextColor,
                    ),
                  ),
                  StatefulBuilder(
                    builder: (context, setState) {
                      return Padding(
                        padding: const EdgeInsets.only(left: 0),
                        child: SizedBox(
                          height: 120,
                          child: _categories.isEmpty
                              ? Center(
                                  child: Text(
                                    'No categories',
                                    style: GoogleFonts.manrope(
                                        color: notifier.descriptionText),
                                  ),
                                )
                              : ListView.builder(
                                  physics: const BouncingScrollPhysics(),
                                  scrollDirection: Axis.horizontal,
                                  itemCount: _categories.length,
                                  itemBuilder: (context, index) {
                                    final category = _categories[index];
                                    return GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          selectedIndex = index;
                                        });
                                      },
                                      child: Container(
                                        width: 70,
                                        margin: const EdgeInsets.symmetric(
                                            horizontal: 8),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Container(
                                              height: 60,
                                              width: 60,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: selectedIndex == index
                                                    ? notifier.primaryColor
                                                    : Colors.transparent,
                                                border: Border.all(
                                                  width: 0.5,
                                                  color: selectedIndex == index
                                                      ? Colors.transparent
                                                      : notifier
                                                          .descriptionText,
                                                ),
                                              ),
                                              child: Center(
                                                child: Icon(
                                                  Icons.spa,
                                                  size: 25,
                                                  color: selectedIndex == index
                                                      ? Colors.black
                                                      : notifier.mainTextColor,
                                                ),
                                              ),
                                            ),
                                            const SizedBox(height: 8),
                                            Center(
                                              child: Text(
                                                category['name'] ?? '',
                                                style: GoogleFonts.manrope(
                                                    fontSize: 14,
                                                    fontWeight:
                                                        selectedIndex == index
                                                            ? FontWeight.w700
                                                            : FontWeight.w300,
                                                    color: selectedIndex ==
                                                            index
                                                        ? notifier.mainTextColor
                                                        : notifier
                                                            .descriptionText),
                                                textAlign: TextAlign.center,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 5),
                  Text(
                    "Ratings",
                    style: GoogleFonts.manrope(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: notifier.mainTextColor,
                    ),
                  ),
                  StatefulBuilder(
                    builder: (context, setState) {
                      return SizedBox(
                        height: 65,
                        child: ListView.builder(
                          physics: const BouncingScrollPhysics(),
                          scrollDirection: Axis.horizontal,
                          itemCount: ratingList.length,
                          itemBuilder: (context, index) {
                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedIndex = index;
                                });
                              },
                              child: Container(
                                width: 100,
                                margin:
                                    const EdgeInsets.symmetric(horizontal: 8),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Container(
                                      height: 40,
                                      decoration: BoxDecoration(
                                        color: selectedIndex == index
                                            ? notifier.primaryColor
                                            : Colors.transparent,
                                        borderRadius: BorderRadius.circular(40),
                                        border: Border.all(
                                          width: 0.5,
                                          color: selectedIndex == index
                                              ? Colors.transparent
                                              : notifier.descriptionText,
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          SvgPicture.asset(
                                            "Assets/Svgs/star for ratting.svg",
                                            colorFilter: ColorFilter.mode(
                                              selectedIndex == index
                                                  ? Colors.black
                                                  : notifier.mainTextColor,
                                              BlendMode.srcIn,
                                            ),
                                            width: 17,
                                            height: 17,
                                          ),
                                          const SizedBox(width: 5),
                                          Text(
                                            ratingList[index],
                                            style: GoogleFonts.manrope(
                                              color: selectedIndex == index
                                                  ? Colors.black
                                                  : notifier.descriptionText,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 15,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
                  StatefulBuilder(
                    builder: (context, setState) {
                      return Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.fromLTRB(2, 4, 2, 4),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Distance",
                                  style: GoogleFonts.manrope(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                    color: notifier.mainTextColor,
                                  ),
                                ),
                                Text(
                                  "${_value.toInt()} Km",
                                  style: GoogleFonts.manrope(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color: notifier.mainTextColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 5),
                          Slider(
                            min: 0.0,
                            max: 100.0,
                            activeColor: notifier.primaryColor,
                            inactiveColor: notifier.descriptionText,
                            label: "date",
                            value: _value,
                            onChanged: (value) {
                              setState(() {
                                _value = value;
                              });
                            },
                          ),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(2, 10, 2, 10),
                            child: Row(
                              children: [
                                Text(
                                  "Gender",
                                  style: GoogleFonts.manrope(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                    color: notifier.mainTextColor,
                                  ),
                                ),
                                const Spacer(),
                                SizedBox(
                                  child: Row(
                                    children: [
                                      Checkbox(
                                        activeColor: notifier.primaryColor,
                                        side: BorderSide(
                                            color: _isManChecked
                                                ? notifier.mainTextColor
                                                : notifier.borderColor,
                                            width: 1.5),
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(4)),
                                        splashRadius: 10,
                                        value: _isManChecked,
                                        onChanged: (bool? value) {
                                          setState(() {
                                            _isManChecked = value!;
                                            if (_isManChecked) {
                                              _isOtherChecked = false;
                                            }
                                          });
                                        },
                                      ),
                                      Text(
                                        "Man",
                                        style: GoogleFonts.manrope(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w700,
                                          color: _isManChecked
                                              ? notifier.mainTextColor
                                              : notifier.borderColor,
                                        ),
                                      ),
                                      Checkbox(
                                        activeColor: notifier.primaryColor,
                                        side: BorderSide(
                                            color: _isManChecked
                                                ? notifier.mainTextColor
                                                : notifier.borderColor,
                                            width: 1.5),
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(4)),
                                        value: _isWomenChecked,
                                        onChanged: (bool? value) {
                                          setState(() {
                                            _isWomenChecked = value!;
                                            if (_isWomenChecked) {
                                              _isOtherChecked = false;
                                            }
                                          });
                                        },
                                      ),
                                      Text(
                                        "Women",
                                        style: GoogleFonts.manrope(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w700,
                                          color: _isWomenChecked
                                              ? notifier.mainTextColor
                                              : notifier.borderColor,
                                        ),
                                      ),
                                      Checkbox(
                                        activeColor: notifier.primaryColor,
                                        side: BorderSide(
                                            color: _isManChecked
                                                ? notifier.mainTextColor
                                                : notifier.borderColor,
                                            width: 1.5),
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(4)),
                                        value: _isOtherChecked,
                                        onChanged: (bool? value) {
                                          setState(() {
                                            _isOtherChecked = value!;
                                            if (_isOtherChecked) {
                                              _isManChecked = false;
                                              _isWomenChecked = false;
                                            }
                                          });
                                        },
                                      ),
                                      Text(
                                        "Other",
                                        style: GoogleFonts.manrope(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w700,
                                          color: _isOtherChecked
                                              ? notifier.mainTextColor
                                              : notifier.borderColor,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              setState(() {
                Navigator.pop(context);
              });
            },
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                width: double.maxFinite,
                height: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  color: notifier.primaryColor,
                ),
                child: Center(
                  child: Text(
                    "Done",
                    style: GoogleFonts.manrope(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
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
}
