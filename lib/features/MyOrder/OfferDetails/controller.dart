import 'package:easy_localization/easy_localization.dart';
import 'package:get/get.dart';
import 'package:renvo/core/config/app_builder.dart';
import 'package:renvo/core/localization/strings.dart';
import 'package:renvo/core/routes/routes.dart';
import 'package:renvo/core/models/OrderCustProv.dart';
import 'package:renvo/features/MyOrder/MyOrders/controller.dart';

import '../../../core/services/rest_api/rest_api.dart';

class OfferDetailsPageController extends GetxController {
  late provider_offer offer;
  late bool isDelete;

  final AppBuilder appBuilder = Get.find();
  late final args;
  final myOrder = Get.find<MyOrderPageController>();
  @override
  void onInit() {
    args = Get.arguments as Map;
    offer = args['offer'] as provider_offer;
    isDelete = args['isDelete'] as bool;

    super.onInit();
  }

  @override
  void onClose() {
    super.onClose();
  }

  DeleteOffer(int id) async {
    ResponseModel response = await APIService.instance.request(
      Request(
        endPoint: EndPoints.DeleteOffer(id),
        method: RequestMethod.Delete,
      ),
    );
    if (response.success) {
      Get.until((route) => route.settings.name == Pages.home.value);
      myOrder.pagerControllerwaiting.refreshData();
      myOrder.pagerControllerProccesing.refreshData();

      Get.snackbar(tr(LocaleKeys.Success), tr(LocaleKeys.Offer_Deleted));
    } else {
      Get.snackbar(tr(LocaleKeys.Error), tr(LocaleKeys.Delete_Failed));
    }
  }

  DeclineOffer(int id) async {
    ResponseModel response = await APIService.instance.request(
      Request(
        endPoint: EndPoints.DeclineOffer,
        method: RequestMethod.Post,
        body: {
          "offer_id": id,
        },
      ),
    );
    if (response.success) {
      Get.until((route) => route.settings.name == Pages.home.value);
      await myOrder.pagerControllerwaiting.refreshData();

      Get.snackbar(tr(LocaleKeys.Success), tr(LocaleKeys.Offer_Declined));
    } else {
      Get.snackbar(tr(LocaleKeys.Error), tr(LocaleKeys.Decline_Failed));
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
      await myOrder.pagerControllerProccesing.refreshData();
      await myOrder.pagerControllerwaiting.refreshData();
      Get.snackbar(
        tr(LocaleKeys.Success),
        tr(LocaleKeys.OfferAccepted),
      );
    } else {
      Get.snackbar(
        tr(LocaleKeys.Error),
        tr(LocaleKeys.Accept_Failed),
      );
    }
  }
}
