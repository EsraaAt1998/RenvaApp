import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renvo/core/localization/strings.dart';
import 'package:renvo/core/style/repo.dart';
import 'package:renvo/features/addOrder/AddOrderStepper/widgets/buildstepper.dart';
import 'package:renvo/features/addOrder/AddOrderStepper/controller.dart';
import 'package:renvo/features/addOrder/AddOrderStepper/stepper1/index.dart';
import 'package:renvo/features/addOrder/AddOrderStepper/stepper2/index.dart';
import 'package:renvo/gen/assets.gen.dart';

class AddOrderSteperPage extends StatelessWidget {
  const AddOrderSteperPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AddOrderSteperPageController());
    return Scaffold(
      appBar: AppBar(
        backgroundColor: StyleRepo.blue,
        elevation: 0,
        toolbarHeight: MediaQuery.of(context).size.height * 0.20,
        automaticallyImplyLeading: false,
        flexibleSpace: Container(
          alignment: Alignment.center,
          child: Assets.icons.renva
              .svg(width: 350, height: 92, color: StyleRepo.white),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          color: StyleRepo.blue,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Container(
            color: StyleRepo.softWhite,
            child: Obx(
              () => Column(
                children: [
                  BuildStep(),
                  const SizedBox(height: 16),
                  Expanded(
                    child: IndexedStack(
                      index: controller.currentStep.value,
                      children: [
                        Steper1Page(),
                        Steper2Page(),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        if (controller.currentStep.value > 0)
                          OutlinedButton(
                            onPressed: controller.onBackStep,
                            child: Text(tr(LocaleKeys.Back),
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge!
                                    .copyWith(color: StyleRepo.blue)),
                          ),
                        ElevatedButton(
                          onPressed: () {
                            controller.onNextStep();
                          },
                          child: Text(
                            controller.currentStep.value == 1
                                ? tr(LocaleKeys.join)
                                : tr(LocaleKeys.Next),
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
