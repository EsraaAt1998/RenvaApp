import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:renvo/features/addOrder/AddOrderStepper/stepper2/controller.dart';

class AddOfferSteperPageController extends GetxController {
  RxInt currentStep = 0.obs;

  final formKeyStep1 = GlobalKey<FormState>();
  final formKeyStep2 = GlobalKey<FormState>();

  void onNextStep() {
    switch (currentStep.value) {
      case 0:
        if (formKeyStep1.currentState!.validate()) {
          currentStep.value++;
        }
        break;

      case 1:
        if (formKeyStep2.currentState!.validate()) {
          final step2 = Get.find<Steper2PageController>();

          if (!step2.validateStep2()) {
            return;
          }
        }
        break;
    }
  }

  void onBackStep() {
    if (currentStep.value > 0) currentStep.value--;
  }

  @override
  void onInit() {
    super.onInit();
  }
}
