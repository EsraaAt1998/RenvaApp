import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renvo/core/localization/strings.dart';
import 'package:renvo/core/style/repo.dart';
import 'package:renvo/features/Profile/update_provider/controller.dart';
import 'package:renvo/features/Profile/update_provider/widgets/steper/step_one/step_one.dart';
import 'package:renvo/features/Profile/update_provider/widgets/steper/step_two/step_two.dart';
import 'package:renvo/features/Profile/update_provider/widgets/steper/widgets/steper_progress_bar.dart';
import 'package:renvo/gen/assets.gen.dart';

class UpdateProviderPage extends StatelessWidget {
  const UpdateProviderPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(UpdateProviderPageController());

    return Scaffold(
      body: Container(
        color: StyleRepo.white,
        child: Stack(
          children: [
            Positioned(
              top: 120,
              left: 0,
              right: 0,
              child: Assets.icons.renva.svg(color: StyleRepo.blue_gray),
            ),
            SafeArea(
              child: Obx(
                () => Column(
                  children: [
                    StepProgressBar2(),
                    const SizedBox(height: 16),
                    Expanded(
                      child: IndexedStack(
                        index: controller.currentStep.value,
                        children: [UpdateStepOne(), UpdateStepTwo()],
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
                                  BorderSide(color: StyleRepo.blue),
                                ),
                              ),
                              onPressed: controller.onBackStep,
                              child: Text(
                                tr(LocaleKeys.Back),
                                style: TextStyle(color: StyleRepo.blue),
                              ),
                            ),
                          Obx(() {
                            if (controller.isLoading.value) {
                              return const Center(
                                child: CircularProgressIndicator(),
                              );
                            }

                            if (controller.currentStep.value == 1) {
                              return ElevatedButton(
                                onPressed: controller.updateProv,
                                child: Text(tr(LocaleKeys.Confirm)),
                              );
                            } else {
                              return ElevatedButton(
                                onPressed: controller.onNextStep,
                                child: Text(tr(LocaleKeys.Next)),
                              );
                            }
                          }),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
