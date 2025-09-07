// rating_bottom_sheet.dart
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renvo/core/localization/strings.dart';
import 'package:renvo/core/style/repo.dart';
import 'package:renvo/core/widgets/image.dart';
import 'package:renvo/core/models/OrderCustProv.dart';
import 'package:renvo/features/MyOrder/Rating/controller.dart';
import 'package:renvo/gen/assets.gen.dart';
import 'package:smooth_star_rating_null_safety/smooth_star_rating_null_safety.dart';

class RatingBottomSheet extends StatelessWidget {
  final Provider provider;
  final int OrderId;
  const RatingBottomSheet(
      {super.key, required this.provider, required this.OrderId});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(RatingController());
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 16,
        right: 16,
        top: 24,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(tr(LocaleKeys.Rating),
                style: Theme.of(context).textTheme.titleMedium),
            SizedBox(height: 16),
            AppImage(
              path: provider.avatar.originalUrl.isNotEmpty == true
                  ? provider.avatar.originalUrl
                  : Assets.icons.profile.path,
              type: provider.avatar.originalUrl.isNotEmpty == true
                  ? ImageType.CachedNetwork
                  : ImageType.Asset,
              height: 120,
              width: 120,
              decoration: const BoxDecoration(shape: BoxShape.circle),
            ),
            SizedBox(height: 8),
            Text(provider.name, style: Theme.of(context).textTheme.titleMedium),
            SizedBox(height: 8),
            Obx(() => SmoothStarRating(
                  onRatingChanged: controller.setRating,
                  starCount: 5,
                  rating: controller.rating.value,
                  size: 30.0,
                  filledIconData: Icons.star,
                  halfFilledIconData: Icons.star_half,
                  color: StyleRepo.orange,
                  borderColor: StyleRepo.orange,
                  spacing: 2.0,
                )),
            SizedBox(height: 8),
            Obx(() => Text(
                controller.rating.value == 4 ? tr(LocaleKeys.VeryGood) : "",
                style: Theme.of(context).textTheme.titleSmall)),
            SizedBox(height: 8),
            Obx(
              () => Text(
                  "${tr(LocaleKeys.YouRated)} ${controller.rating.toInt()} STars",
                  style: Theme.of(context).textTheme.bodyMedium),
            ),
            SizedBox(height: 16),
            TextField(
              onChanged: controller.setComment,
              decoration: InputDecoration(
                hintText: tr(LocaleKeys.AddComment),
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              maxLines: 3,
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => controller.RateOrder(OrderId),
              child: Text(
                tr(LocaleKeys.done),
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
