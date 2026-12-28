import 'package:flutter/material.dart';
import 'package:slot_box/core/theme/app_colors.dart';
import 'package:slot_box/core/theme/app_textstyle.dart';

class MyBookingTrader extends StatefulWidget {
  const MyBookingTrader({super.key});

  @override
  State<MyBookingTrader> createState() => _MyBookingTraderState();
}

class _MyBookingTraderState extends State<MyBookingTrader> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('My Booking', style: AppText.headlineMd)),
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: AppColors.outlineVarient,
            ),
            child: Row(
              children: [
                Container(),
              ],
            ),
          )
        ],
      ),
    );
  }
}
