import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:slot_box/core/theme/app_colors.dart';
import 'package:slot_box/core/theme/app_textstyle.dart';
import 'package:slot_box/core/utilities/error_message.dart';
import 'package:slot_box/features/auth/presentation/provider/auth_provider.dart';
import 'package:slot_box/features/auth/presentation/screen/forget_password.dart';
import 'package:slot_box/features/auth/presentation/screen/signup_screen.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final email = TextEditingController();
  final password = TextEditingController();
  bool isHidden = true;
  bool isLoading = false;

  void _login() async {
    if (!_formKey.currentState!.validate()) return null;
    setState(() {
      isLoading = true;
    });
    try {
      await ref
          .read(authRepositoryProvider)
          .login(email: email.text.trim(), password: password.text.trim());
      if (!mounted) return;
      Navigator.popUntil(context, ((route) => route.isFirst));
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(firendlyError(e))));
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }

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
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 20.0,
                  horizontal: 15,
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Welcome back', style: AppText.headlineLg),
                      Text(
                        'Sign in to manage your container bookings or listings.',
                      ),
                      SizedBox(height: 20),
                      Container(
                        padding: EdgeInsets.symmetric(
                          vertical: 20,
                          horizontal: 15,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(
                            color: AppColors.outline.withValues(alpha: 0.5),
                            width: 1.3,
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Email', style: AppText.titleMd),
                            SizedBox(height: 5),
                            TextFormField(
                              controller: email,
                              decoration: InputDecoration(
                                fillColor: Colors.white,
                                filled: true,
                                hintText: 'Ex-company@gmail.com',
                                suffixIcon: Icon(
                                  Icons.email,
                                  color: AppColors.primary,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: const BorderSide(
                                    color: AppColors.outline,
                                    width: 1.3,
                                  ),
                                ),
                              ),
                              keyboardType: TextInputType.emailAddress,
                              textInputAction: TextInputAction.next,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Enter the email ID';
                                }
                                return null;
                              },
                            ),
                            SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Password', style: AppText.titleMd),
                                GestureDetector(
                                  onTap: () => Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => ForgetPassword(
                                        email: email.text.trim(),
                                      ),
                                    ),
                                  ),
                                  child: Text(
                                    'Forget password?',
                                    style: AppText.bodyMd.copyWith(
                                      color: AppColors.secondary,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 5),
                            TextFormField(
                              obscureText: isHidden,
                              controller: password,
                              decoration: InputDecoration(
                                fillColor: Colors.white,
                                filled: true,
                                hintText: 'Enter the password',
                                suffixIcon: GestureDetector(
                                  onTap: () => setState(() {
                                    isHidden = !isHidden;
                                  }),
                                  child: Icon(
                                    isHidden
                                        ? Icons.visibility_off_outlined
                                        : Icons.remove_red_eye_outlined,
                                    color: AppColors.primary,
                                  ),
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: const BorderSide(
                                    color: AppColors.outline,
                                    width: 1.3,
                                  ),
                                ),
                              ),
                              keyboardType: TextInputType.emailAddress,
                              textInputAction: TextInputAction.next,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter the password!';
                                } else if (value.length < 8) {
                                  return 'Password must be of 8 characters';
                                }
                                return null;
                              },
                            ),
                            SizedBox(height: 20),
                            ElevatedButton(
                              onPressed: () {
                                _login();
                              },
                              child: Text('LogIn'),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 300),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'New to SlotBox?',
                            style: AppText.bodyMd.copyWith(fontSize: 15),
                          ),
                          SizedBox(width: 7),
                          GestureDetector(
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => SignupScreen()),
                            ),
                            child: Text(
                              'SignUp',
                              style: AppText.labelLg.copyWith(
                                color: AppColors.primary,
                                decoration: TextDecoration.underline,
                                fontSize: 15,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
    );
  }
}
