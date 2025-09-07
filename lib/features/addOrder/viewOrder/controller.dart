import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide MultipartFile, FormData;
import 'package:renvo/core/config/app_builder.dart';
import 'package:renvo/core/localization/strings.dart';
import 'package:renvo/core/routes/routes.dart';
import 'package:renvo/features/addOrder/AddOrderStepper/controller.dart';
import 'package:renvo/features/addOrder/AddOrderStepper/stepper1/controller.dart';
import 'package:renvo/features/addOrder/AddOrderStepper/stepper2/controller.dart';
import 'package:renvo/features/addOrder/Category/controller.dart';
import 'package:renvo/features/addOrder/SubCategory/controller.dart';

import '../../../core/services/rest_api/rest_api.dart';

class ViewOrderPageController extends GetxController {
  final subcat = Get.find<SubCategoryPageController>();

  final step1 = Get.find<Steper1PageController>();
  final step2 = Get.find<Steper2PageController>();
  final category = Get.find<AddOrderPageController>();
  final step = Get.find<AddOrderSteperPageController>();
  late final int id;
  final AppBuilder appBuilder = Get.find();
  var isLoading = false.obs;

  @override
  onInit() {
    super.onInit();
  }

  void confirm() async {
    isLoading.value = true;
    final token = appBuilder.token;

    final String type = step1.selectedAnyTime.value == true
        ? "immediately"
        : "none_immediately";
    final String date = step1.selectedAnyTime.value == true
        ? DateFormat('yyyy-MM-dd').format(DateTime.now())
        : (step1.selectedDate.value != null
            ? DateFormat('yyyy-MM-dd').format(step1.selectedDate.value!)
            : '');

    final String? startAt = step1.selectedAnyTime.value == true
        ? formatTimeOfDay(const TimeOfDay(hour: 0, minute: 0))
        : formatTimeOfDay(step1.startTime.value!);

    final String? endAt = step1.selectedAnyTime.value == true
        ? formatTimeOfDay(const TimeOfDay(hour: 23, minute: 59))
        : formatTimeOfDay(step1.endTime.value!);

    final formMap = <String, dynamic>{
      "address_id": 2,
      "address_lat": 32.000,
      "address_long": 24.5555,
      "address_title": "test",
      "description": step2.description.text,
      "date": date,
      "type": type,
      "main_category_id": subcat.categoryModel.id,
      "prv_category_id": step.subcategoryId.value,
      "min_price": step2.priceRange.value.start.toStringAsFixed(0),
      "max_price": step2.priceRange.value.end.toStringAsFixed(0),
      "start_at": startAt,
      "end_at": endAt,
    };

    for (int i = 0; i < step2.uploadedPhotos.length; i++) {
      final file = await MultipartFile.fromFile(
        step2.uploadedPhotos[i].path,
        filename: step2.uploadedPhotos[i].name,
      );
      formMap["gallery[$i]"] = file;
    }

    final response = await APIService.instance.request(
      Request(
        endPoint: EndPoints.addOrders,
        method: RequestMethod.Post,
        header: {"Authorization": "Bearer $token"},
        body: FormData.fromMap(formMap),
      ),
    );

    if (response.success) {
      Get.snackbar(
          tr(LocaleKeys.Success), tr(LocaleKeys.Order_sent_successfully));
    } else {
      Get.snackbar(tr(LocaleKeys.alert), tr(LocaleKeys.Order_faild));
    }
    Get.until((route) => route.settings.name == Pages.home.value);
  }

  String formatTimeOfDay(TimeOfDay time) {
    final now = DateTime.now();
    final dt = DateTime(now.year, now.month, now.day, time.hour, time.minute);
    return DateFormat('HH:mm:ss').format(dt);
  }
}
