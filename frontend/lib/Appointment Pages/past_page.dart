import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:salontreand/Appointment%20Pages/summary_page.dart';
import 'package:salontreand/Variables/dark_light_color.dart';
import 'package:salontreand/services/api_service.dart';
import 'package:intl/intl.dart';

class PastPage extends StatefulWidget {
  const PastPage({super.key});

  @override
  State<PastPage> createState() => _PastPageState();
}

class _PastPageState extends State<PastPage> {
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
      // Fetch past appointments (completed and cancelled)
      final response = await ApiService.getCustomerAppointments(status: 'past');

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
      //debugPrint('Error loading past appointments: $e');
      setState(() {
        _error = 'Failed to load appointments';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    notifier = Provider.of<ColorProvider>(context, listen: true);
    return Scaffold(
      backgroundColor: notifier.getBackgroundColor,
      body: _isLoading
          ? Center(
              child: CircularProgressIndicator(color: notifier.primaryColor),
            )
          : _error != null
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _error!,
                        style: GoogleFonts.manrope(color: notifier.mainTextColor),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: _loadAppointments,
                        style: ElevatedButton.styleFrom(
                            backgroundColor: notifier.primaryColor),
                        child:
                            Text('Retry', style: GoogleFonts.manrope(color: Colors.black)),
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
                              padding: const EdgeInsets.only(left: 6, right: 6, top: 5),
                              child: ListView.builder(
                                itemCount: _appointments.length,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder: (context, index) {
                                  return _buildAppointmentCard(_appointments[index]);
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

  Widget _buildAppointmentCard(Map<String, dynamic> appointment) {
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
    final businessName =
        (business['name'] ?? appointment['business_name'] ?? 'Unknown Business')
            .toString()
            .toUpperCase();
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
    final servicesText = serviceNames.isEmpty ? 'No services' : serviceNames.join(', ');

    // Get status
    final status = appointment['status'] ?? 'completed';
    final isCompleted = status == 'completed';

    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(
          builder: (context) {
            return SummaryPage(
              appointmentStatus: status,
              appointmentData: appointment,
            );
          },
        ));
      },
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: MediaQuery.of(context).size.height * 0.12,
                  width: MediaQuery.of(context).size.width * 0.32,
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.all(Radius.circular(15)),
                    color: notifier.borderColor,
                    image: businessImage != null &&
                            businessImage.toString().startsWith('http')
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
                                textAlign: TextAlign.left,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          servicesText,
                          style: GoogleFonts.manrope(
                            color: notifier.descriptionText,
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                          ),
                          textAlign: TextAlign.left,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Only show Review and Reschedule buttons if completed
          if (isCompleted) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 8, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Container(
                    height: 40,
                    width: MediaQuery.of(context).size.width * 0.45,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: notifier.borderColor, width: 0.5),
                    ),
                    child: Center(
                      child: Text(
                        "Review",
                        style: GoogleFonts.manrope(
                          color: notifier.descriptionText,
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  ),
                  Container(
                    height: 40,
                    width: MediaQuery.of(context).size.width * 0.45,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      color: notifier.primaryColor,
                    ),
                    child: Center(
                      child: Text(
                        "Reschedule",
                        style: GoogleFonts.manrope(
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
