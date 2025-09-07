import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renvo/core/config/app_builder.dart';
import 'package:renvo/core/models/category.dart';
import 'package:renvo/core/services/state_management/state_management/obs.dart';

import '../../../../../../core/services/rest_api/rest_api.dart';

class ControllerStepTwo extends GetxController {
  final AppBuilder appBuilder = Get.find();
  final RxSet<int> selectedCategoryIds = <int>{}.obs;
  final formKeyStep2 = GlobalKey<FormState>();

  void toggleSelection(int id) {
    if (selectedCategoryIds.contains(id)) {
      selectedCategoryIds.remove(id);
    } else {
      selectedCategoryIds.add(id);
    }
  }

  ObsList<CategoriesModel> categories = ObsList([]);

  fetch() async {
    final token = appBuilder.token;
    ResponseModel response = await APIService.instance.request(
      Request(
        endPoint: EndPoints.categories,
        fromJson: CategoriesModel.fromJson,
        header: {"Authorization": "Bearer $token"},
      ),
    );
    if (response.success) {
      categories.value = response.data;
    } else {
      categories.error = response.message;
    }
  }

  @override
  void onInit() {
    fetch();

    super.onInit();
  }
}
