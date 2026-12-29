import 'package:flutter/material.dart';
import 'package:slot_box/core/theme/app_colors.dart';
import 'package:slot_box/features/listener/presentation/screens/my_booking.dart';
import 'package:slot_box/features/provider/presentation/screens/profile.dart';
import 'package:slot_box/features/provider/presentation/screens/provider_bookings.dart';
import 'package:slot_box/features/provider/presentation/screens/provider_home.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final screens = [ProviderHome(),ProviderBookings(),Profile()];
  int currentIndex = 0;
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
          BottomNavigationBarItem(
            icon: Icon(Icons.local_shipping),
            label: 'My Listing',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long),
            label: 'Booking',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
