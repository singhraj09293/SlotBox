import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:slot_box/core/theme/app_colors.dart';
import 'package:slot_box/features/tader/presentation/screen/trader_home.dart';
import 'package:slot_box/features/tader/presentation/screen/trader_my_booking.dart';
import 'package:slot_box/features/tader/presentation/screen/trader_profile.dart';

class TraderShell extends StatefulWidget {
  const TraderShell({super.key});

  @override
  State<TraderShell> createState() => _TraderShellState();
}

class _TraderShellState extends State<TraderShell> {
  int currentIndex = 0;
  List<Widget> screens = [TraderHome(), TraderMyBooking(), TraderProfile()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        selectedItemColor: AppColors.secondary,
        unselectedItemColor: AppColors.outline,
        onTap: (value) {
          setState(() {
            currentIndex = value;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.inventory_2_outlined),
            label: 'My Bookings',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
    ;
  }
}
