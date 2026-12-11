import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:slot_box/core/theme/app_colors.dart';
import 'package:slot_box/core/theme/app_textstyle.dart';
import 'package:slot_box/features/auth/domain/entities/user_role.dart';

class SignupScreen extends ConsumerStatefulWidget {
  const SignupScreen({super.key});

  @override
  ConsumerState<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends ConsumerState<SignupScreen> {
  UserRole? selectedRole;
  final email = TextEditingController();
  final password = TextEditingController();
  final fName = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    fName.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Create Account', style: AppText.titleLg),
            Text(
              'Join CargoLink to book or offer container space',
              style: AppText.bodyMd,
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Select your role', style: AppText.titleMd),
              SizedBox(height: 10),
              GestureDetector(
                onTap: () => setState(() {
                  selectedRole = UserRole.provider;
                }),
                child: Container(
                  padding: EdgeInsetsDirectional.symmetric(
                    vertical: 20,
                    horizontal: 10,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: selectedRole == UserRole.provider
                          ? AppColors.primary
                          : AppColors.onSecondary,
                      width: selectedRole == UserRole.provider ? 1.5 : 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.storefront, color: AppColors.primary),
                      SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "I'm a Trader",
                              style: AppText.bodyMd.copyWith(
                                color: AppColors.primary,
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              'Small exporter looking to book empty space in cargo containers.',
                              overflow: TextOverflow.ellipsis,
                              maxLines: 2,
                              style: AppText.bodyMd,
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        selectedRole == UserRole.provider
                            ? Icons.radio_button_checked
                            : Icons.radio_button_unchecked,
                        size: 28,
                        color: selectedRole == UserRole.provider
                            ? AppColors.primary
                            : AppColors.outline,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),
              GestureDetector(
                onTap: () => setState(() {
                  selectedRole = UserRole.trader;
                }),
                child: Container(
                  padding: EdgeInsetsDirectional.symmetric(
                    vertical: 20,
                    horizontal: 10,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: selectedRole == UserRole.trader
                          ? AppColors.primary
                          : AppColors.onSecondary,
                      width: selectedRole == UserRole.trader ? 1.5 : 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.local_shipping_outlined,
                        color: AppColors.primary,
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "I'm a Logistics Provider",
                              style: AppText.bodyMd.copyWith(
                                color: AppColors.primary,
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              'Freight forwarder or transporter listing spare container capacity.',
                              overflow: TextOverflow.ellipsis,
                              maxLines: 2,
                              style: AppText.bodyMd,
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        selectedRole == UserRole.trader
                            ? Icons.radio_button_checked
                            : Icons.radio_button_unchecked,
                        size: 28,
                        color: selectedRole == UserRole.trader
                            ? AppColors.primary
                            : AppColors.outline,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),
              Text('Full Name', style: AppText.titleMd),
              SizedBox(height: 5),
              TextFormField( 
                controller: fName,
                decoration: InputDecoration(
                  fillColor: Colors.white,
                  filled: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(
                      color: AppColors.outline,
                      width: 1.3,
                    ),
                  ),
                  hintText: 'Full Name',
                ),
                textInputAction: TextInputAction.next,
              ),
              
            ],
          ),
        ),
      ),
    );
  }
}
