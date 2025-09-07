import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renvo/core/localization/strings.dart';

import 'package:renvo/features/home/Provider/AddOffer/AddOfferStepper/PageTwo/controller.dart';

class page3offerController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final upload = Get.find<page2offerController>();
  late final TextEditingController description;

  @override
  void onInit() {
    description = TextEditingController();

    super.onInit();
  }

  @override
  void onClose() {
    description.dispose();

    super.onClose();
  }

  bool validate() {
    if (description.text.trim().isEmpty) {
      Get.snackbar(
          tr(LocaleKeys.Error), tr(LocaleKeys.Please_enter_a_description));
      return false;
    }

    return true;
  }
}
