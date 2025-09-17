import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:smart_ahwa_manager_app/cubits/bottom_nav_bar/bottom_nav_bar_cubit.dart';

class CustomNavBar extends StatelessWidget {
  const CustomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return GNav(
      backgroundColor: Colors.white,
      tabMargin: const EdgeInsets.symmetric(horizontal: 15, vertical: 25),
      haptic: true, // haptic feedback
      tabBorderRadius: 30,
      curve: Curves.easeIn, // tab animation curves
      duration: const Duration(milliseconds: 200), // tab animation duration
      gap: 8, // the tab button gap between icon and text
      color: Colors.grey[800], // unselected icon color
      activeColor: const Color.fromARGB(
        255,
        122,
        19,
        206,
      ), // selected icon and text color
      iconSize: 20, // tab button icon size
      tabBackgroundColor: const Color.fromARGB(255, 241, 241, 240),
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 15),
      onTabChange: (value) {
        context.read<BottomNavBarCubit>().changeIndex(value);
      }, // navigation bar padding
      tabs: const [
        GButton(
          icon: Icons.home,
          iconColor: Colors.blueGrey,
          textColor: Colors.black,
          text: 'Home',
        ),
        GButton(
          icon: Icons.add,
          text: 'Add Order',
          iconColor: Colors.blueGrey,
          textColor: Colors.black,
        ),
        GButton(
          icon: Icons.bar_chart,
          text: 'Reports',
          iconColor: Colors.blueGrey,
          textColor: Colors.black,
        ),
      ],
    );
  }
}
