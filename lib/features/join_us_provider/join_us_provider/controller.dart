import 'package:get/get.dart' hide MultipartFile, FormData;
import 'package:flutter/material.dart';
import 'package:renvo/features/join_us_provider/stepper/steper_two/controller.dart';

class JoinUsProviderPageController extends GetxController {
  final formKeyStep1 = GlobalKey<FormState>();
  final formKeyStep2 = GlobalKey<FormState>();
  final RxInt currentStep = 0.obs;
  List<RxBool> checkboxes = <RxBool>[].obs;
  List<int> checkCategory = [];
  void initializeCheckboxes(int count) {
    checkboxes = List.generate(count, (_) => false.obs);
  }

  @override
  void onInit() {
    super.onInit();

    initializeCheckboxes(4);
  }

  @override
  void onClose() {
    super.onClose();
  }

  void onNextStep() {
    switch (currentStep.value) {
      case 0:
        if (formKeyStep1.currentState!.validate()) currentStep.value++;
        break;
      case 1:
        final step2 = Get.find<StepTwoPageController>();
        if (formKeyStep2.currentState!.validate() &&
            step2.validateCustomFields()) {
          step2.confirm();
        }
        break;
    }
  }

  void onBackStep() {
    if (currentStep.value > 0) currentStep.value--;
  }
}
