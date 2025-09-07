import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:renvo/core/models/category.dart';
import 'package:renvo/core/routes/routes.dart';
import 'package:renvo/core/style/repo.dart';
import 'package:renvo/features/addOrder/Category/controller.dart';
import 'package:renvo/gen/assets.gen.dart';

class CardCategory extends StatelessWidget {
  final CategoriesModel category;
  const CardCategory({
    super.key,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AddOrderPageController>();

    return GestureDetector(
        onTap: () {
          Get.toNamed(Pages.Subcategory.value, arguments: category);
        },
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 25.8, sigmaY: 25.8),
            child: Container(
              height: 105,
              width: 330,
              color: StyleRepo.white.withOpacity(0.1),
              child: Row(
                children: [
                  Assets.icons.linewhite.svg(),
                  const SizedBox(width: 5),
                  category.svg != null && category.svg!.isNotEmpty
                      ? SizedBox(
                          width: 50,
                          height: 50,
                          child: SvgPicture.string(
                            category.svg!,
                            fit: BoxFit.contain,
                          ))
                      : const SizedBox(),
                  SizedBox(width: 5),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          category.title,
                          style: Theme.of(context)
                              .textTheme
                              .labelLarge!
                              .copyWith(color: StyleRepo.white),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          category.description?.join(' ') ?? '',
                          style: Theme.of(context)
                              .textTheme
                              .labelSmall!
                              .copyWith(color: StyleRepo.white),
                        ),
                      ],
                    ),
                  ),
                  Assets.icons.arrowRight.svg(height: 24, width: 24),
                  SizedBox(
                    width: 20,
                  )
                ],
              ),
            ),
          ),
        ));
  }
}
