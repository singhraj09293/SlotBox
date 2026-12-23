import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:slot_box/core/theme/app_colors.dart';
import 'package:slot_box/core/theme/app_textstyle.dart';
import 'package:slot_box/features/listener/domain/entities/container_listing.dart';
import 'package:slot_box/features/tader/presentation/screen/container_booking.dart';

class DetailContainer extends StatelessWidget {
  final ContainerListing container;
  const DetailContainer({super.key, required this.container});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Container Detail', style: AppText.titleLg)),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.symmetric(vertical: 20, horizontal: 15),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.outlineVarient),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${container.size.label}  ${container.type.label}',
                        style: AppText.bodyMd.copyWith(
                          color: AppColors.secondary,
                        ),
                      ),
                      SizedBox(height: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            '₹${container.pricePerM3}',
                            style: AppText.titleLg.copyWith(
                              fontSize: 25,
                              color: AppColors.primary,
                            ),
                          ),
                          Text('per m³'),
                        ],
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Text(container.fromCity, style: AppText.titleLg),
                      Icon(Icons.arrow_forward),
                      Text(container.toPlace, style: AppText.titleLg),
                    ],
                  ),
                  SizedBox(height: 10),
                  Divider(color: AppColors.outlineVarient, height: 1),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.calendar_month,
                            color: AppColors.secondary,
                          ),
                          SizedBox(width: 10),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Departure'),
                              Text(
                                DateFormat(
                                  'dd MMM yyyy',
                                ).format(container.departureDate),
                                style: AppText.titleLg,
                              ),
                            ],
                          ),
                        ],
                      ),
                      Spacer(),
                      Row(
                        children: [
                          Icon(
                            Icons.watch_later_outlined,
                            color: AppColors.secondary,
                            size: 25,
                          ),
                          SizedBox(width: 10),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text('Est. Transit'),
                              Text(
                                container.transitDays.toString(),
                                style: AppText.titleLg,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            Container(
              padding: EdgeInsets.symmetric(vertical: 20, horizontal: 15),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.outlineVarient),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Container Space', style: AppText.titleLg),
                      Container(
                        padding: EdgeInsets.symmetric(
                          vertical: 5,
                          horizontal: 10,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.secondaryContainer,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          '${container.remainingSpace}m³ left',
                          style: AppText.bodyMd.copyWith(fontSize: 15),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  LinearProgressIndicator(
                    value:
                        (container.totalSpace - container.remainingSpace) /
                        container.totalSpace,
                    minHeight: 8,
                    borderRadius: BorderRadius.circular(99),
                    color: AppColors.secondary,
                    backgroundColor: AppColors.outline.withValues(alpha: 0.3),
                  ),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      containerBox(
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('Total'),
                            Text(
                              container.totalSpace.toString(),
                              style: AppText.titleMd,
                            ),
                          ],
                        ),
                        AppColors.grey,
                      ),
                      containerBox(
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('Booked'),
                            Text(
                              '${container.totalSpace - container.remainingSpace}',
                              style: AppText.titleMd,
                            ),
                          ],
                        ),
                        AppColors.grey,
                      ),
                      containerBox(
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Remaning',
                              style: AppText.bodyMd.copyWith(
                                color: AppColors.onSecondaryContainer,
                              ),
                            ),
                            Text(
                              container.remainingSpace.toString(),
                              style: AppText.titleMd.copyWith(
                                color: AppColors.onSecondaryContainer,
                              ),
                            ),
                          ],
                        ),
                        AppColors.secondaryContainer.withValues(alpha: 0.5),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Container(
              padding: EdgeInsets.symmetric(vertical: 20, horizontal: 15),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: AppColors.outlineVarient),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.primary,
                        ),
                        child: Text(
                          container.providerName[0].toUpperCase(),
                          style: AppText.titleMd.copyWith(
                            fontSize: 25,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      SizedBox(width: 15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            container.providerName,
                            style: AppText.headlineMd,
                          ),
                          SizedBox(height: 7),
                          Row(
                            children: [
                              Icon(
                                Icons.verified_rounded,
                                color: AppColors.secondary,
                                size: 20,
                              ),

                              Text(
                                'Verified Provider',
                                style: AppText.bodyMd.copyWith(
                                  color: AppColors.secondary,
                                  fontSize: 15,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Spacer(),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.star, color: Colors.amber.shade800),
                              Text('4.8', style: AppText.titleMd),
                            ],
                          ),
                          SizedBox(height: 5),
                          Text('43 reviews'),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Divider(color: AppColors.outlineVarient, height: 0.7),
                  SizedBox(height: 10),
                  Text(
                    '"Punctual pickup from Hingna MIDC and smooth customs gate-in at JNPT." — Recent exporter review',
                    style: AppText.bodyMd,
                  ),
                ],
              ),
            ),
            Spacer(),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ContainerBooking(id: container.id),
                  ),
                );
              },
              child: Text('Book Space'),
            ),
          ],
        ),
      ),
    );
  }
}

Widget containerBox(Widget con, Color color) {
  return Container(
    padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(12),
    ),
    child: con,
  );
}
