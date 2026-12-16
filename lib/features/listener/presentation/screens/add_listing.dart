import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:slot_box/core/theme/app_colors.dart';
import 'package:slot_box/core/theme/app_textstyle.dart';
import 'package:slot_box/features/listener/domain/entities/container_types.dart';

class AddListing extends StatefulWidget {
  const AddListing({super.key});

  @override
  State<AddListing> createState() => _AddListingState();
}

class _AddListingState extends State<AddListing> {
  final _formKey = GlobalKey<FormState>();
  final fromCity = TextEditingController();
  final toCity = TextEditingController();
  final price = TextEditingController();
  final avbSapce = TextEditingController();
  final departureController = TextEditingController();
  DateTime? departureDate;
  ContainerSize selectedSize = ContainerSize.ft20;

  Future<DateTime?> pickDateTime(BuildContext context) async {
    final DateTime? date = await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime(2029),
      initialDate: DateTime.now(),
    );
    if (date == null) return null;
    if (!context.mounted) return date;
    return date;
  }

  @override
  void dispose() {
    fromCity.dispose();
    toCity.dispose();
    price.dispose();
    avbSapce.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Add Conainer Listing', style: AppText.headlineMd),
            Text('Offer spare space to small exporters', style: AppText.bodyMd),
          ],
        ),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(vertical: 10, horizontal: 13),
                  decoration: BoxDecoration(
                    color: AppColors.onPrimary,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(
                      color: AppColors.outline.withValues(alpha: 0.3),
                      width: 1.3,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('From City', style: AppText.titleMd),
                      SizedBox(height: 7),
                      TextFormField(
                        controller: fromCity,
                        decoration: InputDecoration(
                          hintText: 'Nagpur',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(),
                          ),
                          prefixIcon: Icon(Icons.my_location_outlined),
                        ),
                        keyboardType: TextInputType.text,
                        textInputAction: TextInputAction.next,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Enter Current city';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 20),
                      Text('To Port/city', style: AppText.titleMd),
                      SizedBox(height: 7),
                      TextFormField(
                        controller: fromCity,
                        decoration: InputDecoration(
                          hintText: 'Mumbai',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(),
                          ),
                          prefixIcon: Icon(Icons.anchor),
                        ),
                        keyboardType: TextInputType.text,
                        textInputAction: TextInputAction.next,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Enter the departure destination';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 20),
                      Text('Departure Date', style: AppText.titleMd),
                      SizedBox(height: 7),
                      TextFormField(
                        controller: departureController,
                        readOnly: true,
                        onTap: () async {
                          final picked = await pickDateTime(context);
                          if (picked == null) return;
                          setState(() {
                            departureDate = picked;
                            departureController.text = DateFormat(
                              'dd MMM yyyy',
                            ).format(picked);
                          });
                        },
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color: AppColors.outline,
                              width: 0.5,
                            ),
                          ),
                          hintText: 'Choose departure Date',
                          suffixIcon: Icon(Icons.calendar_month),
                          prefixIcon: Icon(Icons.calendar_today_outlined),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Select the departure Date';
                          }
                          return null;
                        },
                        textInputAction: TextInputAction.next,
                      ),
                      SizedBox(height: 20),
                      Text('Container type', style: AppText.titleMd),
                      SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          GestureDetector(
                            onTap: () => setState(() {
                              selectedSize = ContainerSize.ft20;
                            }),
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                vertical: 17,
                                horizontal: 30,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                border: Border.all(
                                  color: selectedSize == ContainerSize.ft20
                                      ? AppColors.primary
                                      : Color(0xffC3C6D1),
                                  width: selectedSize == ContainerSize.ft20
                                      ? 2
                                      : 1,
                                ),
                                color: selectedSize == ContainerSize.ft20
                                    ? Color(0xffF4F3F8)
                                    : Colors.white,
                              ),
                              child: Text("20ft(33m³)", style: AppText.titleLg),
                            ),
                          ),
                          GestureDetector(
                            onTap: () => setState(() {
                              selectedSize = ContainerSize.ft40;
                            }),
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                vertical: 17,
                                horizontal: 30,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: selectedSize == ContainerSize.ft40
                                      ? AppColors.primary
                                      : Color(0xffC3C6D1),
                                  width: selectedSize == ContainerSize.ft40
                                      ? 2
                                      : 1,
                                ),
                                color: selectedSize == ContainerSize.ft40
                                    ? Color(0xffF4F3F8)
                                    : Colors.white,
                              ),
                              child: Text("40ft(67m³)", style: AppText.titleLg),
                            ),
                          ),
                        ],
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
