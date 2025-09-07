import 'package:get/get.dart';
import 'package:renvo/core/models/SubCatedory.dart';
import 'package:renvo/core/models/category.dart';
import 'package:renvo/core/services/state_management/state_management/obs.dart';
import 'package:renvo/features/addOrder/Category/controller.dart';

import '../../../core/services/rest_api/rest_api.dart';

class SubCategoryPageController extends GetxController {
  RxString selectedSubCategory = ''.obs;
  final category = Get.find<AddOrderPageController>();
  late CategoriesModel categoryModel;
  var selectedSubCategoryId = 0.obs;
  ObsList<SubCategoryModel> SubCategory = ObsList([]);

  @override
  onInit() {
    categoryModel = Get.arguments as CategoriesModel;

    fetchSubCategory(categoryModel.id);
    super.onInit();
  }

  void fetchSubCategory(int Id) async {
    ResponseModel response = await APIService.instance.request(
      Request(
        endPoint: EndPoints.SubCategory(Id),
        fromJson: SubCategoryModel.fromJson,
      ),
    );
    if (response.success) {
      SubCategory.value = response.data;
    } else {
      SubCategory.error = response.errorType;
    }
  }

  void selectSubCategory(SubCategoryModel subCategory) {
    if (selectedSubCategoryId.value == subCategory.id) {
      selectedSubCategoryId.value = 0;
      selectedSubCategory.value = '';
    } else {
      selectedSubCategoryId.value = subCategory.id;
      selectedSubCategory.value = subCategory.title;
    }
  }
}
