import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:salontreand/Variables/dark_light_color.dart';
import 'package:flutter_pannable_rating_bar/flutter_pannable_rating_bar.dart';

class BusinessReviewsPage extends StatefulWidget {
  const BusinessReviewsPage({super.key});

  @override
  State<BusinessReviewsPage> createState() => _BusinessReviewsPageState();
}

class _BusinessReviewsPageState extends State<BusinessReviewsPage> {
  late ColorProvider notifier;

  // Sample reviews data - in real app this would come from API
  final List<Map<String, dynamic>> reviews = [
    {
      'id': 1,
      'customerName': 'Jenny Wilson',
      'customerImage': 'Assets/Png/Grid-Photo9.jpg',
      'rating': 4.0,
      'title': 'Excellent service and attention to detail',
      'comment': 'What really sets this salon apart, though, is the attention to detail and the genuine care that the team puts into making you feel like the best version of yourself. They don\'t just give you a great cut or color — they give you an experience that leaves you feeling refreshed, confident, and pampered.',
      'date': '05 Jun, 2024',
      'location': 'USA',
    },
    {
      'id': 2,
      'customerName': 'Sarah Johnson',
      'customerImage': 'Assets/Image/amelia_kerr.jpg',
      'rating': 5.0,
      'title': 'Best haircut I\'ve ever had!',
      'comment': 'The stylist was incredibly professional and took the time to understand exactly what I wanted. The result exceeded my expectations. I\'ll definitely be coming back!',
      'date': '12 Jun, 2024',
      'location': 'USA',
    },
    {
      'id': 3,
      'customerName': 'Michael Chen',
      'customerImage': 'Assets/Png/Grid-Photo9.jpg',
      'rating': 4.5,
      'title': 'Great atmosphere and skilled professionals',
      'comment': 'The salon has a wonderful atmosphere and the staff is very friendly. The service was top-notch and I was very happy with the results.',
      'date': '18 Jun, 2024',
      'location': 'USA',
    },
    {
      'id': 4,
      'customerName': 'Emily Davis',
      'customerImage': 'Assets/Image/amelia_kerr.jpg',
      'rating': 5.0,
      'title': 'Absolutely amazing experience',
      'comment': 'From the moment I walked in, I felt welcomed. The service was exceptional and the attention to detail was impressive. Highly recommend!',
      'date': '22 Jun, 2024',
      'location': 'USA',
    },
    {
      'id': 5,
      'customerName': 'David Martinez',
      'customerImage': 'Assets/Png/Grid-Photo9.jpg',
      'rating': 4.0,
      'title': 'Professional service with great results',
      'comment': 'The team is very professional and the quality of service is excellent. I\'m very satisfied with my haircut and will be returning.',
      'date': '28 Jun, 2024',
      'location': 'USA',
    },
  ];

  @override
  Widget build(BuildContext context) {
    notifier = Provider.of(context, listen: true);
    return Scaffold(
      backgroundColor: notifier.getBackgroundColor,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(100),
        child: AppBar(
          backgroundColor: notifier.getBackgroundColor,
          elevation: 0,
          automaticallyImplyLeading: false,
          title: Padding(
            padding: const EdgeInsets.only(top: 5),
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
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
                          width: 20,
                          height: 20,
                          colorFilter: ColorFilter.mode(
                            notifier.mainTextColor,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Text(
                    "Reviews",
                    style: GoogleFonts.manrope(
                      color: notifier.mainTextColor,
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Reviews Summary
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
              child: GestureDetector(
                onTap: () {
                  _showRatingBreakdown();
                },
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(
                      color: notifier.borderColor,
                      width: 0.5,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                "Overall Rating",
                                style: GoogleFonts.manrope(
                                  color: notifier.descriptionText,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              const SizedBox(width: 5),
                              Icon(
                                Icons.info_outline,
                                size: 16,
                                color: notifier.descriptionText,
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),
                          Row(
                            children: [
                              Text(
                                "4.5",
                                style: GoogleFonts.manrope(
                                  color: notifier.mainTextColor,
                                  fontSize: 32,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(width: 10),
                              PannableRatingBar(
                                rate: 4.5,
                                onChanged: null,
                                spacing: 0,
                                minRating: 1.00,
                                maxRating: 5.00,
                                items: List.generate(
                                  5,
                                  (i) => RatingWidget(
                                    selectedColor: const Color(0xffFF8300),
                                    unSelectedColor: const Color(0xFFC0C0C0),
                                    child: SvgPicture.asset(
                                      "Assets/Svgs/star for ratting.svg",
                                      height: 24,
                                      width: 24,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            "${reviews.length}",
                            style: GoogleFonts.manrope(
                              color: notifier.mainTextColor,
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            "Total Reviews",
                            style: GoogleFonts.manrope(
                              color: notifier.descriptionText,
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // Reviews List
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              child: ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: reviews.length,
                itemBuilder: (context, index) {
                  final review = reviews[index];
                  return _buildReviewCard(review);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReviewCard(Map<String, dynamic> review) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: notifier.borderColor,
            width: 0.5,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Review Title
            Text(
              review['title'],
              style: GoogleFonts.manrope(
                color: notifier.mainTextColor,
                fontSize: 17,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            // Rating
            Row(
              children: [
                Text(
                  "${review['rating']}",
                  style: GoogleFonts.manrope(
                    color: notifier.descriptionText,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(width: 5),
                PannableRatingBar(
                  rate: review['rating'],
                  onChanged: null,
                  spacing: 0,
                  minRating: 1.00,
                  maxRating: 5.00,
                  items: List.generate(
                    5,
                    (i) => RatingWidget(
                      selectedColor: const Color(0xffFF8300),
                      unSelectedColor: const Color(0xFFC0C0C0),
                      child: SvgPicture.asset(
                        "Assets/Svgs/star for ratting.svg",
                        height: 16,
                        width: 16,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            // Date and Location
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: SvgPicture.asset(
                    "Assets/Svgs/Calender Icon.svg",
                    width: 18,
                    height: 18,
                    colorFilter: ColorFilter.mode(
                        notifier.mainTextColor, BlendMode.srcIn),
                  ),
                ),
                Text(
                  review['date'],
                  style: GoogleFonts.manrope(
                    color: notifier.descriptionText,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(width: 15),
                Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: SvgPicture.asset(
                    "Assets/Svgs/location-01.svg",
                    width: 18,
                    height: 18,
                    colorFilter: ColorFilter.mode(
                        notifier.mainTextColor, BlendMode.srcIn),
                  ),
                ),
                Text(
                  review['location'],
                  style: GoogleFonts.manrope(
                    color: notifier.descriptionText,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Review Comment
            Text(
              review['comment'],
              style: GoogleFonts.manrope(
                color: notifier.descriptionText,
                fontSize: 14,
                fontWeight: FontWeight.w400,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 12),
            // Customer Info
            ListTile(
              contentPadding: EdgeInsets.zero,
              minVerticalPadding: 0,
              horizontalTitleGap: 10,
              leading: Container(
                height: 45,
                width: 45,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: AssetImage(review['customerImage']),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              title: Text(
                review['customerName'],
                style: GoogleFonts.manrope(
                  color: notifier.mainTextColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showRatingBreakdown() {
    // Calculate breakdown by rating
    Map<int, int> ratingCounts = {5: 0, 4: 0, 3: 0, 2: 0, 1: 0};
    for (var review in reviews) {
      int rating = (review['rating'] as double).round();
      if (rating >= 1 && rating <= 5) {
        ratingCounts[rating] = (ratingCounts[rating] ?? 0) + 1;
      }
    }

    showModalBottomSheet(
      context: context,
      backgroundColor: notifier.getBackgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Rating Breakdown",
                    style: GoogleFonts.manrope(
                      color: notifier.mainTextColor,
                      fontWeight: FontWeight.w700,
                      fontSize: 20,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Icon(
                      Icons.close,
                      color: notifier.mainTextColor,
                      size: 24,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              // Rating breakdown list (5 stars to 1 star)
              ...List.generate(5, (index) {
                int starLevel = 5 - index;
                int count = ratingCounts[starLevel] ?? 0;
                double percentage = reviews.isNotEmpty
                    ? (count / reviews.length) * 100
                    : 0.0;

                return Padding(
                  padding: const EdgeInsets.only(bottom: 15),
                  child: Row(
                    children: [
                      // Star rating
                      Row(
                        children: [
                          Text(
                            "$starLevel",
                            style: GoogleFonts.manrope(
                              color: notifier.mainTextColor,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(width: 5),
                          PannableRatingBar(
                            rate: starLevel.toDouble(),
                            onChanged: null,
                            spacing: 0,
                            minRating: 1.00,
                            maxRating: 5.00,
                            items: List.generate(
                              1,
                              (i) => RatingWidget(
                                selectedColor: const Color(0xffFF8300),
                                unSelectedColor: const Color(0xFFC0C0C0),
                                child: SvgPicture.asset(
                                  "Assets/Svgs/star for ratting.svg",
                                  height: 18,
                                  width: 18,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 15),
                      // Progress bar
                      Expanded(
                        child: Stack(
                          children: [
                            Container(
                              height: 8,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(4),
                                color: notifier.borderColor.withOpacity(0.2),
                              ),
                            ),
                            FractionallySizedBox(
                              widthFactor: percentage / 100,
                              child: Container(
                                height: 8,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(4),
                                  color: notifier.primaryColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 15),
                      // Count and percentage
                      SizedBox(
                        width: 80,
                        child: Text(
                          "$count (${percentage.toStringAsFixed(0)}%)",
                          style: GoogleFonts.manrope(
                            color: notifier.descriptionText,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.right,
                        ),
                      ),
                    ],
                  ),
                );
              }),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}

