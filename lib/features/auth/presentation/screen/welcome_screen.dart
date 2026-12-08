import 'package:flutter/material.dart';
import 'package:slot_box/core/theme/app_colors.dart';
import 'package:slot_box/core/theme/app_textstyle.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Slotbox',
              style: AppText.headlineMd.copyWith(color: AppColors.primary),
            ),
            Text(
              'Inida Export MarketPlace',
              style: AppText.bodyMd.copyWith(color: AppColors.primary),
            ),
          ],
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.white,
              ),
              child: Image.asset('assets/container.jpg'),
            ),
            SizedBox(height: 10),
            Text(
              'Ship small. Pay only \nfor the space you use.',
              style: AppText.headlineLg,
            ),
          ],
        ),
      ),
    );
  }
}
