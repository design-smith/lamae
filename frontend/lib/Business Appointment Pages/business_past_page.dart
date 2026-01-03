import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:salontreand/Appointment%20Pages/summary_page.dart';
import 'package:salontreand/Variables/dark_light_color.dart';
import 'package:salontreand/services/api_service.dart';

class BusinessPastPage extends StatefulWidget {
  const BusinessPastPage({super.key});

  @override
  State<BusinessPastPage> createState() => _BusinessPastPageState();
}

class _BusinessPastPageState extends State<BusinessPastPage> {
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
      // Fetch completed and cancelled appointments
      final response = await ApiService.getBusinessAppointments(
        status: 'completed',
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
                          'No past appointments',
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
                                padding:
                                    const EdgeInsets.only(left: 6, right: 6, top: 5),
                                child: ListView.builder(
                                  itemCount: _appointments.length,
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemBuilder: (context, index) {
                                    return _clientAppointmentCard(
                                        _appointments[index]);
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

  Widget _clientAppointmentCard(Map<String, dynamic> appointment) {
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
    final status = appointment['status'] ?? 'completed';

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
          setState(() {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) {
                  return SummaryPage(
                    appointmentStatus: status,
                    appointmentData: appointment,
                  );
                },
              ),
            );
          });
        },
        child: SizedBox(
          width: double.maxFinite,
          child: Column(
            children: [
              Row(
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
              // Action buttons for completed appointments only
              if (status == 'completed')
                Padding(
                  padding: const EdgeInsets.only(top: 12.0, left: 8, right: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Expanded(
                        child: Container(
                          height: 40,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: notifier.borderColor,
                              width: 0.5,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              "Review",
                              style: GoogleFonts.manrope(
                                color: notifier.mainTextColor,
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Container(
                          height: 40,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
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
                                fontWeight: FontWeight.w600,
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
      ),
    );
  }
}
