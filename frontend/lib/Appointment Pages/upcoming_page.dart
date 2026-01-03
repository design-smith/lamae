import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import 'package:salontreand/Appointment%20Pages/summary_page.dart';
import 'package:salontreand/Variables/dark_light_color.dart';
import 'package:salontreand/services/api_service.dart';
import 'package:intl/intl.dart';

class UpcomingPage extends StatefulWidget {
  final int sIndex;

  const UpcomingPage({super.key, required this.sIndex});

  @override
  State<UpcomingPage> createState() => _UpcomingPageState();
}

class _UpcomingPageState extends State<UpcomingPage> {
  late ColorProvider notifier;
  List<bool> switchStates = [];
  List<dynamic> _appointments = [];
  bool _isLoading = true;
  String? _error;

  final Completer<GoogleMapController> _controller =
      Completer<GoogleMapController>();

  static const CameraPosition _kGooglePlex = CameraPosition(
    bearing: 21.23219735271845,
    target: LatLng(21.23219735271845, 72.89891987782647),
    tilt: 72.89891987782647,
    zoom: 12.5050,
  );

  @override
  void initState() {
    super.initState();
    _loadAppointments();
  }

  Future<void> _loadAppointments() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final response = await ApiService.getCustomerAppointments(
        status: 'upcoming',
      );

      if (response['appointments'] != null) {
        final appointments = List<dynamic>.from(response['appointments']);
        setState(() {
          _appointments = appointments;
          // Initialize switch states for each appointment
          switchStates = List.generate(appointments.length, (index) => false);
          _isLoading = false;
        });
      } else {
        setState(() {
          _appointments = [];
          switchStates = [];
          _isLoading = false;
        });
      }
    } catch (e) {
      //debugPrint('Error loading appointments: $e');
      setState(() {
        _error = 'Failed to load appointments';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    notifier = Provider.of<ColorProvider>(context, listen: true);
    return SafeArea(
      child: Scaffold(
        backgroundColor: notifier.getBackgroundColor,
        body: _isLoading
            ? Center(
                child: CircularProgressIndicator(
                  color: notifier.primaryColor,
                ),
              )
            : _error != null
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          _error!,
                          style: GoogleFonts.manrope(
                            color: notifier.mainTextColor,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: _loadAppointments,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: notifier.primaryColor,
                          ),
                          child: Text(
                            'Retry',
                            style: GoogleFonts.manrope(
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                : _appointments.isEmpty
                    ? Center(
                        child: Text(
                          'No upcoming appointments',
                          style: GoogleFonts.manrope(
                            color: notifier.descriptionText,
                            fontSize: 16,
                          ),
                        ),
                      )
                    : RefreshIndicator(
                        onRefresh: _loadAppointments,
                        color: notifier.primaryColor,
                        child: SingleChildScrollView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          child: Column(
                            children: [
                              widget.sIndex == 0 ? _salonContainer() : _locationContainer(),
                              const SizedBox(height: 100,)
                            ],
                          ),
                        ),
                      ),
      ),
    );
  }

  Widget _salonContainer() {
    return Padding(
      padding: const EdgeInsets.only(left: 6, right: 6, top: 5),
      child: ListView.builder(
        itemCount: _appointments.length,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          final appointment = _appointments[index];
          return _buildSalonAppointmentCard(appointment, index);
        },
      ),
    );
  }

  Widget _buildSalonAppointmentCard(Map<String, dynamic> appointment, int index) {
    // Parse appointment date
    final appointmentDateStr = appointment['appointment_date'] ?? '';
    final startTime = appointment['start_time'] ?? '';
    String formattedDate = '';
    if (appointmentDateStr.isNotEmpty) {
      try {
        final date = DateTime.parse(appointmentDateStr);
        String timeStr = '';
        if (startTime.isNotEmpty) {
          final timeParts = startTime.split(':');
          final hour = int.parse(timeParts[0]);
          final minute = int.parse(timeParts[1]);
          final dateTime = DateTime(date.year, date.month, date.day, hour, minute);
          timeStr = DateFormat('h:mm a').format(dateTime);
        }
        final dateStr = DateFormat('dd MMM').format(date);
        formattedDate = '$timeStr - $dateStr';
      } catch (e) {
        formattedDate = '$startTime - $appointmentDateStr';
      }
    }

    // Get business info
    final business = appointment['business'] ?? {};
    final businessName = (business['name'] ?? appointment['business_name'] ?? 'Unknown Business').toString().toUpperCase();
    final businessAddress = business['address'] ?? appointment['business_address'] ?? 'No address';
    final businessImage = business['logo_url'] ?? business['profile_image_url'];

    // Get total price
    final totalPrice = (appointment['total_price'] ?? 0).toDouble();

    // Get services
    final services = appointment['services'] as List<dynamic>? ?? [];
    final serviceNames = services
        .map((s) => s['service_name']?.toString() ?? '')
        .where((name) => name.isNotEmpty)
        .toList();
    final servicesText = serviceNames.isEmpty
        ? 'No services'
        : serviceNames.join(', ');

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) {
              return SummaryPage(
                appointmentStatus: 'upcoming',
                appointmentData: appointment,
              );
            },
          ),
        );
      },
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.18,
        width: double.maxFinite,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: MediaQuery.of(context).size.height * 0.12,
                width: MediaQuery.of(context).size.width * 0.32,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(
                    Radius.circular(15),
                  ),
                  color: notifier.borderColor,
                  image: businessImage != null && businessImage.toString().startsWith('http')
                      ? DecorationImage(
                          image: NetworkImage(businessImage),
                          fit: BoxFit.cover,
                        )
                      : const DecorationImage(
                          image: AssetImage("Assets/Image/salon-10.jpg"),
                          fit: BoxFit.cover,
                        ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(left: 12, top: 5),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title with price on the same line
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              businessName,
                              style: GoogleFonts.manrope(
                                color: notifier.mainTextColor,
                                fontWeight: FontWeight.w600,
                                fontSize: 15,
                              ),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Text(
                            '\$${totalPrice.toStringAsFixed(2)}',
                            style: GoogleFonts.manrope(
                              color: notifier.mainTextColor,
                              fontWeight: FontWeight.w600,
                              fontSize: 15,
                            ),
                            textAlign: TextAlign.right,
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      // Date and time
                      Row(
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
                            formattedDate,
                            style: GoogleFonts.manrope(
                              color: notifier.descriptionText,
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      // Address with location icon
                      Row(
                        children: [
                          SvgPicture.asset(
                            "Assets/Svgs/location-01.svg",
                            height: 16,
                            width: 16,
                            colorFilter: ColorFilter.mode(
                              notifier.descriptionText,
                              BlendMode.srcIn,
                            ),
                          ),
                          const SizedBox(width: 5),
                          Expanded(
                            child: Text(
                              businessAddress,
                              style: GoogleFonts.manrope(
                                color: notifier.descriptionText,
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                              ),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      // Service(s) only (no label)
                      Text(
                        servicesText,
                        style: GoogleFonts.manrope(
                          color: notifier.descriptionText,
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _locationContainer() {
    return Padding(
      padding: const EdgeInsets.only(left: 6, right: 6, top: 5),
      child: ListView.builder(
        physics: const NeverScrollableScrollPhysics(),
        itemCount: _appointments.length,
        shrinkWrap: true,
        itemBuilder: (context, index) {
          final appointment = _appointments[index];
          return _buildLocationAppointmentCard(appointment, index);
        },
      ),
    );
  }

  Widget _buildLocationAppointmentCard(Map<String, dynamic> appointment, int index) {
    // Parse appointment date
    final appointmentDate = DateTime.parse(appointment['appointment_date_time']);
    final dateFormat = DateFormat('h:mm a - dd MMM');
    final formattedDate = dateFormat.format(appointmentDate);

    // Get business name
    final businessName = appointment['business_name']?.toString() ?? 'Unknown Business';

    // Get business address
    final businessAddress = appointment['business_address'] ?? 'No address';

    // Get services
    final services = appointment['services'] as List<dynamic>? ?? [];
    final serviceNames = services
        .map((s) => s['service_name']?.toString() ?? '')
        .where((name) => name.isNotEmpty)
        .toList();
    final servicesText = serviceNames.isEmpty
        ? 'No services'
        : serviceNames.join(', ');

    // Initialize switch state if needed
    if (index >= switchStates.length) {
      switchStates.add(false);
    }
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.42,
      width: double.maxFinite,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              clipBehavior: Clip.antiAliasWithSaveLayer,
              foregroundDecoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                border: Border.all(
                  width: 0.5,
                  color: notifier.borderColor,
                ),
              ),
              height: MediaQuery.of(context).size.height * 0.24,
              width: MediaQuery.of(context).size.width * 0.99,
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.40),
                borderRadius: const BorderRadius.all(
                  Radius.circular(25),
                ),
              ),
              child: GoogleMap(
                mapType: MapType.normal,
                initialCameraPosition: _kGooglePlex,
                onMapCreated: (GoogleMapController controller) {
                  if (!_controller.isCompleted) {
                    _controller.complete(controller);
                  }
                },
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 12, top: 5, right: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                SizedBox(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        businessName,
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
                Text(
                  businessAddress,
                  style: GoogleFonts.manrope(
                    color: notifier.descriptionText,
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
                const SizedBox(height: 5),
                Wrap(
                  children: [
                    Text(
                      "Services : ",
                      style: GoogleFonts.manrope(
                        color: notifier.mainTextColor,
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      servicesText,
                      style: GoogleFonts.manrope(
                        color: notifier.descriptionText,
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                      ),
                      textAlign: TextAlign.start,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 5),
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 4, 4, 4),
            child: Container(
              width: double.maxFinite,
              height: 40,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                color: notifier.isDark
                    ? const Color(0xfff8f8f8).withOpacity(0.10)
                    : Colors.blue.withOpacity(0.04),
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(8, 0, 8, 0),
                child: Center(
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: SvgPicture.asset(
                          "Assets/Svgs/clock-icon.svg",
                          height: 18,
                          width: 18,
                          colorFilter: ColorFilter.mode(
                            notifier.mainTextColor,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                      Text(
                        formattedDate,
                        style: GoogleFonts.manrope(
                          color: notifier.descriptionText,
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                        ),
                      ),
                      const Spacer(),
                      Transform.scale(
                        scale: 0.7,
                        child: CupertinoSwitch(
                          activeColor: notifier.primaryColor,
                          value: switchStates[index],
                          onChanged: (bool value) {
                            setState(() {
                              switchStates[index] = value;
                            });
                          },
                        ),
                      ),
                      Text(
                        "30 min before ",
                        style: GoogleFonts.manrope(
                          color: notifier.descriptionText,
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(width: 5),
                      Padding(
                        padding: const EdgeInsets.all(3.0),
                        child: SvgPicture.asset(
                          "Assets/Svgs/arrow-down.svg",
                          height: 18,
                          width: 18,
                          colorFilter: ColorFilter.mode(
                            notifier.mainTextColor,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future openDilougeForDeletePopup() {
    return showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Padding(
              padding: const EdgeInsets.all(12.0),
              child: AlertDialog(
                contentPadding: EdgeInsets.zero,
                insetPadding: EdgeInsets.zero,
                backgroundColor: notifier.getBackgroundColor,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
                actions: [
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          GestureDetector(
                            onTap: () {
                              Navigator.pop(context);
                            },
                            child: Align(
                              alignment: Alignment.topRight,
                              child: Icon(Icons.close,
                                  color: notifier.mainTextColor),
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              color: notifier.primaryColor,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: notifier.primaryColor.withOpacity(0.50),
                                width: 10,
                                strokeAlign: 0.5,
                              ),
                            ),
                            padding: const EdgeInsets.all(25),
                            child: SvgPicture.asset(
                              "Assets/Svgs/Delete_Dustbin.svg",
                              height: 25,
                              width: 25,
                              // colorFilter:
                              // // const ColorFilter.mode(
                              // //   Colors.black,
                              // //   BlendMode
                              //       .srcIn, // Use srcIn to apply the color effectively
                              // ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            "Cancellation of appointment",
                            style: GoogleFonts.manrope(
                              color: notifier.mainTextColor,
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "Are you sure you want to cancel this appointment?",
                            style: GoogleFonts.manrope(
                              color: notifier.descriptionText,
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                            ),
                            textAlign: TextAlign.center,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 2,
                          ),
                          const SizedBox(height: 25),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  Navigator.pop(context);
                                },
                                child: Container(
                                  height: 50,
                                  width:
                                      MediaQuery.of(context).size.width * 0.40,
                                  decoration: BoxDecoration(
                                    color: notifier.isDark
                                        ? const Color(0XFFF8F8F8)
                                            .withOpacity(0.10)
                                        : const Color(0XFFF8F8F8),
                                    borderRadius: BorderRadius.circular(50),
                                  ),
                                  child: Center(
                                    child: Text(
                                      "No",
                                      style: GoogleFonts.manrope(
                                        color: notifier.descriptionText,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 18,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              GestureDetector(
                                onTap: () {
                                  // Navigator.push(context, MaterialPageRoute(builder: (context) {
                                  //   return const SignInPage();
                                  // },));
                                },
                                child: Container(
                                  height: 50,
                                  width:
                                      MediaQuery.of(context).size.width * 0.40,
                                  decoration: BoxDecoration(
                                    color: notifier.primaryColor,
                                    borderRadius: BorderRadius.circular(50),
                                  ),
                                  child: Center(
                                    child: Text(
                                      "Yes",
                                      style: GoogleFonts.manrope(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 18,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),
                        ],
                      ),
                    ),
                  )
                ],
              ),
            );
          },
        );
      },
    );
  }
}
