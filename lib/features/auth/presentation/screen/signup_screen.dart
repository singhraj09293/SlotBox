import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:slot_box/core/theme/app_colors.dart';
import 'package:slot_box/core/theme/app_textstyle.dart';
import 'package:slot_box/core/utilities/error_message.dart';
import 'package:slot_box/features/auth/domain/entities/user_role.dart';
import 'package:slot_box/features/auth/presentation/provider/auth_provider.dart';
import 'package:slot_box/features/auth/presentation/screen/login_screen.dart';

class SignupScreen extends ConsumerStatefulWidget {
  const SignupScreen({super.key});

  @override
  ConsumerState<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends ConsumerState<SignupScreen> {
  UserRole selectedRole = UserRole.trader;
  final email = TextEditingController();
  final password = TextEditingController();
  final fName = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool isHidden = true;
  bool isLoading = false;
  void _save() async {
    if (!_formKey.currentState!.validate()) return null;
    setState(() {
      isLoading = true;
    });
    try {
      await ref
          .read(authRepositoryProvider)
          .signUpWithEmail(
            email: email.text.trim(),
            password: password.text.trim(),
            role: selectedRole,
            name: fName.text.trim(),
          );
      if (!mounted) return;
      Navigator.popUntil(context, ((route) => route.isFirst));
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(
        backgroundColor: AppColors.primary,
        content: Text(firendlyError(e))));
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
    fName.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
             titleSpacing: 0,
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
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(15.0),
              child: Form(
                key: _formKey,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Select your role', style: AppText.titleMd),
                      SizedBox(height: 10),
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
                                  : AppColors.outline,
                              width: selectedRole == UserRole.trader ? 2 : 0.5,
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
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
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
                                  : AppColors.outline,
                              width: selectedRole == UserRole.provider ? 2 : 0.5,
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
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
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
                      Text('Full Name', style: AppText.titleMd),
                      SizedBox(height: 5),
                      TextFormField(
                        controller: fName,
                        decoration: InputDecoration(
                          suffixIcon: Icon(
                            Icons.person,
                            color: AppColors.primary,
                          ),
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
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Enter the Name';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 10),
                      Text('Business Email', style: AppText.titleMd),
                      SizedBox(height: 5),
                      TextFormField(
                        controller: email,
                        decoration: InputDecoration(
                          fillColor: Colors.white,
                          filled: true,
                          hintText: 'company@gmail.com',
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
                      Text('Password', style: AppText.titleMd),
                      SizedBox(height: 5),
                      TextFormField(
                        obscureText: isHidden,
                        controller: password,
                        decoration: InputDecoration(
                          fillColor: Colors.white,
                          filled: true,
                          hintText: 'Enter password',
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
                      SizedBox(height: 60),
                      ElevatedButton(
                        onPressed: () {
                          _save();
                        },
                        child: Text('Create Account'),
                      ),
                      SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Already have an account?',
                            style: AppText.bodyMd.copyWith(
                              color: AppColors.primary,
                              fontSize: 15,
                            ),
                          ),
                          SizedBox(width: 5),
                          GestureDetector(
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => LoginScreen()),
                            ),
                            child: Text(
                              'Login',
                              style: AppText.labelLg.copyWith(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                                decoration: TextDecoration.underline,
                                color: AppColors.primary,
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
