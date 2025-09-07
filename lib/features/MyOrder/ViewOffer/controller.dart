import 'package:easy_localization/easy_localization.dart';
import 'package:get/get.dart';

import 'package:renvo/core/config/app_builder.dart';
import 'package:renvo/core/localization/strings.dart';
import 'package:renvo/core/routes/routes.dart';
import 'package:renvo/core/services/rest_api/api_service.dart';
import 'package:renvo/core/services/rest_api/constants/end_points.dart';
import 'package:renvo/core/services/rest_api/models/request.dart';
import 'package:renvo/core/services/rest_api/models/response_model.dart';
import 'package:renvo/core/services/state_management/state_management/obs.dart';

import 'package:renvo/core/models/OrderCustProv.dart';
import 'package:renvo/features/MyOrder/MyOrders/controller.dart';

class OrderOffersPageController extends GetxController {
  final AppBuilder appBuilder = Get.find();
  final myOrder = Get.find<MyOrderPageController>();
  late int orderId;
  var isLoading = false.obs;
  late bool isDelete;
  ObsList<provider_offer> offers = ObsList([]);

  @override
  void onInit() {
    final args = Get.arguments as Map;
    orderId = args['orderId'] as int;
    isDelete = args['isDelete'] as bool;

    fetchOrderOffers();
    super.onInit();
  }

  @override
  void onClose() {
    super.onClose();
  }

  Future<void> fetchOrderOffers() async {
    final token = appBuilder.token;

    isLoading.value = true;
    ResponseModel response = await APIService.instance.request(
      Request(
        endPoint: EndPoints.orderOffers(orderId),
        fromJson: provider_offer.fromJson,
        header: {
          "Authorization": "Bearer $token",
        },
      ),
    );
    isLoading.value = false;

    if (response.success) {
      if (response.data != null) offers.value = response.data;

      isLoading.value = false;
    } else {
      isLoading.value = false;
      offers.error = response.errorType;
      Get.snackbar(tr(LocaleKeys.Error), response.message);
    }
  }

  void AcceptOffer(int id) async {
    String? token = appBuilder.token;
    ResponseModel response = await APIService.instance.request(
      Request(
        endPoint: EndPoints.AcceptOffer,
        method: RequestMethod.Post,
        header: {
          "Authorization": "Bearer $token",
          'Accept': 'application/json',
          'Content-Type': 'application/json'
        },
        body: {
          "offer_id": id,
        },
      ),
    );

    if (response.success) {
      Get.until((route) => route.settings.name == Pages.home.value);
      myOrder.pagerControllerProccesing.refreshData();
      myOrder.pagerControllerwaiting.refreshData();
      Get.snackbar(
        tr(LocaleKeys.Success),
        tr(LocaleKeys.OfferAccepted),
      );
    } else {
      Get.snackbar(tr(LocaleKeys.fail), tr(LocaleKeys.Accept_Failed));
    }
  }
}
