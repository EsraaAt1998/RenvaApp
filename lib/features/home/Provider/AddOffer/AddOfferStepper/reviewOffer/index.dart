import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renvo/core/localization/strings.dart';
import 'package:renvo/core/style/repo.dart';
import 'package:renvo/features/home/Provider/AddOffer/AddOfferStepper/reviewOffer/controller.dart';
import 'package:renvo/gen/assets.gen.dart';

class ReviewOfferPage extends StatelessWidget {
  const ReviewOfferPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ReviewOfferPageController());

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
        title: Text(tr(LocaleKeys.Review_Offer),
            style: Theme.of(context).textTheme.titleMedium),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(tr(LocaleKeys.Picture),
                style: Theme.of(context).textTheme.labelLarge),
            SizedBox(height: 10),
            controller.photo.uploadedPhotos.isNotEmpty
                ? Obx(() => Container(
                      padding: EdgeInsets.all(5),
                      width: double.infinity,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: controller.photo.uploadedPhotos
                              .map((xfile) => Padding(
                                    padding: const EdgeInsets.only(right: 10),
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
            SizedBox(height: 15),
            Text(tr(LocaleKeys.Description),
                style: Theme.of(context).textTheme.labelLarge),
            SizedBox(height: 8),
            Text(controller.step3.description.text,
                style: Theme.of(context).textTheme.bodyMedium),
            SizedBox(height: 15),
            Row(
              children: [
                Text(tr(LocaleKeys.price_range),
                    style: Theme.of(context).textTheme.labelLarge),
                SizedBox(width: 18),
                Text("${controller.step1.price.text} - SEK",
                    style: Theme.of(context)
                        .textTheme
                        .labelLarge!
                        .copyWith(color: StyleRepo.blue)),
              ],
            ),
            SizedBox(height: 15),
            Row(
              children: [
                Text(tr(LocaleKeys.Execution_Time),
                    style: Theme.of(context).textTheme.labelLarge),
                SizedBox(width: 14),
                Text(
                    "${controller.step1.selectedvalue.text} - ${controller.step1.selectedunit.value}",
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium!
                        .copyWith(color: StyleRepo.darkGrey)),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 62),
        child: Obx(() => ElevatedButton(
              onPressed: controller.isLoading.value ? null : controller.confirm,
              child: controller.isLoading.value
                  ? SizedBox(
                      height: 24,
                      width: 24,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: StyleRepo.white,
                      ),
                    )
                  : Text(tr(LocaleKeys.done)),
            )),
      ),
    );
  }
}
