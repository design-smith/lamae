import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:salontreand/Home%20Screen/Salon%20Detail%20Pages/Book%20Appointment/book_appoint_payment.dart';
import 'package:salontreand/Variables/dark_light_color.dart';
import 'package:weekly_date_picker/weekly_date_picker.dart';

import '../../search_page.dart';

class BookAppointment extends StatefulWidget {
  const BookAppointment({super.key});

  @override
  State<BookAppointment> createState() => _BookAppointmentState();
}

class _BookAppointmentState extends State<BookAppointment> {
  late ColorProvider notifier;
  DateTime _selectedDay = DateTime.now();
  bool isAMSelected = false; // Track the "AM" checkbox state
  int selectedIndex = -1;

  bool isPMSelected =
      true; // Whether PM is selected, change to true/false for AM/PM

  // Function to handle selection of a time container
  void _onTimeSelected(int index) {
    setState(() {
      selectedIndex = index; // Set the selected container index
    });
  }

//--------------------------- Increment and Decrement --------------------------

  int _currentMonthIndex = 5;

  void _decrementMonth() {
    setState(() {
      _currentMonthIndex =
          (_currentMonthIndex - 1 + _monthList.length) % _monthList.length;
    });
  }

  // Function to handle the right arrow tap (increment month)
  void _incrementMonth() {
    setState(() {
      _currentMonthIndex = (_currentMonthIndex + 1) % _monthList.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    notifier = Provider.of<ColorProvider>(context, listen: true);
    return Scaffold(
      backgroundColor: notifier.getBackgroundColor,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(160),
        child: Padding(
          padding: const EdgeInsets.only(top: 40),
          child: Column(
            children: [
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          Navigator.pop(context);
                        });
                      },
                      child: Container(
                        width: 45,
                        height: 45,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: notifier.borderColor),
                        ),
                        child: Center(
                          child: SvgPicture.asset(
                            "Assets/Svgs/arrow_left.svg",
                            height: 25,
                            width: 25,
                            colorFilter: ColorFilter.mode(
                              notifier.mainTextColor,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 3),
                  Text(
                    "Book Appointment",
                    style: GoogleFonts.manrope(
                      color: notifier.mainTextColor,
                      fontWeight: FontWeight.w700,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              _timeProcessContainer(context),
            ],
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //----------------------- Select Date ------------------------------
              Text(
                "Select date",
                style: GoogleFonts.manrope(
                  fontWeight: FontWeight.w700,
                  fontSize: 18,
                  color: notifier.mainTextColor,
                ),
              ),
              const SizedBox(height: 15),
              //--------------------- Date and Month ----------------------------
              Padding(
                padding: const EdgeInsets.all(4.0),
                child: StatefulBuilder(
                  builder: (context, setState) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: _decrementMonth,
                          // Decrease month on left arrow tap
                          child: SvgPicture.asset(
                            "Assets/Svgs/arrow_left.svg",
                            height: 25,
                            width: 25,
                            colorFilter: ColorFilter.mode(
                                notifier.mainTextColor, BlendMode.srcIn),
                          ),
                        ),
                        Text(
                          "${_monthList[_currentMonthIndex]}, 2024",
                          // Display the current month and year
                          style: GoogleFonts.manrope(
                            fontWeight: FontWeight.w700,
                            fontSize: 18,
                            color: notifier
                                .mainTextColor, // Adjust the text color based on your theme
                          ),
                        ),
                        GestureDetector(
                          onTap: _incrementMonth,
                          // Increase month on right arrow tap
                          child: SvgPicture.asset(
                            "Assets/Svgs/arrow-right.svg",
                            height: 23,
                            width: 23,
                            colorFilter: ColorFilter.mode(
                                notifier.mainTextColor, BlendMode.srcIn,),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
              SizedBox(
                width: double.maxFinite,
                height: 100,
                child: WeeklyDatePicker(
                  backgroundColor: notifier.getBackgroundColor,
                  selectedDay: _selectedDay,
                  changeDay: (value) => setState(
                    () {
                      _selectedDay = value;
                    },
                  ),
                  enableWeeknumberText: false,
                  weeknumberTextColor: notifier.mainTextColor,
                  weekdayTextColor: const Color(0xFF8A8A8A),
                  selectedDigitColor: notifier.isDark ? Colors.black : Colors.white,
                  digitsColor: notifier.mainTextColor,
                  selectedDigitBackgroundColor: notifier.primaryColor,
                  weekdays: const [
                    "Mon",
                    "Tue",
                    "Wed",
                    "Thu",
                    "Fri",
                    "Sat",
                    "Sun"
                  ],
                  daysInWeek: 7,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Container(
                  height: 0.5,
                  width: double.maxFinite,
                  color: notifier.borderColor,
                ),
              ),
              const SizedBox(height: 15),
              Row(
                children: [
                  Text(
                    "Select time",
                    style: GoogleFonts.manrope(
                      color: notifier.mainTextColor,
                      // Use notifier.mainTextColor here
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  Checkbox(
                    side: BorderSide(width: 0.5, color: notifier.borderColor),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4)),
                    activeColor: notifier.primaryColor,
                    // Use notifier.primaryColor here
                    value: isAMSelected,
                    onChanged: (value) {
                      setState(
                        () {
                          // When "AM" is selected, set "PM" to false
                          isAMSelected = true;
                          isPMSelected = false;
                        },
                      );
                    },
                  ),
                  Text(
                    "Am",
                    style: GoogleFonts.manrope(
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                      color: isAMSelected == true
                          ? notifier.mainTextColor
                          : notifier
                              .descriptionText, // Use notifier.mainTextColor here
                    ),
                  ),
                  Checkbox(
                    side: BorderSide(width: 0.5, color: notifier.borderColor),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                    activeColor: notifier.primaryColor,
                    // Use notifier.primaryColor here
                    value: isPMSelected,
                    onChanged: (value) {
                      setState(
                        () {
                          // When "PM" is selected, set "AM" to false
                          isPMSelected = true;
                          isAMSelected = false;
                        },
                      );
                    },
                  ),
                  Text(
                    "Pm",
                    style: GoogleFonts.manrope(
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                      color: isPMSelected == true
                          ? notifier.mainTextColor
                          : notifier
                              .descriptionText, // Use notifier.mainTextColor here
                    ),
                  ),
                  const SizedBox(width: 10),
                ],
              ),
              //------------------------------------------------------------------
              const SizedBox(height: 20),
              // Row 1 - Time slots (01:00 - 03:00)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(
                  3,
                  (index) {
                    int timeIndex =
                        index; // Time index for first row (01:00, 02:00, 03:00)
                    return _buildTimeSlot(timeIndex);
                  },
                ),
              ),
              const SizedBox(height: 10),
              // Row 2 - Time slots (04:00 - 06:00)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(
                  3,
                  (index) {
                    int timeIndex = index +
                        3; // Time index for second row (04:00, 05:00, 06:00)
                    return _buildTimeSlot(timeIndex);
                  },
                ),
              ),
              const SizedBox(height: 10),
              // Row 3 - Time slots (07:00 - 09:00)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(
                  3,
                  (index) {
                    int timeIndex = index +
                        6; // Time index for third row (07:00, 08:00, 09:00)
                    return _buildTimeSlot(timeIndex);
                  },
                ),
              ),
              const SizedBox(height: 30),
              //------------------------------------------------------------------
              Text(
                "Top Specialist",
                style: GoogleFonts.manrope(
                  color: notifier.mainTextColor,
                  // Use notifier.mainTextColor here
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.maxFinite,
                child: GridView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: 3,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                  ),
                  itemBuilder: (context, index) {
                    return showContainerTopSpecialist(index);
                  },
                ),
              ),
              const SizedBox(height: 60),
            ],
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Padding(
        padding: const EdgeInsets.all(10.0),
        child: GestureDetector(
          onTap: () {
            setState(
              () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return const BookAppointPayment();
                    },
                  ),
                );
              },
            );
          },
          child: Container(
            width: double.maxFinite,
            height: 60,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(50),
              color: notifier.primaryColor,
            ),
            child: Center(
              child: Text(
                "Continue",
                style: GoogleFonts.manrope(
                  color: Colors.black,
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _timeProcessContainer(context) {
    return Container(
      width: double.maxFinite,
      height: 75,
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [
          Colors.grey.withOpacity(0.10),
          Colors.grey.withOpacity(0.10),
          Colors.grey.withOpacity(0.10),
        ]),
      ),
      child: Padding(
        padding: const EdgeInsets.all(5.0),
        child: Center(
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    height: 4,
                    width: MediaQuery.of(context).size.width * 0.12,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          const Color(0xfff8f8f8),
                          notifier.primaryColor,
                        ],
                      ),
                    ),
                  ),
                  Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: notifier.primaryColor,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white,
                        width: 2,
                      ),
                    ),
                    child: Center(
                      child: SvgPicture.asset(
                        "Assets/Svgs/True_Icon.svg",
                        colorFilter: const ColorFilter.mode(
                          Colors.white,
                          BlendMode
                              .srcIn, // Use srcIn to apply the color effectively
                        ),
                        height: 10,
                        width: 10,
                      ),
                    ),
                  ),
                  Container(
                    height: 4,
                    width: MediaQuery.of(context).size.width * 0.22,
                    color: notifier.primaryColor,
                  ),
                  Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      // color: notifier.borderColor.withOpacity(0.30),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: notifier.borderColor.withOpacity(0.30),
                        width: 3,
                      ),
                    ),
                  ),
                  Container(
                    height: 4,
                    width: MediaQuery.of(context).size.width * 0.22,
                    color: notifier.borderColor.withOpacity(0.30),
                  ),
                  Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      // color: notifier.primaryColor,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: notifier.borderColor.withOpacity(0.30),
                        width: 3,
                      ),
                    ),
                  ),
                  Container(
                    height: 4,
                    width: MediaQuery.of(context).size.width * 0.15,
                    color: notifier.borderColor.withOpacity(0.30),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(
                      "Book Appointment",
                      style: GoogleFonts.manrope(
                        color: notifier.mainTextColor,
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Text(
                      "Payment",
                      style: GoogleFonts.manrope(
                        color: notifier.descriptionText,
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Text(
                      "Booking Successfully",
                      style: GoogleFonts.manrope(
                        color: notifier.descriptionText,
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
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

  //----------------------------------------------------------------------------

  Widget _buildTimeSlot(int index) {
    int hour = index + 1;
    String period = isPMSelected ? "pm" : "am";
    String timeText = "$hour:00 $period";
    return GestureDetector(
      onTap: () => _onTimeSelected(index),
      // Handle tap to select this container
      child: Container(
        height: 45,
        width: MediaQuery.of(context).size.width * 0.30,
        decoration: BoxDecoration(
          color: selectedIndex == index
              ? notifier.isDark
                  ? const Color(0xfff8f8f8).withOpacity(0.10)
                  : Colors.black
              : Colors.transparent,
          // Selected container color
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: notifier.borderColor, // Border color for all containers
            width: 0.5,
          ),
        ),
        child: Center(
          child: Text(
            timeText,
            style: GoogleFonts.manrope(
              color: selectedIndex == index
                  ? notifier.isDark
                      ? Colors.white
                      : Colors.white
                  : notifier.descriptionText,
              // Text color for selected container
              fontSize: 16,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }

  Widget showContainerTopSpecialist(int index) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: GestureDetector(
        onTap: () {},
        child: Container(
          width: 300,
          height: MediaQuery.of(context).size.height * 0.35,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25),
            border: Border.all(
              color: notifier.borderColor,
              width: 0.5,
            ),
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(4.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.asset(
                    specialistImage[index],
                    alignment: FractionalOffset.center,
                    width: double.maxFinite,
                    height: MediaQuery.of(context).size.height * 0.14,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              // SizedBox(height: 5),
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 5, 10, 0),
                child: Row(
                  children: [
                    SizedBox(
                      width: MediaQuery.of(context).size.width * 0.25,
                      child: Text(
                        specialistName[index],
                        style: GoogleFonts.manrope(
                          color: notifier.mainTextColor,
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const Spacer(),
                    SvgPicture.asset(
                      "Assets/Svgs/star for ratting.svg",
                      width: 15,
                      height: 15,
                    ),
                    Text(
                      " 4.0",
                      style: GoogleFonts.manrope(
                        color: notifier.descriptionText,
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              // SizedBox(height: 0),
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 0, 6, 1),
                child: Row(
                  children: [
                    SizedBox(
                      width: 90,
                      child: Text(
                        specialistJob[index],
                        style: GoogleFonts.manrope(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: notifier.descriptionText,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                    const Spacer(),
                    Padding(
                      padding: const EdgeInsets.only(top: 3.0),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: notifier.isDark
                              ? const Color(0xfff8f8f8).withOpacity(0.20)
                              : Colors.black,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(8, 2, 8, 3),
                          child: Center(
                            child: Text(
                              "Book",
                              style: GoogleFonts.manrope(
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                                fontSize: 13,
                              ),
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

List<String> _monthList = [
  "January",
  "February",
  "March",
  "April",
  "May",
  "June",
  "July",
  "August",
  "September",
  "October",
  "November",
  "December",
];

// UI Constants for specialists
const List<String> specialistImage = [
  "Assets/Image/saloner-1.jpg",
  "Assets/Image/saloner-2.jpeg",
  "Assets/Image/saloner-3.jpg",
  "Assets/Image/saloner-4.jpg",
  "Assets/Image/saloner-5.jpg",
];

const List<String> specialistName = [
  "Mason William",
  "Liam James",
  "Grace Johnson",
  "Noah Alexander",
  "Olivia Marie",
];

const List<String> specialistJob = [
  "Hair Stylist",
  "Makeup Artist",
  "Nail Technician",
  "Spa Therapist",
  "Color Specialist",
];
