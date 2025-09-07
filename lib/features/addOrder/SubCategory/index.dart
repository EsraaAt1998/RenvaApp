import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:renvo/core/localization/strings.dart';
import 'package:renvo/core/routes/routes.dart';
import 'package:renvo/core/services/state_management/state_management/widgets/obs_widget.dart';
import 'package:renvo/core/style/repo.dart';
import 'package:renvo/features/addOrder/Category/controller.dart';
import 'package:renvo/features/addOrder/SubCategory/controller.dart';
import 'package:renvo/features/addOrder/Category/widgets/AddOrderCard.dart';

class SubcategoryPage extends StatelessWidget {
  final controller = Get.put(SubCategoryPageController());
  final category = Get.find<AddOrderPageController>();

  @override
  Widget build(BuildContext context) {
    return AddOrderCard(
      CardOrder: SingleChildScrollView(
        physics: AlwaysScrollableScrollPhysics(),
        child: Container(
          width: double.infinity,
          height: MediaQuery.of(context).size.height * .7,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          decoration: BoxDecoration(
            color: StyleRepo.white,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(24),
              topRight: Radius.circular(24),
            ),
            boxShadow: [
              BoxShadow(
                color: StyleRepo.black.withOpacity(0.05),
                blurRadius: 10,
                offset: Offset(0, -2),
              )
            ],
          ),
          child: Column(
            children: [
              Text(
                controller.categoryModel.title,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              Text(
                controller.categoryModel.description?.join("\n") ?? "",
                textAlign: TextAlign.start,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 20),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  tr(LocaleKeys.choose_subcategory),
                  style: Theme.of(context)
                      .textTheme
                      .titleSmall!
                      .copyWith(color: StyleRepo.blue),
                ),
              ),
              const SizedBox(height: 12),
              ObsListBuilder(
                  obs: controller.SubCategory,
                  errorBuilder: (context, error) => Text(error,
                      style: Theme.of(context).textTheme.titleSmall!),
                  builder: (context, subCategories) {
                    return Column(
                      children: List.generate(subCategories.length, (index) {
                        final isSelected =
                            controller.selectedSubCategoryId.value ==
                                subCategories[index].id;

                        return Material(
                          color: StyleRepo.transparent,
                          child: InkWell(
                            onTap: () => controller
                                .selectSubCategory(subCategories[index]),
                            child: Container(
                              width: 100,
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if (subCategories[index].svg?.isNotEmpty ==
                                      true)
                                    SizedBox(
                                      width: 50,
                                      height: 50,
                                      child: SvgPicture.string(
                                        subCategories[index].svg!,
                                        fit: BoxFit.contain,
                                        color: isSelected
                                            ? StyleRepo.blue
                                            : StyleRepo.gray,
                                      ),
                                    ),
                                  const SizedBox(height: 8),
                                  Text(subCategories[index].title,
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall!
                                          .copyWith(
                                            color: isSelected
                                                ? StyleRepo.blue
                                                : StyleRepo.gray,
                                          )),
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                    );
                  }),
              Spacer(),
              Obx(() {
                final isEnabled = controller.selectedSubCategoryId.value != 0;

                return ElevatedButton(
                  onPressed: isEnabled
                      ? () {
                          Get.toNamed(
                            Pages.AddOrderSteper.value,
                            arguments: controller.selectedSubCategoryId.value,
                          );
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        isEnabled ? StyleRepo.blue : Colors.grey.shade300,
                    foregroundColor: isEnabled ? Colors.white : Colors.grey,
                  ),
                  child: Text(tr(LocaleKeys.continue1)),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
