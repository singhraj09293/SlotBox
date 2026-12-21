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
  final selctedEstTime = TextEditingController();
  bool isLoading = false;
  DateTime? departureDate;
  ContainerSize selectedSize = ContainerSize.ft20;
  ContainerTypes selectedType = ContainerTypes.general;

  bool isDay = true;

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
              toPlace: toCity.text.trim(),
              departureDate: departureDate!,
              size: selectedSize,
              type: selectedType,
              totalSpace: space,
              remainingSpace: space,
              pricePerM3: double.parse(price.text.trim()),
              createdAt: DateTime.now(),
              transitDays: 2,
            ),
          );
      if (!mounted) return;
      Navigator.pop(context);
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
                      _containerWork(
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Route',
                              style: AppText.titleLg.copyWith(
                                color: AppColors.primary,
                              ),
                            ),
                            SizedBox(height: 7),
                            Text(
                              'From (starting city)',
                              style: AppText.titleMd,
                            ),
                            SizedBox(height: 7),
                            TextFormField(
                              controller: fromCity,
                              decoration: InputDecoration(
                                hintText: 'Nagpur',
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(color: AppColors.grey),
                                ),
                                prefixIcon: Icon(Icons.fmd_good_outlined),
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
                            SizedBox(height: 10),
                            Text(
                              'To (destination port or city)',
                              style: AppText.titleMd,
                            ),
                            SizedBox(height: 7),
                            TextFormField(
                              controller: toCity,
                              decoration: InputDecoration(
                                hintText: 'Mumbai(JNTP)',
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(color: AppColors.grey),
                                ),
                                prefixIcon: Icon(
                                  Icons.anchor,
                                  color: AppColors.secondary,
                                ),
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
                          ],
                        ),
                      ),

                      SizedBox(height: 20),
                      _containerWork(
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'shedule',
                              style: AppText.titleLg.copyWith(
                                color: AppColors.primary,
                                fontSize: 18,
                              ),
                            ),
                            SizedBox(height: 7),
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
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Select the departure Date';
                                }
                                return null;
                              },
                              textInputAction: TextInputAction.next,
                            ),
                            SizedBox(height: 10),
                            Text(
                              'Estimated transit time',
                              style: AppText.titleMd,
                            ),
                            SizedBox(height: 10),
                            Row(
                              spacing: 10,
                              children: [
                                Expanded(
                                  child: TextFormField(
                                    controller: selctedEstTime,
                                    decoration: InputDecoration(
                                      errorMaxLines: 2,
                                      hintText: 'time',
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: BorderSide(),
                                      ),
                                    ),
                                    keyboardType: TextInputType.number,
                                    textInputAction: TextInputAction.next,
                                    validator: (value) {
                                      final space = double.tryParse(
                                        value ?? '',
                                      );
                                      if (space == null) {
                                        return 'Enter a Estimated time';
                                      }
                                      if (space <= 0) {
                                        return 'Must be more than 0';
                                      }

                                      return null;
                                    },
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () => setState(() {
                                    isDay = true;
                                  }),
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                      vertical: 15,
                                      horizontal: 30,
                                    ),
                                    decoration: BoxDecoration(
                                      color: isDay
                                          ? AppColors.primary
                                          : Colors.white,
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: AppColors.outline,
                                      ),
                                    ),
                                    child: Text(
                                      'Day',
                                      style: AppText.titleMd.copyWith(
                                        color: isDay
                                            ? Colors.white
                                            : Colors.black,
                                      ),
                                    ),
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () => setState(() {
                                    isDay = false;
                                  }),
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                      vertical: 15,
                                      horizontal: 25,
                                    ),
                                    decoration: BoxDecoration(
                                      color: isDay
                                          ? Colors.white
                                          : AppColors.primary,
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: AppColors.outline,
                                      ),
                                    ),
                                    child: Text(
                                      'Hours',
                                      style: AppText.titleMd.copyWith(
                                        color: isDay
                                            ? Colors.black
                                            : Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 10),
                            Text(
                              'How long the container takes to reach the destination.',
                              style: AppText.bodySm.copyWith(fontSize: 13),
                            ),
                            SizedBox(height: 10),
                          ],
                        ),
                      ),
                      SizedBox(height: 20),
                      _containerWork(
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Container',
                              style: AppText.titleLg.copyWith(
                                color: AppColors.primary,
                              ),
                            ),
                            SizedBox(height: 10),
                            Text('Container size', style: AppText.titleMd),
                            SizedBox(height: 5),
                            Row(
                              children: [
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () => setState(() {
                                      selectedSize = ContainerSize.ft20;
                                    }),
                                    child: Container(
                                      padding: EdgeInsets.all(14),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                          color:
                                              selectedSize == ContainerSize.ft20
                                              ? AppColors.primary
                                              : AppColors.outline,
                                          width:
                                              selectedSize == ContainerSize.ft20
                                              ? 2
                                              : 1,
                                        ),
                                        color:
                                            selectedSize == ContainerSize.ft20
                                            ? AppColors.surfaceLow
                                            : Colors.white,
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text("20ft", style: AppText.titleLg),
                                          SizedBox(height: 5),
                                          Text("up to 33m³"),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 12),
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () => setState(() {
                                      selectedSize = ContainerSize.ft40;
                                    }),
                                    child: Container(
                                      padding: EdgeInsets.all(14),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                          color:
                                              selectedSize == ContainerSize.ft40
                                              ? AppColors.primary
                                              : AppColors.outline,
                                          width:
                                              selectedSize == ContainerSize.ft40
                                              ? 2
                                              : 1,
                                        ),
                                        color: selectedSize == ContainerSize.ft40
                                            ? AppColors.surfaceLow
                                            : Colors.white,
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text("40ft", style: AppText.titleLg),
                                          Text('up to 67m³'),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 10),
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
                          ],
                        ),
                      ),
                      _containerWork(
                        Column(
                          children: [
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
                          ],
                        ),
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
              ),
            ),
    );
  }
}

Widget _containerWork(Widget child) {
  return Container(
    padding: EdgeInsets.symmetric(vertical: 10, horizontal: 13),
    decoration: BoxDecoration(
      color: AppColors.onPrimary,
      borderRadius: BorderRadius.circular(15),
      border: Border.all(
        color: AppColors.outline.withValues(alpha: 0.3),
        width: 1.3,
      ),
    ),
    child: child,
  );
}
