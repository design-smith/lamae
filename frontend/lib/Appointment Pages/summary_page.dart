import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_pannable_rating_bar/flutter_pannable_rating_bar.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:salontreand/Variables/dark_light_color.dart';

// Separate widget for rating modal to properly manage state and disposal
class _RatingModalContent extends StatefulWidget {
  final double initialRating;
  final String initialComment;
  final Function(double, String) onSubmit;

  const _RatingModalContent({
    required this.initialRating,
    required this.initialComment,
    required this.onSubmit,
  });

  @override
  State<_RatingModalContent> createState() => _RatingModalContentState();
}

class _RatingModalContentState extends State<_RatingModalContent> {
  late double _rating;
  late TextEditingController _controller;
  late ColorProvider notifier;

  @override
  void initState() {
    super.initState();
    _rating = widget.initialRating;
    _controller = TextEditingController(text: widget.initialComment);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    notifier = Provider.of<ColorProvider>(context, listen: true);
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 20,
        right: 20,
        top: 20,
      ),
      child: SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.85,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Rate your experience",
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
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Text(
                "Rating",
                style: GoogleFonts.manrope(
                  color: notifier.mainTextColor,
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 15),
              Row(
                children: [
                  PannableRatingBar(
                    rate: _rating,
                    onChanged: (newRating) {
                      setState(() {
                        _rating = newRating;
                      });
                    },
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
                          height: 40,
                          width: 40,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    '$_rating',
                    style: GoogleFonts.manrope(
                      color: notifier.mainTextColor,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 25),
              Text(
                "Write a review",
                style: GoogleFonts.manrope(
                  color: notifier.mainTextColor,
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _controller,
                maxLines: 5,
                minLines: 3,
                style: GoogleFonts.manrope(
                  color: notifier.mainTextColor,
                  fontSize: 14,
                ),
                decoration: InputDecoration(
                  hintText: "Share your experience...",
                  hintStyle: GoogleFonts.manrope(
                    color: notifier.descriptionText,
                    fontSize: 14,
                  ),
                  filled: true,
                  fillColor: notifier.isDark
                      ? const Color(0xfff8f8f8).withOpacity(0.08)
                      : const Color(0xfff8f8f8),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(
                      color: notifier.borderColor,
                      width: 0.5,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(
                      color: notifier.borderColor,
                      width: 0.5,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(
                      color: notifier.borderColor,
                      width: 0.5,
                    ),
                  ),
                  contentPadding: const EdgeInsets.all(15),
                ),
              ),
              const SizedBox(height: 30),
              GestureDetector(
                onTap: () {
                  widget.onSubmit(_rating, _controller.text);
                  Navigator.pop(context);
                },
                child: Container(
                  width: double.maxFinite,
                  height: 55,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    color: notifier.primaryColor,
                  ),
                  child: Center(
                    child: Text(
                      "Submit",
                      style: GoogleFonts.manrope(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class SummaryPage extends StatefulWidget {
  final String? appointmentStatus; // 'upcoming', 'completed', 'cancelled'
  final Map<String, dynamic>? appointmentData; // Real appointment data from API
  
  const SummaryPage({super.key, this.appointmentStatus, this.appointmentData});

  @override
  State<SummaryPage> createState() => _SummaryPageState();
}

class _SummaryPageState extends State<SummaryPage> {
  late ColorProvider notifier;
  bool isTrue = true;
  double rating = 4.0; // Rating for completed appointments
  bool isRatingSubmitted = false; // Track if rating has been submitted
  String reviewComment = ''; // Store the review comment
  final TextEditingController _reviewController = TextEditingController();
  
  final Completer<GoogleMapController> _controller =
      Completer<GoogleMapController>();

  // Computed properties from appointment data
  String get _serviceName {
    if (widget.appointmentData == null) return 'Service';
    final services = widget.appointmentData!['services'] as List<dynamic>? ?? [];
    if (services.isEmpty) return 'Service';
    return services.map((s) => s['service_name'] ?? '').join(', ');
  }

  String get _providerName {
    if (widget.appointmentData == null) return '';
    // For business view, show customer name; for customer view, show business name
    final customer = widget.appointmentData!['customer'];
    final business = widget.appointmentData!['business'];
    if (customer != null) {
      return '${customer['first_name'] ?? ''} ${customer['last_name'] ?? ''}'.trim();
    }
    if (business != null) {
      return business['name'] ?? '';
    }
    return '';
  }

  String? get _providerImage {
    if (widget.appointmentData == null) return null;
    final customer = widget.appointmentData!['customer'];
    final business = widget.appointmentData!['business'];
    if (customer != null) {
      return customer['profile_image_url'];
    }
    if (business != null) {
      return business['logo_url'];
    }
    return null;
  }

  String get _orderPlacedDate {
    if (widget.appointmentData == null) return '';
    final createdAt = widget.appointmentData!['created_at'];
    if (createdAt == null) return '';
    try {
      final date = DateTime.parse(createdAt);
      return DateFormat('MMM d, yyyy \'at\' hh:mm a').format(date);
    } catch (e) {
      return '';
    }
  }

  String get _scheduledDateTime {
    if (widget.appointmentData == null) return '';
    final appointmentDate = widget.appointmentData!['appointment_date'] ?? '';
    final startTime = widget.appointmentData!['start_time'] ?? '';
    if (appointmentDate.isEmpty) return '';
    try {
      final date = DateTime.parse(appointmentDate);
      final dayName = DateFormat('EEEE').format(date);
      final formattedDate = DateFormat('MMM d, yyyy').format(date);
      String timeStr = '';
      if (startTime.isNotEmpty) {
        final timeParts = startTime.split(':');
        final hour = int.parse(timeParts[0]);
        final minute = int.parse(timeParts[1]);
        final dateTime = DateTime(date.year, date.month, date.day, hour, minute);
        timeStr = ' at ${DateFormat('h:mm a').format(dateTime)}';
      }
      return '$dayName, $formattedDate$timeStr';
    } catch (e) {
      return '$appointmentDate $startTime';
    }
  }

  double get _serviceTotal {
    if (widget.appointmentData == null) return 0;
    final services = widget.appointmentData!['services'] as List<dynamic>? ?? [];
    double total = 0;
    for (var service in services) {
      total += (service['price_at_booking'] ?? 0).toDouble();
    }
    return total;
  }

  double get _totalPrice {
    if (widget.appointmentData == null) return 0;
    return (widget.appointmentData!['total_price'] ?? 0).toDouble();
  }

  LatLng get _businessLocation {
    if (widget.appointmentData == null) return const LatLng(21.23219735271845, 72.89891987782647);
    final business = widget.appointmentData!['business'];
    if (business != null) {
      final lat = business['latitude'];
      final lng = business['longitude'];
      if (lat != null && lng != null) {
        return LatLng(lat.toDouble(), lng.toDouble());
      }
    }
    return const LatLng(21.23219735271845, 72.89891987782647);
  }

  CameraPosition get _kGooglePlex => CameraPosition(
    target: _businessLocation,
    zoom: 14.4746,
  );
  
  @override
  void dispose() {
    _reviewController.dispose();
    super.dispose();
  }
  
  // Get status text and color based on appointment status
  String get _statusText {
    switch (widget.appointmentStatus?.toLowerCase()) {
      case 'completed':
        return 'Completed';
      case 'cancelled':
        return 'Cancelled';
      default:
        return 'Upcoming';
    }
  }
  
  Color get _statusColor {
    switch (widget.appointmentStatus?.toLowerCase()) {
      case 'completed':
        return Colors.green;
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.green; // Changed from orange to green for upcoming
    }
  }
  
  void updateRating(double value) {
    setState(() {
      rating = value;
    });
  }
  
  void _showRatingModal() {
    showModalBottomSheet(
      enableDrag: true,
      isDismissible: true,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      backgroundColor: notifier.getBackgroundColor,
      context: context,
      builder: (context) => _RatingModalContent(
        initialRating: rating,
        initialComment: reviewComment,
        onSubmit: (newRating, newComment) {
          setState(() {
            rating = newRating;
            reviewComment = newComment;
            isRatingSubmitted = true;
          });
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    notifier = Provider.of<ColorProvider>(context, listen: true);
    return Scaffold(
      backgroundColor: notifier.getBackgroundColor,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: SafeArea(
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(6.0),
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      Navigator.pop(context);
                    });
                  },
                  child: Container(
                    height: 45,
                    width: 45,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: notifier.borderColor,
                        width: 0.5,
                      ),
                      // color: Colors.redAccent,
                    ),
                    child: Center(
                      child: SvgPicture.asset(
                        "Assets/Svgs/arrow_left.svg",
                        width: 25,
                        height: 25,
                        colorFilter: ColorFilter.mode(
                            notifier.mainTextColor, BlendMode.srcIn),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 5),
              Text(
                "Summary",
                style: GoogleFonts.manrope(
                  color: notifier.mainTextColor,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Map banner at the top with buttons
            Container(
              height: MediaQuery.of(context).size.height * 0.25,
              width: double.maxFinite,
              margin: const EdgeInsets.all(8.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: notifier.borderColor,
                  width: 0.5,
                ),
              ),
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: GoogleMap(
                      mapType: MapType.normal,
                      initialCameraPosition: _kGooglePlex,
                      onMapCreated: (GoogleMapController controller) {
                        _controller.complete(controller);
                      },
                    ),
                  ),
                  // Buttons overlay
                  Positioned(
                    bottom: 15,
                    right: 15,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // WhatsApp button (outline style)
                        GestureDetector(
                          onTap: () {
                            // Handle WhatsApp action
                            // You can use url_launcher to open WhatsApp
                          },
                          child: Container(
                            width: 45,
                            height: 45,
                            margin: const EdgeInsets.only(right: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50),
                              color: Colors.transparent,
                              border: Border.all(
                                width: 1.0,
                                color: notifier.borderColor,
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: SvgPicture.asset(
                                "Assets/Svgs/01Whatsapp.svg",
                                colorFilter: ColorFilter.mode(
                                  notifier.borderColor,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                          ),
                        ),
                        // Directions button
                        GestureDetector(
                          onTap: () {
                            // Handle directions action
                            // Open maps with directions
                          },
                          child: Container(
                            width: 45,
                            height: 45,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50),
                              color: notifier.primaryColor,
                              border: Border.all(
                                width: 0.70,
                                color: Colors.greenAccent.withOpacity(0.20),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: SvgPicture.asset(
                                "Assets/Svgs/Direction-Icon.svg",
                                colorFilter: const ColorFilter.mode(
                                  Colors.black,
                                  BlendMode.srcIn,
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
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Date and time the order was placed
              if (_orderPlacedDate.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 15.0),
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        "Assets/Svgs/clock-icon.svg",
                        height: 16,
                        width: 16,
                        colorFilter: ColorFilter.mode(
                          notifier.descriptionText,
                          BlendMode.srcIn,
                        ),
                      ),
                      const SizedBox(width: 5),
                      Text(
                        "Order placed: $_orderPlacedDate",
                        style: GoogleFonts.manrope(
                          color: notifier.descriptionText,
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              // Service name heading
              Text(
                _serviceName,
                style: GoogleFonts.manrope(
                  color: notifier.mainTextColor,
                  fontWeight: FontWeight.w700,
                  fontSize: 22,
                ),
              ),
              const SizedBox(height: 12),
              // Service provider/customer name with circle image
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: notifier.borderColor,
                      image: _providerImage != null
                          ? DecorationImage(
                              image: NetworkImage(_providerImage!),
                              fit: BoxFit.cover,
                            )
                          : null,
                    ),
                    child: _providerImage == null
                        ? Icon(
                            Icons.person,
                            size: 20,
                            color: notifier.descriptionText,
                          )
                        : null,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    _providerName,
                    style: GoogleFonts.manrope(
                      color: notifier.descriptionText,
                      fontWeight: FontWeight.w400,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              // Status button/indicator
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: _statusColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: _statusColor,
                    width: 1,
                  ),
                ),
                child: Text(
                  _statusText,
                  style: GoogleFonts.manrope(
                    color: _statusColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ),
              const SizedBox(height: 25),
              // Scheduled day and time
              Text(
                "Scheduled",
                style: GoogleFonts.manrope(
                  color: notifier.mainTextColor,
                  fontWeight: FontWeight.w800,
                  fontSize: 18,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  SvgPicture.asset(
                    "Assets/Svgs/Calender Icon.svg",
                    height: 18,
                    width: 18,
                    colorFilter: ColorFilter.mode(
                      notifier.descriptionText,
                      BlendMode.srcIn,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      _scheduledDateTime,
                      style: GoogleFonts.manrope(
                        color: notifier.mainTextColor,
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 25),
              // Conditional sections based on appointment status
              if (widget.appointmentStatus?.toLowerCase() == 'completed') ...[
                // Rating section for completed appointments
                if (!isRatingSubmitted) ...[
                  // Show "Leave a rating" button if not yet submitted
                  GestureDetector(
                    onTap: _showRatingModal,
                    child: Container(
                      width: double.maxFinite,
                      height: 55,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(
                          color: notifier.borderColor,
                          width: 0.5,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          "Leave a rating",
                          style: GoogleFonts.manrope(
                            color: notifier.mainTextColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ] else ...[
                  // Show submitted review (rating + comment combined)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Your review",
                            style: GoogleFonts.manrope(
                              color: notifier.mainTextColor,
                              fontWeight: FontWeight.w800,
                              fontSize: 18,
                            ),
                          ),
                          GestureDetector(
                            onTap: _showRatingModal,
                            child: SvgPicture.asset(
                              "Assets/Svgs/pen_edit.svg",
                              height: 20,
                              width: 20,
                              colorFilter: ColorFilter.mode(
                                notifier.mainTextColor,
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),
                      Row(
                        children: [
                          PannableRatingBar(
                            rate: rating,
                            onChanged: null, // Disable interaction after submission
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
                                  height: 30,
                                  width: 30,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            '$rating',
                            style: GoogleFonts.manrope(
                              color: notifier.mainTextColor,
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      if (reviewComment.isNotEmpty) ...[
                        const SizedBox(height: 15),
                        Text(
                          reviewComment,
                          style: GoogleFonts.manrope(
                            color: notifier.mainTextColor,
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
                const SizedBox(height: 25),
              ] else if (widget.appointmentStatus?.toLowerCase() != 'cancelled') ...[
                // Arrival reminder for upcoming appointments (plain text, no container)
                Text(
                  "Please arrive at least 10 minutes before appointment",
                  style: GoogleFonts.manrope(
                    color: notifier.descriptionText,
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 25),
              ],
              // Payment summary section
              Text(
                "Payment summary",
                style: GoogleFonts.manrope(
                  color: notifier.mainTextColor,
                  fontWeight: FontWeight.w800,
                  fontSize: 18,
                ),
              ),
              SizedBox(
                child: Column(
                  children: [
                    const SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.only(left: 2, right: 2),
                      child: Row(
                        children: [
                          Text(
                            "Service total",
                            style: GoogleFonts.manrope(
                              color: notifier.borderColor,
                              fontWeight: FontWeight.w400,
                              fontSize: 16,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            "\$${_serviceTotal.toStringAsFixed(2)}",
                            style: GoogleFonts.manrope(
                              color: notifier.mainTextColor,
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 5),
                    Padding(
                      padding: const EdgeInsets.only(left: 2, right: 2),
                      child: Row(
                        children: [
                          Text(
                            "Taxes & Fee",
                            style: GoogleFonts.manrope(
                              color: notifier.borderColor,
                              fontWeight: FontWeight.w400,
                              fontSize: 16,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            "-",
                            style: GoogleFonts.manrope(
                              color: notifier.mainTextColor,
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 5),
                    Padding(
                      padding: const EdgeInsets.only(left: 2, right: 2),
                      child: Row(
                        children: [
                          Text(
                            "Total",
                            style: GoogleFonts.manrope(
                              color: notifier.mainTextColor,
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            "\$${_totalPrice.toStringAsFixed(2)}",
                            style: GoogleFonts.manrope(
                              color: notifier.mainTextColor,
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(4, 15, 4, 15),
                child: Container(
                  height: 1,
                  width: double.maxFinite,
                  color: notifier.borderColor,
                ),
              ),
              SizedBox(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Cancellation & reschedule policy",
                      style: GoogleFonts.manrope(
                        color: notifier.mainTextColor,
                        fontWeight: FontWeight.w800,
                        fontSize: 18,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      "Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatable vitae dicta sunt explicabo.",
                      style: GoogleFonts.manrope(
                        color: notifier.borderColor,
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 4,
                      textAlign: TextAlign.start,
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(4, 15, 4, 15),
                child: Container(
                  height: 1,
                  width: double.maxFinite,
                  color: notifier.borderColor,
                ),
              ),
                  // Tip section commented out
                  // const SizedBox(height: 10),
                  // Text(
                  //   "Add  a tip to thank the professional",
                  //   style: GoogleFonts.manrope(
                  //     color: notifier.mainTextColor,
                  //     fontWeight: FontWeight.w800,
                  //     fontSize: 18,
                  //   ),
                  // ),
                  // const SizedBox(height: 10),
                  // SizedBox(
                  //   height: 45,
                  //   child: ListView.builder(
                  //     scrollDirection: Axis.horizontal,
                  //     shrinkWrap: true,
                  //     itemCount: 4,
                  //     itemBuilder: (context, index) {
                  //       return Padding(
                  //         padding: const EdgeInsets.fromLTRB(3, 0, 3, 0),
                  //         child: Container(
                  //           height: 40,
                  //           width: MediaQuery.of(context).size.width * 0.22,
                  //           decoration: BoxDecoration(
                  //             borderRadius: BorderRadius.circular(30),
                  //             border: Border.all(
                  //               width: 0.5,
                  //               color: notifier.borderColor,
                  //             ),
                  //           ),
                  //           child: Center(
                  //             child: Text(
                  //               "\$${_currency[index]}",
                  //               style: GoogleFonts.manrope(
                  //                 color: notifier.mainTextColor,
                  //                 fontWeight: FontWeight.w500,
                  //                 fontSize: 15,
                  //               ),
                  //             ),
                  //           ),
                  //         ),
                  //       );
                  //     },
                  //   ),
                  // ),
                  const SizedBox(height: 30),
                  // Action buttons based on appointment status
                  if (widget.appointmentStatus?.toLowerCase() == 'upcoming') ...[
                    // Reschedule and Cancel buttons for upcoming appointments
                    Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              // Handle reschedule action
                              // Navigator.push(context, MaterialPageRoute(...));
                            },
                            child: Container(
                              height: 55,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(30),
                                border: Border.all(
                                  color: notifier.borderColor,
                                  width: 0.5,
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  "Reschedule",
                                  style: GoogleFonts.manrope(
                                    color: notifier.mainTextColor,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              // Handle cancel action
                              // Show confirmation dialog or navigate
                            },
                            child: Container(
                              height: 55,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(30),
                                color: Colors.transparent,
                                border: Border.all(
                                  color: notifier.borderColor,
                                  width: 0.5,
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  "Cancel",
                                  style: GoogleFonts.manrope(
                                    color: notifier.mainTextColor,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ] else if (widget.appointmentStatus?.toLowerCase() == 'completed') ...[
                    // Book again button for completed appointments
                    GestureDetector(
                      onTap: () {
                        // Handle book again action
                        // Navigator.push(context, MaterialPageRoute(...));
                      },
                      child: Container(
                        width: double.maxFinite,
                        height: 55,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          color: notifier.primaryColor,
                        ),
                        child: Center(
                          child: Text(
                            "Book again",
                            style: GoogleFonts.manrope(
                              color: Colors.black,
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

List<String> _currency = [
  "5.00",
  "10.00",
  "15.00",
  "20.00",
];
final List<String> salonFacilities = [
  "Bridal Packages",
  "Massage Services",
  "Makeup Services",
  "Hair Coloring",
  "Nail Art",
  "Eyebrow & Eyelash",
];
final List<String> salonFacilitiesPhotos = [
  "Assets/Png/004_Bridal.jpg",
  "Assets/Png/002_massage.png",
  "Assets/Png/003_mackup.jpeg",
  "Assets/Png/001_hair_color.jpg",
  "Assets/Png/005_nail_arts.jpg",
  "Assets/Png/006_eyebrow.jpg",
];

