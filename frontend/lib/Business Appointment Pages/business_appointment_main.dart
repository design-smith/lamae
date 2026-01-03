import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:salontreand/Appointment%20Pages/summary_page.dart';
import 'package:salontreand/Business%20Appointment%20Pages/business_past_page.dart';
import 'package:salontreand/Business%20Appointment%20Pages/business_upcoming_page.dart';
import 'package:salontreand/Variables/dark_light_color.dart';
import 'package:salontreand/services/api_service.dart';
import 'package:table_calendar/table_calendar.dart';

import '../business_bottom_navigation_bar.dart';

class BusinessAppointmentMain extends StatefulWidget {
  const BusinessAppointmentMain({super.key});

  @override
  State<BusinessAppointmentMain> createState() => _BusinessAppointmentMainState();
}

class _BusinessAppointmentMainState extends State<BusinessAppointmentMain>
    with SingleTickerProviderStateMixin {
  int _selectedIndex = 0;
  late TabController _tabController;
  bool _isCalendarView = false;
  DateTime _selectedDay = DateTime.now();
  DateTime _focusedDay = DateTime.now();
  late ColorProvider notifier;

  // Real data from database
  List<dynamic> _allAppointments = [];
  bool _isLoading = true;
  String? _error;

  // Get appointments for a specific date
  List<dynamic> _getAppointmentsForDate(DateTime date) {
    return _allAppointments.where((appointment) {
      final appointmentDateStr = appointment['appointment_date'] ?? '';
      if (appointmentDateStr.isEmpty) return false;
      
      try {
        final appointmentDate = DateTime.parse(appointmentDateStr);
        final isSameDay = appointmentDate.year == date.year &&
            appointmentDate.month == date.month &&
            appointmentDate.day == date.day;
        
        final status = appointment['status'] ?? '';
        if (_selectedIndex == 0) {
          // Upcoming tab - show confirmed/pending appointments
          return isSameDay && (status == 'confirmed' || status == 'pending');
        } else {
          // Past tab - show completed or cancelled appointments
          return isSameDay && (status == 'completed' || status == 'cancelled');
        }
      } catch (e) {
        return false;
      }
    }).toList();
  }

  // Get all dates that have appointments
  Set<DateTime> _getAppointmentDates() {
    final dates = <DateTime>{};
    for (var appointment in _allAppointments) {
      final dateStr = appointment['appointment_date'] ?? '';
      if (dateStr.isNotEmpty) {
        try {
          final date = DateTime.parse(dateStr);
          dates.add(DateTime(date.year, date.month, date.day));
        } catch (e) {
          // Skip invalid dates
        }
      }
    }
    return dates;
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      setState(() {
        _selectedIndex = _tabController.index;
      });
    });
    _loadAppointments();
  }

  Future<void> _loadAppointments() async {
    try {
      setState(() {
        _isLoading = true;
        _error = null;
      });

      // Fetch all appointments (both upcoming and past)
      final response = await ApiService.getBusinessAppointments();
      
      setState(() {
        _allAppointments = response['appointments'] ?? [];
        _isLoading = false;
      });
    } on ApiException catch (e) {
      setState(() {
        _error = e.message;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = 'Failed to load appointments: ${e.toString()}';
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    notifier = Provider.of(context, listen: true);
    return Scaffold(
      backgroundColor: notifier.getBackgroundColor,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(140),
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
                      setState(() {
                        Navigator.pushReplacement(context, MaterialPageRoute(
                          builder: (context) {
                            return const BusinessBottomBar();
                          },
                        ));
                      });
                    },
                    child: Container(
                      width: 45,
                      height: 45,
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: notifier.borderColor,width: 0.5,),),
                      child: Center(
                        child: SvgPicture.asset(
                          "Assets/Svgs/arrow_left.svg",
                          height: 22,
                          width: 22,
                          colorFilter: ColorFilter.mode(
                              notifier.mainTextColor, BlendMode.srcIn,),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    "Appointments",
                    style: GoogleFonts.manrope(
                      color: notifier.mainTextColor,
                      fontWeight: FontWeight.w700,
                      fontSize: 18,
                    ),
                  ),
                ),
                // Calendar/List View Toggle
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _isCalendarView = !_isCalendarView;
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: notifier.borderColor,
                        width: 0.5,
                      ),
                    ),
                    child: Icon(
                      _isCalendarView ? Icons.list : Icons.calendar_today,
                      size: 20,
                      color: notifier.mainTextColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(100),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(15, 10, 15, 10),
              child:  Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  color: Colors.transparent,
                  border: Border.all(
                    width: 0.5,
                    color: notifier.borderColor,
                  ),),
                width: double.maxFinite,
                height: MediaQuery.of(context).size.height * 0.062,
                child: Padding(
                  padding: const EdgeInsets.all(0),
                  child: StatefulBuilder(builder: (context, setState) {
                    return TabBar(
                      overlayColor:
                      const WidgetStatePropertyAll(Colors.transparent),
                      labelPadding: const EdgeInsets.all(0),
                      dragStartBehavior: DragStartBehavior.start,
                      controller: _tabController,
                      unselectedLabelColor: Colors.transparent,
                      dividerColor: Colors.transparent,
                      indicatorColor: Colors.transparent,
                      tabs: [
                        Tab(
                          height: MediaQuery.of(context).size.height * 0.062,
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(3, 3, 4, 1),
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(40),
                                color: _selectedIndex == 0
                                    ? notifier.isDark
                                    ? const Color(0xfff8f8f8).withOpacity(0.10)
                                    : Colors.black
                                    : Colors
                                    .transparent,
                              ),
                              child: Center(
                                child: Text(
                                  "Upcoming",
                                  style: GoogleFonts.manrope(
                                    color: _selectedIndex == 0
                                        ? Colors.white
                                        : notifier.descriptionText,
                                    fontSize: 17,
                                    fontWeight: _selectedIndex == 0
                                        ? FontWeight.w700
                                        : FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Tab(
                          height: MediaQuery.of(context).size.height * 0.062,
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(4, 3, 3, 1),
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(40),
                                color: _selectedIndex == 1
                                    ? notifier.isDark
                                    ? const Color(0xfff8f8f8).withOpacity(0.10)
                                    : Colors.black
                                    : Colors
                                    .transparent,
                              ),
                              child: Center(
                                child: Text(
                                  "Past",
                                  style: GoogleFonts.manrope(
                                    color: _selectedIndex == 1
                                        ? Colors.white
                                        : notifier.descriptionText,
                                    fontSize: 17,
                                    fontWeight: _selectedIndex == 1
                                        ? FontWeight.w700
                                        : FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        )
                      ],
                    );
                  },),
                ),
              ),
            ),
          ),
        ),
      ),
      body: _isCalendarView
          ? _buildCalendarView()
          : TabBarView(
              controller: _tabController,
              children: [
                const BusinessUpcomingPage(),
                const BusinessPastPage(),
              ],
            ),
    );
  }

  Widget _buildCalendarView() {
    final appointmentsForSelectedDate = _getAppointmentsForDate(_selectedDay);
    final appointmentDates = _getAppointmentDates();

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          // Calendar
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: TableCalendar<dynamic>(
              firstDay: DateTime.utc(2020, 1, 1),
              lastDay: DateTime.utc(2030, 12, 31),
              focusedDay: _focusedDay,
              selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
              eventLoader: (day) {
                return _getAppointmentsForDate(day);
              },
              calendarStyle: CalendarStyle(
                outsideDaysVisible: false,
                weekendTextStyle: GoogleFonts.manrope(
                  color: notifier.mainTextColor,
                ),
                defaultTextStyle: GoogleFonts.manrope(
                  color: notifier.mainTextColor,
                ),
                selectedDecoration: BoxDecoration(
                  color: notifier.primaryColor,
                  shape: BoxShape.circle,
                ),
                todayDecoration: BoxDecoration(
                  color: notifier.primaryColor.withOpacity(0.3),
                  shape: BoxShape.circle,
                ),
                markerDecoration: BoxDecoration(
                  color: notifier.primaryColor,
                  shape: BoxShape.circle,
                ),
                selectedTextStyle: GoogleFonts.manrope(
                  color: notifier.isDark ? Colors.black : Colors.white,
                  fontWeight: FontWeight.w700,
                ),
                todayTextStyle: GoogleFonts.manrope(
                  color: notifier.mainTextColor,
                  fontWeight: FontWeight.w700,
                ),
              ),
              headerStyle: HeaderStyle(
                formatButtonVisible: false,
                titleCentered: true,
                titleTextStyle: GoogleFonts.manrope(
                  color: notifier.mainTextColor,
                  fontWeight: FontWeight.w700,
                  fontSize: 18,
                ),
                leftChevronIcon: SvgPicture.asset(
                  "Assets/Svgs/arrow_left.svg",
                  height: 25,
                  width: 25,
                  colorFilter: ColorFilter.mode(
                    notifier.mainTextColor,
                    BlendMode.srcIn,
                  ),
                ),
                rightChevronIcon: SvgPicture.asset(
                  "Assets/Svgs/arrow-right.svg",
                  height: 23,
                  width: 23,
                  colorFilter: ColorFilter.mode(
                    notifier.mainTextColor,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              daysOfWeekStyle: DaysOfWeekStyle(
                weekdayStyle: GoogleFonts.manrope(
                  color: notifier.descriptionText,
                  fontWeight: FontWeight.w600,
                ),
                weekendStyle: GoogleFonts.manrope(
                  color: notifier.descriptionText,
                  fontWeight: FontWeight.w600,
                ),
              ),
              onDaySelected: (selectedDay, focusedDay) {
                setState(() {
                  _selectedDay = selectedDay;
                  _focusedDay = focusedDay;
                });
              },
              onPageChanged: (focusedDay) {
                setState(() {
                  _focusedDay = focusedDay;
                });
              },
              calendarBuilders: CalendarBuilders(
                markerBuilder: (context, date, events) {
                  if (appointmentDates.contains(DateTime(date.year, date.month, date.day))) {
                    return Positioned(
                      bottom: 1,
                      child: Container(
                        width: 6,
                        height: 6,
                        decoration: BoxDecoration(
                          color: notifier.primaryColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
          ),
          const SizedBox(height: 20),
          // Appointments for selected date
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Appointments on ${_formatDate(_selectedDay)}",
                  style: GoogleFonts.manrope(
                    color: notifier.mainTextColor,
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 15),
                // Show filtered appointments
                if (appointmentsForSelectedDate.isEmpty)
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Center(
                      child: Text(
                        "No appointments for this date",
                        style: GoogleFonts.manrope(
                          color: notifier.descriptionText,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  )
                else
                  ...appointmentsForSelectedDate.map((appointment) {
                    return _buildAppointmentCard(appointment);
                  }).toList(),
              ],
            ),
          ),
          const SizedBox(height: 100),
        ],
      ),
    );
  }

  Widget _buildAppointmentCard(Map<String, dynamic> appointment) {
    // Extract customer info
    final customer = appointment['customer'] ?? {};
    final clientName =
        '${customer['first_name'] ?? ''} ${customer['last_name'] ?? ''}'.trim();
    final clientImage = customer['profile_image_url'];
    final phone = customer['phone'] ?? '';

    // Extract appointment details
    final totalPrice = (appointment['total_price'] ?? 0).toDouble();
    final appointmentDate = appointment['appointment_date'] ?? '';
    final startTime = appointment['start_time'] ?? '';
    final status = appointment['status'] ?? '';

    // Format date and time
    String formattedDateTime = '';
    if (appointmentDate.isNotEmpty) {
      try {
        final date = DateTime.parse(appointmentDate);
        String timeStr = '';
        if (startTime.isNotEmpty) {
          final timeParts = startTime.split(':');
          final hour = int.parse(timeParts[0]);
          final minute = int.parse(timeParts[1]);
          final dateTime = DateTime(date.year, date.month, date.day, hour, minute);
          timeStr = DateFormat('h:mm a').format(dateTime);
        }
        final dateStr = DateFormat('dd MMM').format(date);
        formattedDateTime = '$timeStr - $dateStr';
      } catch (e) {
        formattedDateTime = '$startTime - $appointmentDate';
      }
    }

    // Extract services
    final services = appointment['services'] as List<dynamic>? ?? [];
    final serviceNames = services.map((s) => s['service_name'] ?? '').join(', ');

    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: GestureDetector(
        onTap: () {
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
        },
        child: Container(
          padding: const EdgeInsets.all(12.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            border: Border.all(
              color: notifier.borderColor,
              width: 0.5,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Client profile image
              Container(
                height: 80,
                width: 80,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: notifier.borderColor,
                  image: clientImage != null
                      ? DecorationImage(
                          image: NetworkImage(clientImage),
                          fit: BoxFit.cover,
                        )
                      : null,
                ),
                child: clientImage == null
                    ? Center(
                        child: Icon(
                          Icons.person,
                          size: 30,
                          color: notifier.descriptionText,
                        ),
                      )
                    : null,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Client name with price
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            clientName.isEmpty ? 'Unknown Customer' : clientName,
                            style: GoogleFonts.manrope(
                              color: notifier.mainTextColor,
                              fontWeight: FontWeight.w600,
                              fontSize: 15,
                            ),
                          ),
                        ),
                        Text(
                          "\$${totalPrice.toStringAsFixed(2)}",
                          style: GoogleFonts.manrope(
                            color: notifier.mainTextColor,
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                          ),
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
                          formattedDateTime,
                          style: GoogleFonts.manrope(
                            color: notifier.descriptionText,
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                    if (phone.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      // Phone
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
                              phone,
                              style: GoogleFonts.manrope(
                                color: notifier.descriptionText,
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                    const SizedBox(height: 8),
                    // Services
                    Text(
                      serviceNames.isEmpty ? 'No services' : serviceNames,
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
            ],
          ),
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return DateFormat('MMMM d, yyyy').format(date);
  }
}


