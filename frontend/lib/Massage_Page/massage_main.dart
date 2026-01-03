import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:salontreand/Massage_Page/message_call.dart';
import 'package:salontreand/Massage_Page/message_gruap.dart';
import 'package:salontreand/Massage_Page/message_screen.dart';
import 'package:salontreand/Massage_Page/unread_message.dart';

import '../Variables/dark_light_color.dart';
import '../bottomnavigationbar.dart';

class MassageMain extends StatefulWidget {
  const MassageMain({super.key});

  @override
  State<MassageMain> createState() => _MassageMainState();
}

class _MassageMainState extends State<MassageMain>
    with SingleTickerProviderStateMixin {
  late ColorProvider notifier;
  late TabController _tabController;
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _tabController.addListener(() {
      setState(() {
        _selectedIndex = _tabController.index;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    notifier = Provider.of<ColorProvider>(context, listen: true);
    var mediaQ = MediaQuery.of(context);
    return Scaffold(
      backgroundColor: notifier.getBackgroundColor,
      appBar: AppBar(
        toolbarHeight: 65,
        automaticallyImplyLeading: false,
        elevation: 0,
        backgroundColor: notifier.getBackgroundColor,
        title: Padding(
          padding: const EdgeInsets.fromLTRB(0,0,0,5),
          child: Row(
            children: [
              GestureDetector(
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
                    border: Border.all(color: notifier.borderColor,width: 0.5),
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
              const SizedBox(width: 12),
              Text(
                "Messages",
                textAlign: TextAlign.center,
                style: GoogleFonts.manrope(
                  color: notifier.mainTextColor,
                  fontWeight: FontWeight.w700,
                  fontSize: 20,
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () {},
                child: Container(
                  width: 45,
                  height: 45,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: notifier.borderColor,width: 0.5),
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      "Assets/Svgs/Search.svg",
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
            ],
          ),
        ),
        bottom: TabBar(
          overlayColor: const WidgetStatePropertyAll(Colors.transparent),
          labelPadding: const EdgeInsets.all(2),
          controller: _tabController,
          tabAlignment: TabAlignment.fill,
          unselectedLabelColor: const Color(0xff979491),
          dividerColor: Colors.transparent,
          indicatorColor: Colors.transparent,
          labelStyle: GoogleFonts.plusJakartaSans(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: Colors.black,
          ),
          tabs: [
            Padding(
              padding: const EdgeInsets.only(left: 3),
              child: Tab(
                height: mediaQ.size.height * 0.042,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(40),
                    color: _selectedIndex == 0
                        ? notifier.isDark ?  const Color(0xfff8f8f8).withOpacity(0.10) : Colors.black
                        : Colors.transparent,
                  ),
                  child: Center(
                    child: Text(
                      "Massage",
                      style: GoogleFonts.manrope(
                        color: _selectedIndex == 0
                            ? Colors.white
                            : notifier.descriptionText,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Tab(
              height: mediaQ.size.height * 0.042,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(40),
                  color: _selectedIndex == 1
                      ? notifier.isDark ?  const Color(0xfff8f8f8).withOpacity(0.10) : Colors.black
                      : Colors.transparent,
                ),
                child: Center(
                  child: Text(
                    "Unread",
                    style: GoogleFonts.manrope(
                      color: _selectedIndex == 1
                          ? Colors.white
                          : notifier.descriptionText,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
            Tab(
              height: mediaQ.size.height * 0.042,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(40),
                  color: _selectedIndex == 2
                      ? notifier.isDark ?  const Color(0xfff8f8f8).withOpacity(0.10) : Colors.black
                      : Colors.transparent,
                ),
                child: Center(
                  child: Text(
                    "Group",
                    style: GoogleFonts.manrope(
                      color: _selectedIndex == 2
                          ? Colors.white
                          : notifier.descriptionText,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 4),
              child: Tab(
                height: mediaQ.size.height * 0.042,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(40),
                    color: _selectedIndex == 3
                        ? notifier.isDark ?  const Color(0xfff8f8f8).withOpacity(0.10) : Colors.black
                        : Colors.transparent,
                  ),
                  child: Center(
                    child: Text(
                      "Calls",
                      style: GoogleFonts.manrope(
                        color: _selectedIndex == 3
                            ? Colors.white
                            : notifier.descriptionText,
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
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          MessageScreen(),
          UnreadMessage(),
          MessageGroup(),
          MessageCall(),
        ],
      ),
    );
  }
}
