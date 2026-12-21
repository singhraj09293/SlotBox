import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:slot_box/core/theme/app_colors.dart';
import 'package:slot_box/core/theme/app_textstyle.dart';
import 'package:slot_box/features/listener/domain/entities/container_listing.dart';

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
                          ),
                          SizedBox(width: 10),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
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
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text('Container Space', style: AppText.titleMd),
                      LinearProgressIndicator(
                        value:
                            (container.totalSpace - container.remainingSpace) /
                            container.totalSpace,
                        minHeight: 8,
                        borderRadius: BorderRadius.circular(99),
                        color: AppColors.secondary,
                        backgroundColor: AppColors.outline.withValues(
                          alpha: 0.3,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 7),
                  Row(children: [
                    containerBox('Total','${container.totalSpace}',AppColors.outlineVarient,TextStyle(color: )),
                    containerBox('Booked','${container.totalSpace-container.remainingSpace}', AppColors.outlineVarient),
                    containerBox('Remaining', '${container.remainingSpace}',AppColors.secondary)
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget containerBox(String label, String text, Color color,TextStyle styleA,TextStyle styleB) {
  return Container(
    padding: EdgeInsets.all(15),
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Column(
      children: [
        Text(label,style: styleA,),
        Text(text, style: styleB,)
      ],
    ),
  );
}
