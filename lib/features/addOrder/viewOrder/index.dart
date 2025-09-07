import 'dart:io';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renvo/core/localization/strings.dart';
import 'package:renvo/core/style/repo.dart';
import 'package:renvo/features/addOrder/AddOrderStepper/stepper1/controller.dart';
import 'package:renvo/features/addOrder/viewOrder/controller.dart';
import 'package:renvo/gen/assets.gen.dart';

class ViewOrderPage extends StatelessWidget {
  const ViewOrderPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ViewOrderPageController());
    final step1 = Get.find<Steper1PageController>();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: StyleRepo.white,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Container(
            height: 30,
            width: 30,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(50),
              border: Border.all(color: StyleRepo.white),
            ),
            child: Center(
              child: Icon(Icons.arrow_back_ios_rounded,
                  size: 20, color: StyleRepo.white),
            ),
          ),
          iconSize: 24,
        ),
        title: Text(tr(LocaleKeys.View_Order),
            style: Theme.of(context).textTheme.titleMedium),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(tr(LocaleKeys.Category),
                style: Theme.of(context).textTheme.labelLarge),
            SizedBox(height: 8),
            Text(
              controller.category.selectedCategory.value.isNotEmpty
                  ? controller.category.selectedCategory.value
                  : tr(LocaleKeys.Not_selected),
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            SizedBox(height: 20),
            Text(tr(LocaleKeys.Picture),
                style: Theme.of(context).textTheme.labelLarge),
            SizedBox(height: 10),
            controller.step2.uploadedPhotos.isNotEmpty
                ? Obx(() => Container(
                      padding: EdgeInsets.all(5),
                      width: double.infinity,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: controller.step2.uploadedPhotos
                              .map((xfile) => Padding(
                                    padding: const EdgeInsets.only(right: 13),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(20),
                                      child: Image.file(
                                        File(xfile.path),
                                        width: 80,
                                        height: 80,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ))
                              .toList(),
                        ),
                      ),
                    ))
                : Text(tr(LocaleKeys.no_picture),
                    style: Theme.of(context).textTheme.bodyMedium),
            SizedBox(height: 20),
            Text(tr(LocaleKeys.Services_Type),
                style: Theme.of(context).textTheme.labelLarge),
            SizedBox(height: 8),
            Text(
                step1.selectedAnyTime.value ?? false
                    ? 'As soon as possible'
                    : 'Specific Date',
                style: Theme.of(context).textTheme.bodyMedium),
            SizedBox(height: 20),
            if (!(step1.selectedAnyTime.value ?? false)) ...[
              Text(tr(LocaleKeys.Date_Time),
                  style: Theme.of(context).textTheme.labelLarge),
              SizedBox(height: 14),
              if (step1.selectedDate.value != null)
                Row(
                  children: [
                    Assets.icons.calender.svg(width: 20, height: 20),
                    SizedBox(width: 10),
                    Text(
                        '${step1.selectedDate.value!.month} - ${DateFormat('E').format(step1.selectedDate.value!)} -${step1.selectedDate.value!.year}',
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium!
                            .copyWith(color: StyleRepo.gray)),
                  ],
                ),
              SizedBox(height: 18),
              if (step1.startTime.value != null && step1.endTime.value != null)
                Row(
                  children: [
                    Assets.icons.clock.svg(width: 20, height: 20),
                    SizedBox(width: 10),
                    Text(
                        '${step1.startTime.value!.format(context)} - ${step1.endTime.value!.format(context)}',
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium!
                            .copyWith(color: StyleRepo.gray)),
                  ],
                ),
              SizedBox(height: 20),
            ],
            Text(tr(LocaleKeys.Description),
                style: Theme.of(context).textTheme.labelLarge),
            SizedBox(height: 12),
            Text(controller.step2.description.text,
                style: Theme.of(context).textTheme.bodyMedium),
            SizedBox(height: 20),
            Row(
              children: [
                Text(tr(LocaleKeys.price_range),
                    style: Theme.of(context).textTheme.labelLarge),
                SizedBox(width: 18),
                Text(
                    "${controller.step2.priceRange.value.start.toInt()} - ${controller.step2.priceRange.value.end.toInt()} SEK",
                    style: Theme.of(context)
                        .textTheme
                        .labelLarge!
                        .copyWith(color: StyleRepo.blue)),
              ],
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 62),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () {
                  Get.back();
                },
                child: Text(tr(LocaleKeys.Cancel)),
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Obx(() => ElevatedButton(
                    onPressed:
                        controller.isLoading.value ? null : controller.confirm,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: StyleRepo.green,
                    ),
                    child: controller.isLoading.value
                        ? SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: StyleRepo.white,
                            ),
                          )
                        : Text(tr(LocaleKeys.Confirm)),
                  )),
            )
          ],
        ),
      ),
    );
  }
}
