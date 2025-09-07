import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:renvo/core/models/category.dart';
import 'package:renvo/core/style/repo.dart';
import 'package:renvo/features/join_us_provider/join_us_provider/controller.dart';
import 'package:renvo/gen/assets.gen.dart';

class ServicesCard extends StatelessWidget {
  final CategoriesModel category;
  final RxBool isChecked;
  const ServicesCard({
    super.key,
    required this.category,
    required this.isChecked,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<JoinUsProviderPageController>();
    return Padding(
      padding: const EdgeInsets.all(6.0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 25.8, sigmaY: 25.8),
          child: Container(
            height: 105,
            width: MediaQuery.of(context).size.width * 0.9,
            color: StyleRepo.white.withOpacity(0.1),
            child: Obx(
              () => Row(
                children: [
                  isChecked.value
                      ? Assets.icons.linewhite.svg()
                      : const SizedBox(
                          width: 6,
                        ),
                  SizedBox(
                    width: 6,
                  ),
                  category.svg != null && category.svg!.isNotEmpty
                      ? SizedBox(
                          width: 40,
                          height: 40,
                          child: SvgPicture.string(
                            category.svg!,
                            fit: BoxFit.contain,
                          ))
                      : const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          category.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context)
                              .textTheme
                              .labelLarge!
                              .copyWith(color: StyleRepo.white),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          (category.description != null)
                              ? category.description!.join(' ')
                              : '',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context)
                              .textTheme
                              .labelSmall!
                              .copyWith(color: StyleRepo.white),
                          softWrap: false,
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Obx(
                      () => Checkbox(
                        value: isChecked.value,
                        onChanged: (val) {
                          isChecked.value = val!;
                          if (isChecked.value == true) {
                            controller.checkCategory.add(category.id);
                          } else {
                            controller.checkCategory.remove(category.id);
                          }
                        },
                        checkColor: StyleRepo.indigo,
                        activeColor: StyleRepo.white,
                        shape: const CircleBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 1),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
