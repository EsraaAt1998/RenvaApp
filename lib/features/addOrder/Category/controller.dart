import 'package:get/get.dart';
import 'package:renvo/core/models/SubCatedory.dart';
import 'package:renvo/core/models/category.dart';
import 'package:renvo/core/services/state_management/state_management/obs.dart';

import '../../../core/services/rest_api/rest_api.dart';

class AddOrderPageController extends GetxController {
  RxString selectedCategory = ''.obs;

  ObsList<CategoriesModel> Category = ObsList([]);
  ObsList<SubCategoryModel> SubCategory = ObsList([]);

  @override
  onInit() {
    fetchCategory();
    super.onInit();
  }

  void fetchCategory() async {
    ResponseModel response = await APIService.instance.request(
      Request(
        endPoint: EndPoints.categories,
        fromJson: CategoriesModel.fromJson,
      ),
    );
    if (response.success) {
      Category.value = response.data;
    } else {
      Category.error = response.errorType;
    }
  }
}
