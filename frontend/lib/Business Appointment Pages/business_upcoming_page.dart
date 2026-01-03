import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:salontreand/Appointment%20Pages/summary_page.dart';
import 'package:salontreand/Variables/dark_light_color.dart';
import 'package:salontreand/services/api_service.dart';
import 'package:intl/intl.dart';

class BusinessUpcomingPage extends StatefulWidget {
  const BusinessUpcomingPage({super.key});

  @override
  State<BusinessUpcomingPage> createState() => _BusinessUpcomingPageState();
}

class _BusinessUpcomingPageState extends State<BusinessUpcomingPage> {
  late ColorProvider notifier;
  List<dynamic> _appointments = [];
  bool _isLoading = true;
  String? _error;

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
      final response = await ApiService.getBusinessAppointments(
        status: 'upcoming',
      );

      if (response['appointments'] != null) {
        setState(() {
          _appointments = List<dynamic>.from(response['appointments']);
          _isLoading = false;
        });
      } else {
        setState(() {
          _appointments = [];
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
                              Padding(
                                padding: const EdgeInsets.only(left: 6, right: 6, top: 5),
                                child: ListView.builder(
                                  itemCount: _appointments.length,
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemBuilder: (context, index) {
                                    return _clientAppointmentCard(_appointments[index], index);
                                  },
                                ),
                              ),
                              const SizedBox(height: 100),
                            ],
                          ),
                        ),
                      ),
      ),
    );
  }

  Widget _clientAppointmentCard(Map<String, dynamic> appointment, int index) {
    // Extract customer info
    final customer = appointment['customer'] ?? {};
    final customerName =
        '${customer['first_name'] ?? ''} ${customer['last_name'] ?? ''}'.trim();
    final customerPhone = customer['phone'] ?? '';
    final customerImage = customer['profile_image_url'];

    // Extract appointment details
    final totalPrice = (appointment['total_price'] ?? 0).toDouble();
    final appointmentDate = appointment['appointment_date'] ?? '';
    final startTime = appointment['start_time'] ?? '';

    // Format date and time
    String formattedDate = '';
    if (appointmentDate.isNotEmpty) {
      try {
        final date = DateTime.parse(appointmentDate);
        String timeStr = '';
        if (startTime.isNotEmpty) {
          final timeParts = startTime.split(':');
          final hour = int.parse(timeParts[0]);
          final minute = int.parse(timeParts[1]);
          final dateTime =
              DateTime(date.year, date.month, date.day, hour, minute);
          timeStr = DateFormat('h:mm a').format(dateTime);
        }
        final dateStr = DateFormat('dd MMM').format(date);
        formattedDate = '$timeStr - $dateStr';
      } catch (e) {
        formattedDate = '$startTime - $appointmentDate';
      }
    }

    // Get services
    final services = appointment['services'] as List<dynamic>? ?? [];
    final serviceNames = services
        .map((s) => s['service_name']?.toString() ?? '')
        .where((name) => name.isNotEmpty)
        .toList();
    final servicesText =
        serviceNames.isEmpty ? 'No services' : serviceNames.join(', ');

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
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
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Client profile image
              Container(
                height: MediaQuery.of(context).size.height * 0.12,
                width: MediaQuery.of(context).size.width * 0.32,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(
                    Radius.circular(15),
                  ),
                  color: notifier.borderColor,
                  image: customerImage != null
                      ? DecorationImage(
                          image: NetworkImage(customerImage),
                          fit: BoxFit.cover,
                        )
                      : null,
                ),
                child: customerImage == null
                    ? Center(
                        child: Icon(
                          Icons.person,
                          size: 40,
                          color: notifier.descriptionText,
                        ),
                      )
                    : null,
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(left: 12, top: 5),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Client name with price on the same line
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              customerName.isEmpty
                                  ? 'Unknown Customer'
                                  : customerName,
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
                      if (customerPhone.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        // Phone/Contact with icon
                        Row(
                          children: [
                            SvgPicture.asset(
                              "Assets/Svgs/call-icon.svg",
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
                                customerPhone,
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
                      ],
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
}


