import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:slot_box/core/theme/app_colors.dart';
import 'package:slot_box/core/theme/app_textstyle.dart';
import 'package:slot_box/core/utilities/error_message.dart';
import 'package:slot_box/features/auth/presentation/provider/auth_provider.dart';

class ForgetPassword extends ConsumerStatefulWidget {
  final String? email;
  const ForgetPassword({super.key, this.email});

  @override
  ConsumerState<ForgetPassword> createState() => _ForgetPasswordState();
}

class _ForgetPasswordState extends ConsumerState<ForgetPassword> {
  late TextEditingController emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool isLoading = false;
  bool isSubmit = false;
  void sendMail() async {
    
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      isLoading = true;
    });
    setState(() {
      isSubmit = true;
    });
    try {
      await ref
          .read(authRepositoryProvider)
          .forgetpass(emailController.text.trim());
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
  void initState() {
    super.initState();
    emailController = TextEditingController(text: widget.email);
  }

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
             titleSpacing: 0,
        title: Text('Forget Password', style: AppText.headlineMd)),
      body: isLoading
          ? Center(child: CircularProgressIndicator(color: AppColors.primary))
          : Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 20.0,
                horizontal: 15,
              ),
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        backgroundColor: AppColors.secondaryContainer,
                        radius: 40,
                        child: Icon(
                          Icons.lock_reset,
                          size: 40,
                          color: AppColors.primary,
                        ),
                      ),
                      SizedBox(height: 20),
                      Text(
                        'Reset your password',
                        style: AppText.headlineMd.copyWith(fontSize: 23),
                      ),
                      SizedBox(height: 20),
                      Text(
                        "Enter the email linked to your account and we'll send you a link to reset your password.",
                        overflow: TextOverflow.ellipsis,
                        maxLines: 2,
                        style: AppText.bodyMd.copyWith(fontSize: 15),
                      ),
                      SizedBox(height: 20),
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(
                          vertical: 20,
                          horizontal: 15,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.outline,
                              blurRadius: 10,
                              offset: Offset(0, 4),
                            ),
                          ],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: isSubmit
                            ? Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  CircleAvatar(
                                    radius: 30,
                                    backgroundColor: AppColors
                                        .secondaryContainer
                                        .withValues(alpha: 0.5),
                                    child: CircleAvatar(
                                      radius: 15,
                                      backgroundColor: AppColors.success,
                                      child: Icon(
                                        Icons.check,
                                        size: 20,
                                        color: AppColors.onError,
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 10),
                                  Text(
                                    'Check your inbox',
                                    style: AppText.titleLg,
                                  ),
                                  SizedBox(height: 5),
                                  Text(
                                    "We've sent a reset link to ${emailController.text.trim()}. If you don't see it, check your spam folder.",
                                    overflow: TextOverflow.ellipsis,
                                    textAlign: TextAlign.center,
                                    maxLines: 3,
                                  ),
                                ],
                              )
                            : Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Email', style: AppText.titleMd),
                                  SizedBox(height: 5),
                                  TextFormField(
                                    controller: emailController,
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
                                    textInputAction: TextInputAction.done,
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return 'Enter the email ID';
                                      }
                                      return null;
                                    },
                                  ),

                                  SizedBox(height: 20),
                                  ElevatedButton(
                                    onPressed: () {
                                      sendMail();
                                    },
                                    child: Text('Send Reset Link'),
                                  ),
                                ],
                              ),
                      ),
                      SizedBox(height: 60),
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Back to Login',
                              style: AppText.labelLg.copyWith(
                                color: AppColors.primary,
                                fontSize: 18,
                              ),
                            ),
                          ],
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
