import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:taski_app/constants/app_colors.dart';
import 'package:taski_app/screens/create_screen.dart';
import 'package:taski_app/screens/done_screen.dart';
import 'package:taski_app/screens/home_screen.dart';
import 'package:taski_app/screens/search_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int currentIndex = 0;
  List screens = [HomeScreen(), CreateScreen(), SearchScreen(), DoneScreen()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.only(left: 26),
          child: Icon(Icons.check_box, color: AppColors.themeColor, size: 40),
        ),
        title: Text(
          'Taski',
          style: GoogleFonts.urbanist(
            fontSize: 20,
            color: Color(0xfff3F3D56),
            fontWeight: FontWeight.w800,
          ),
        ),
        actions: [
          Text(
            'John',
            style: GoogleFonts.urbanist(
              color: Color(0xfff3F3D56),
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),
          SizedBox(width: 20),
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: CircleAvatar(
              backgroundImage: AssetImage('assets/images/profile_image.png'),
            ),
          ),
        ],
      ),
      body: SafeArea(child: Center(child: screens[currentIndex])),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.shifting,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        currentIndex: currentIndex,

        onTap: (value) {
          setState(() => currentIndex = value);
        },

        items: [
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/icons/todo_list.png',
              scale: 2,
              color: currentIndex == 0 ? AppColors.themeColor : Colors.grey,
            ),
            label: 'todo',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/icons/plus_outlined.png',
              scale: 2,
              color: currentIndex == 1 ? AppColors.themeColor : Colors.grey,
            ),
            label: 'create',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'search'),
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/icons/checked_outlined.png',
              color: currentIndex == 3 ? AppColors.themeColor : Colors.grey,
            ),
            label: 'Done',
          ),
        ],
      ),
    );
  }
}
