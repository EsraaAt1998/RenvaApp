import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renvo/core/localization/strings.dart';
import 'package:renvo/core/style/repo.dart';
import 'package:renvo/features/addOrder/AddOrderStepper/controller.dart';

class BuildStep extends StatelessWidget {
  const BuildStep({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AddOrderSteperPageController>();
    final List<String> stepTitles = [
      tr(
        LocaleKeys.SelectServicesType,
      ),
      tr(LocaleKeys.Complete_Order),
    ];

    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: Container(
          color: StyleRepo.softWhite,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Obx(() => Row(
                    children: List.generate(2, (index) {
                      final isActive = controller.currentStep.value == index;
                      final isCompleted = controller.currentStep.value > index;
                      final isLast = index == 1;

                      return GestureDetector(
                        onTap: () {
                          if (index <= controller.currentStep.value) {
                            controller.currentStep.value = index;
                          }
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                          height: 61,
                          width: isActive ? 200 : 38,
                          margin: EdgeInsets.only(right: isLast ? 0 : 8),
                          decoration: BoxDecoration(
                            color: isCompleted || isActive
                                ? StyleRepo.green
                                : StyleRepo.lightGrey2,
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Center(
                            child: AnimatedSwitcher(
                              duration: const Duration(milliseconds: 300),
                              switchInCurve: Curves.easeIn,
                              switchOutCurve: Curves.easeOut,
                              transitionBuilder: (child, animation) {
                                return FadeTransition(
                                  opacity: animation,
                                  child: SizeTransition(
                                    sizeFactor: animation,
                                    axis: Axis.horizontal,
                                    child: child,
                                  ),
                                );
                              },
                              child: Center(
                                child: isActive || isCompleted
                                    ? Row(
                                        key: ValueKey(
                                            'step-$index-${isActive ? 'active' : 'done'}'),
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          if (isCompleted)
                                            const Icon(
                                              Icons.check,
                                              color: StyleRepo.white,
                                              size: 20,
                                            ),
                                          if (isCompleted)
                                            const SizedBox(width: 6),
                                          if (isActive)
                                            Flexible(
                                              child: Text(stepTitles[index],
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  softWrap: false,
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .labelLarge!
                                                      .copyWith(
                                                          color:
                                                              StyleRepo.white)),
                                            ),
                                        ],
                                      )
                                    : const SizedBox.shrink(),
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                  )),
            ),
          )),
    );
  }
}
