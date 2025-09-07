import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:renvo/core/localization/strings.dart';
import 'package:renvo/core/services/state_management/state_management/widgets/obs_widget.dart';
import 'package:renvo/core/style/repo.dart';
import 'package:renvo/features/addOrder/Category/controller.dart';
import 'package:renvo/features/addOrder/Category/widgets/AddOrderCard.dart';
import 'package:renvo/features/addOrder/Category/widgets/CardOrder.dart';

class AddOrderPage extends StatelessWidget {
  const AddOrderPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AddOrderPageController());
    return AddOrderCard(
      CardOrder: SingleChildScrollView(
        physics: AlwaysScrollableScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            children: [
              Text(
                tr(LocaleKeys.Add_Order),
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall!
                    .copyWith(color: StyleRepo.white),
              ),
              Text(
                tr(LocaleKeys.Select_Services),
                maxLines: 1,
                style: Theme.of(context)
                    .textTheme
                    .labelLarge!
                    .copyWith(color: StyleRepo.white),
              ),
              SizedBox(
                height: 31,
              ),
              ObsListBuilder(
                obs: controller.Category,
                builder: (context, Category) {
                  return Column(
                    children: List.generate(
                      Category.length,
                      (index) => Padding(
                        padding: const EdgeInsets.all(15.0),
                        child: CardCategory(
                          category: Category[index],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
