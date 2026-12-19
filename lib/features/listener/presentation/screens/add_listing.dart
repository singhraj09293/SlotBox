import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:slot_box/core/theme/app_colors.dart';
import 'package:slot_box/core/theme/app_textstyle.dart';
import 'package:slot_box/core/utilities/error_message.dart';
import 'package:slot_box/features/auth/presentation/provider/auth_provider.dart';
import 'package:slot_box/features/listener/domain/entities/container_listing.dart';
import 'package:slot_box/features/listener/domain/entities/container_types.dart';
import 'package:slot_box/features/listener/presentation/provider/listing_provider.dart';

class AddListing extends ConsumerStatefulWidget {
  const AddListing({super.key});

  @override
  ConsumerState<AddListing> createState() => _AddListingState();
}

class _AddListingState extends ConsumerState<AddListing> {
  final _formKey = GlobalKey<FormState>();
  final fromCity = TextEditingController();
  final toCity = TextEditingController();
  final price = TextEditingController();
  final avbSapce = TextEditingController();
  final departureController = TextEditingController();
  bool isLoading = false;
  DateTime? departureDate;
  ContainerSize selectedSize = ContainerSize.ft20;
  ContainerTypes selectedType = ContainerTypes.general;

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

  Future<void> addPublish() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      isLoading = true;
    });
    try {
      final uid = ref.read(authStateProvider).value;
      if (uid == null) return;
      final user = ref.read(userProvider).value;
      final space = double.parse(avbSapce.text.trim());
      if (user == null) return;
      await ref
          .read(listingRepoProvider)
          .createListing(
            ContainerListing(
              id: uid,
              providerId: user.uid,
              providerName: user.name,
              fromCity: fromCity.text.trim(),
              toPlace: departureController.text.trim(),
              departureDate: departureDate!,
              size: selectedSize,
              type: selectedType,
              totalSpace: space,
              remainingSpace: space,
              pricePerM3: double.parse(price.text.trim()),
              createdAt: DateTime.now(),
            ),
          );
      if (!mounted) return;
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
      body: isLoading
          ? Center(child: CircularProgressIndicator(color: AppColors.primary))
          : Form(
              key: _formKey,
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          vertical: 10,
                          horizontal: 13,
                        ),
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
                                  return 'Enter the starting city';
                                }
                                if (value.length < 2) {
                                  return 'Enter a valid city name';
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
                                  return 'Enter the destination';
                                }
                                if (value.length < 2) {
                                  return 'Enter a valid destination';
                                }
                                if (toCity.text.toLowerCase() ==
                                    fromCity.text.trim().toLowerCase()) {
                                  return 'Destination must be different from the starting city';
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
                            Text('Container size', style: AppText.titleMd),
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
                                        color:
                                            selectedSize == ContainerSize.ft20
                                            ? AppColors.primary
                                            : Color(0xffC3C6D1),
                                        width:
                                            selectedSize == ContainerSize.ft20
                                            ? 2
                                            : 1,
                                      ),
                                      color: selectedSize == ContainerSize.ft20
                                          ? Color(0xffF4F3F8)
                                          : Colors.white,
                                    ),
                                    child: Text(
                                      "20ft(33m³)",
                                      style: AppText.titleLg,
                                    ),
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
                                        color:
                                            selectedSize == ContainerSize.ft40
                                            ? AppColors.primary
                                            : Color(0xffC3C6D1),
                                        width:
                                            selectedSize == ContainerSize.ft40
                                            ? 2
                                            : 1,
                                      ),
                                      color: selectedSize == ContainerSize.ft40
                                          ? Color(0xffF4F3F8)
                                          : Colors.white,
                                    ),
                                    child: Text(
                                      "40ft(67m³)",
                                      style: AppText.titleLg,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 20),
                            Text('Container Type', style: AppText.titleMd),
                            SizedBox(height: 8),
                            DropdownButtonFormField<ContainerTypes>(
                              borderRadius: BorderRadius.circular(15),
                              hint: Text('Select Type'),
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                  borderSide: BorderSide(
                                    color: AppColors.outline,
                                    width: 0.5,
                                  ),
                                ),
                                hintText: 'Choose Container Type',

                                prefixIcon: Icon(Icons.inventory_2_outlined),
                              ),
                              items: ContainerTypes.values
                                  .map(
                                    (t) => DropdownMenuItem(
                                      value: t,
                                      child: Text(t.label),
                                    ),
                                  )
                                  .toList(),
                              onChanged: (value) {
                                if (value == null) return;
                                setState(() {
                                  selectedType = value;
                                });
                              },
                            ),
                            SizedBox(height: 20),
                            Row(
                              spacing: 10,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Available Space (m³)',
                                        style: AppText.titleMd,
                                      ),
                                      SizedBox(height: 5),
                                      TextFormField(
                                        controller: avbSapce,
                                        decoration: InputDecoration(
                                          errorMaxLines: 2,
                                          hintText: 'space',
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                            borderSide: BorderSide(),
                                          ),
                                          suffixText: 'm³',
                                        ),
                                        keyboardType:
                                            TextInputType.numberWithOptions(
                                              decimal: true,
                                            ),
                                        textInputAction: TextInputAction.next,
                                        validator: (value) {
                                          final space = double.tryParse(
                                            value ?? '',
                                          );
                                          if (space == null) {
                                            return 'Enter a space';
                                          }
                                          if (space <= 0) {
                                            return 'Must be more than 0';
                                          }
                                          if (selectedSize ==
                                                  ContainerSize.ft20 &&
                                              space > 33) {
                                            return 'Max 33 m³ for a 20 ft container';
                                          }
                                          if (selectedSize ==
                                                  ContainerSize.ft40 &&
                                              space > 33) {
                                            return 'Max 67 m³ for a 40 ft container';
                                          }
                                          return null;
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Price per m³ (₹)',
                                        style: AppText.titleMd,
                                      ),
                                      SizedBox(height: 5),
                                      TextFormField(
                                        controller: price,
                                        decoration: InputDecoration(
                                          hintText: 'Price',
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                            borderSide: BorderSide(),
                                          ),
                                          suffixText: '₹',
                                        ),
                                        keyboardType: TextInputType.number,
                                        textInputAction: TextInputAction.done,
                                        validator: (value) {
                                          final space = num.tryParse(
                                            value ?? '',
                                          );
                                          if (space == null) {
                                            return 'Enter a price';
                                          }
                                          if (space <= 0) {
                                            return 'Must be more than 0';
                                          }
                                          return null;
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 20),
                            ElevatedButton(
                              onPressed: () {
                                addPublish();
                              },
                              child: Text('Publish Lisitng'),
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
