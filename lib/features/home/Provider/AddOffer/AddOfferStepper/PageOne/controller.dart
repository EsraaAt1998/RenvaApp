import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renvo/core/localization/strings.dart';

class page1offerController extends GetxController {
  late final TextEditingController price, selectedvalue;
  final formKey = GlobalKey<FormState>();
  var selectedunit = ''.obs;
  final List<String> unit = [
    tr(LocaleKeys.Month),
    tr(LocaleKeys.Day),
    tr(LocaleKeys.Hours),
  ];

  @override
  void onInit() {
    price = TextEditingController();
    selectedvalue = TextEditingController();
    super.onInit();
  }

  @override
  void onClose() {
    price.dispose();
    selectedvalue.dispose();

    super.onClose();
  }

  bool validateFields() {
    if (price.text.trim().isEmpty) {
      Get.snackbar(tr(LocaleKeys.Error), tr(LocaleKeys.PleaseEnterPrice));
      return false;
    }
    if (selectedvalue.text.trim().isEmpty) {
      Get.snackbar(tr(LocaleKeys.Error), tr(LocaleKeys.PleaseEnterValue));
      return false;
    }
    if (selectedunit.value.isEmpty) {
      Get.snackbar(tr(LocaleKeys.Error), tr(LocaleKeys.PleaseSelectUnit));
      return false;
    }
    return true;
  }
}
