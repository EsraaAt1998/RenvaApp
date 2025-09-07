import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renvo/features/addOrder/AddOrderStepper/controller.dart';

enum ServiceType { asap, specificDate }

class Steper1PageController extends AddOrderSteperPageController {
  Rx<TimeOfDay?> startTime = Rx<TimeOfDay?>(null);
  Rx<TimeOfDay?> endTime = Rx<TimeOfDay?>(null);

  Rx<DateTime?> selectedDate = Rx<DateTime?>(null);
  RxnBool selectedAnyTime = RxnBool(false);

  void selectAnyTime(bool value) {
    selectedAnyTime.value = value;
  }

  @override
  void onInit() {
    super.onInit();
    selectedAnyTime.value = null;
  }

  var selectedType = ServiceType.asap.obs;
  Future<void> selectDate(Rx<DateTime?> dateField, BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate.value ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(Duration(days: 365)),
    );
    if (picked != null) {
      selectedDate.value = picked;
    }
  }

  Future<void> selectTime(
      Rx<TimeOfDay?> timeField, BuildContext context) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: timeField.value ?? TimeOfDay.now(),
    );
    if (picked != null) {
      timeField.value = picked;
    }
  }
}
