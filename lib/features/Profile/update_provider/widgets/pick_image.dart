import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renvo/core/style/repo.dart';
import 'package:renvo/core/widgets/svg_icon.dart';
import 'package:renvo/features/Profile/update_provider/controller.dart';
import 'package:renvo/gen/assets.gen.dart';

class PickImageMyProfilePro extends StatelessWidget {
  const PickImageMyProfilePro({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<UpdateProviderPageController>();

    return Obx(() {
      final profile = controller.controllerStepOne.profile.value;
      final imagePath = controller.controllerStepOne.image.value;

      Widget avatarImage;

      if (imagePath.isNotEmpty && File(imagePath).existsSync()) {
        avatarImage = Image.file(
          File(imagePath),
          fit: BoxFit.cover,
          width: 140,
          height: 140,
        );
      } else {
        final imageUrl = profile?.avatar.originalUrl;

        if (imageUrl != null && imageUrl.isNotEmpty) {
          avatarImage = CachedNetworkImage(
            imageUrl: imageUrl,
            fit: BoxFit.cover,
            width: 140,
            height: 140,
            errorWidget: (context, url, error) => SvgIcon(
              icon: Assets.icons.user,
              size: 140,
              color: StyleRepo.lightGrey2,
            ),
            placeholder: (context, url) =>
                const Center(child: CircularProgressIndicator()),
          );
        } else {
          avatarImage = Center(
            child: SvgIcon(
              icon: Assets.icons.user,
              size: 140,
              color: StyleRepo.lightGrey,
            ),
          );
        }
      }

      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Stack(
            alignment: Alignment.bottomRight,
            children: [
              Container(
                width: 140,
                height: 140,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                ),
                child: ClipOval(child: avatarImage),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: TextButton(
                  onPressed: () async =>
                      controller.controllerStepOne.pickImage(),
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    shape: const CircleBorder(),
                  ),
                  child: Container(
                    width: 41,
                    height: 41,
                    padding: const EdgeInsets.all(8),
                    decoration: const BoxDecoration(
                      color: StyleRepo.white,
                      shape: BoxShape.circle,
                    ),
                    child: SvgIcon(
                      icon: Assets.icons.camera,
                      color: StyleRepo.blue,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      );
    });
  }
}
