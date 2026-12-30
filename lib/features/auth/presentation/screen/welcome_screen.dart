import 'package:flutter/material.dart';
import 'package:slot_box/core/theme/app_colors.dart';
import 'package:slot_box/core/theme/app_textstyle.dart';
import 'package:slot_box/features/auth/presentation/screen/login_screen.dart';
import 'package:slot_box/features/auth/presentation/screen/signup_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
             titleSpacing: 0,
        title: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: AppColors.primary,
                ),
                child: Icon(Icons.directions_boat, color: AppColors.onPrimary),
              ),
              SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Slotbox',
                    style: AppText.headlineMd.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                  Text(
                    'Inida Export MarketPlace',
                    style: AppText.bodyMd.copyWith(color: AppColors.primary),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 15.0,horizontal: 10),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.white,
                  ),
                  child: Image.asset('assets/images/container.jpg'),
                ),
                SizedBox(height: 10),
                Text(
                  'Ship small. Pay only \nfor the space you use.',
                  style: AppText.headlineLg,
                ),
                SizedBox(height: 10),
                Text(
                  'Find empty space in containers heading your way.\n Book a slot, pay online, and \nchat with the provider.',
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Color(0xffEEEDF3),
                        ),
                        child: Row(
                          mainAxisAlignment:MainAxisAlignment.spaceEvenly ,
                          children: [
                            Icon(
                              Icons.verified_user_outlined,
                              color: AppColors.success,
                              size: 20,
                            ),
                            SizedBox(height: 5),
                            Text('Verified Provider',style: AppText.bodyMd.copyWith(fontSize: 13,)),
                          ],
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Color(0xffEEEDF3),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.currency_rupee,
                              color: AppColors.success,
                              size: 20,
                            ),
                            SizedBox(height: 5),
                            Text('Transparent ₹/m³ Rates',style: AppText.bodyMd.copyWith(fontSize: 13),),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 40),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => SignupScreen()),
                    );
                  },
                  child: Text('Sign Up', style: AppText.titleMd),
                ),
                SizedBox(height: 10),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    side: BorderSide(color: AppColors.primary, width: 1),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => LoginScreen()),
                    );
                  },
                  child: Text(
                    'Login',
                    style: AppText.titleMd.copyWith(color: AppColors.primary),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
