import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renvo/core/localization/strings.dart';
import 'package:renvo/features/join_us_provider/join_us_provider/widgets/BuildStepProgressBar.dart';
import 'package:renvo/features/join_us_provider/stepper/steper_one/index.dart';
import 'package:renvo/features/join_us_provider/stepper/steper_two/index.dart';

import '../../../../core/style/repo.dart';
import '../controller.dart';

class JoinUsProviderForm extends StatelessWidget {
  const JoinUsProviderForm({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(JoinUsProviderPageController());
    return Scaffold(
      appBar: AppBar(
        title: Text(tr(LocaleKeys.Join_as_Services)),
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Container(
            width: 25,
            height: 25,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: StyleRepo.black, width: 2),
            ),
            child: const Center(
              child: Icon(
                Icons.arrow_back_ios_new_rounded,
                color: StyleRepo.black,
                size: 15,
              ),
            ),
          ),
        ),
      ),
      body: Obx(
        () => Column(
          children: [
            BuildStepProgressBar(),
            const SizedBox(height: 16),
            Expanded(
              child: IndexedStack(
                index: controller.currentStep.value,
                children: [
                  StepOnePage(),
                  StepTwoPage(),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (controller.currentStep.value > 0)
                    OutlinedButton(
                      style: ButtonStyle(
                          side: WidgetStateProperty.all(
                              BorderSide(color: StyleRepo.blue))),
                      onPressed: controller.onBackStep,
                      child: Text(
                        tr(LocaleKeys.Back),
                        style: TextStyle(color: StyleRepo.blue),
                      ),
                    ),
                  ElevatedButton(
                    onPressed: controller.onNextStep,
                    child: Text(
                      controller.currentStep.value == 1
                          ? tr(LocaleKeys.join)
                          : tr(LocaleKeys.Next),
                      style: TextStyle(color: StyleRepo.white),
                    ),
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
