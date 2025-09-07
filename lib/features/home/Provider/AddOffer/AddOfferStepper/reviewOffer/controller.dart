import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:renvo/core/config/app_builder.dart';
import 'package:renvo/core/localization/strings.dart';
import 'package:renvo/core/routes/routes.dart';
import 'package:renvo/features/MyOrder/MyOrders/controller.dart';
import 'package:renvo/features/home/Provider/AddOffer/AddOfferStepper/PageOne/controller.dart';
import 'package:renvo/features/home/Provider/AddOffer/AddOfferStepper/PageThree/controller.dart';
import 'package:get/get.dart' hide MultipartFile, FormData;
import 'package:renvo/features/home/Provider/AddOffer/AddOfferStepper/PageTwo/controller.dart';
import 'package:renvo/features/home/Provider/OrderDetails/controller.dart';
import '../../../../../../core/services/rest_api/rest_api.dart';

class ReviewOfferPageController extends GetxController {
  final photo = Get.find<page2offerController>();
  final step1 = Get.find<page1offerController>();
  final step3 = Get.find<page3offerController>();
  final orderdetail = Get.find<OrderDetailsPageController>();
  var isLoading = false.obs;
  final AppBuilder appBuilder = Get.find();

  void confirm() async {
    if (isLoading.value) return;
    isLoading.value = true;

    try {
      final formMap = <String, dynamic>{
        "order_id": orderdetail.Order.id,
        "description": step3.description.text,
        "time": step1.selectedvalue.text,
        "time_type": step1.selectedunit.value,
        "price": step1.price.text,
      };

      for (int i = 0; i < photo.uploadedPhotos.length; i++) {
        final file = await MultipartFile.fromFile(photo.uploadedPhotos[i].path);
        formMap["gallery[$i]"] = file;
      }
      final response = await APIService.instance.request(
        Request(
          endPoint: EndPoints.addoffer,
          method: RequestMethod.Post,
          body: FormData.fromMap(formMap),
        ),
      );

      if (response.success) {
        Get.until((route) => route.settings.name == Pages.home.value);
        if (Get.isRegistered<MyOrderPageController>()) {
          final MyOrderController = Get.find<MyOrderPageController>();
          await MyOrderController.pagerControllerwaiting.refreshData();
        }

        Get.snackbar(
            tr(LocaleKeys.Success), tr(LocaleKeys.offer_sent_successfully));
      } else {
        Get.snackbar(tr(LocaleKeys.alert), tr(LocaleKeys.offer_failed));
      }
    } catch (e) {
      Get.snackbar(tr(LocaleKeys.alert), e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
