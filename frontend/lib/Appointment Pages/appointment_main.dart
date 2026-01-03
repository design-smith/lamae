import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:salontreand/Appointment%20Pages/past_page.dart';
import 'package:salontreand/Appointment%20Pages/upcoming_page.dart';
import 'package:salontreand/Variables/dark_light_color.dart';

import '../bottomnavigationbar.dart';

class AppointmentMain extends StatefulWidget {
  const AppointmentMain({super.key});

  @override
  State<AppointmentMain> createState() => _AppointmentMainState();
}

class _AppointmentMainState extends State<AppointmentMain>
    with SingleTickerProviderStateMixin {
  late ColorProvider notifier;
  int _selectedIndex = 0;
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      setState(() {
        _selectedIndex = _tabController.index;
      });
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    notifier = Provider.of<ColorProvider>(context, listen: true);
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
                            return const BottomBar();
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
                Text(
                  "Your appointment",
                  style: GoogleFonts.manrope(
                    color: notifier.mainTextColor,
                    fontWeight: FontWeight.w700,
                    fontSize: 18,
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
                      // physics: BouncingScrollPhysics(),
                      dragStartBehavior: DragStartBehavior.start,
                      controller: _tabController,
                      // tabAlignment: TabAlignment.fill,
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
                                    .transparent, // Change color when selected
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
                                    .transparent, // Change color when selected
                              ),
                              child: Center(
                                child: Text(
                                  "Past",
                                  style: GoogleFonts.manrope(
                                    //  color: notifier.isDark ?
                                    // notifier.mainTextColor : notifier.descriptionTextColor,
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
      body: TabBarView(
        controller: _tabController,
        children: [
          const UpcomingPage(sIndex: 0),
          const PastPage(),
        ],
      ),
    );
  }
}
