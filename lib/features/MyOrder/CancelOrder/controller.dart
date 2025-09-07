// rating_controller.dart
import 'package:easy_localization/easy_localization.dart';
import 'package:get/get.dart';
import 'package:renvo/core/config/app_builder.dart';
import 'package:renvo/core/localization/strings.dart';
import 'package:renvo/core/services/rest_api/rest_api.dart';
import 'package:renvo/core/services/state_management/state_management/obs.dart';
import 'package:renvo/features/MyOrder/CancelOrder/Model/CancelReasonModel.dart';
import 'package:renvo/features/MyOrder/MyOrders/controller.dart';

class CancelController extends GetxController {
  ObsList<CancelReasonModel> ressons = ObsList([]);
  final appBuilder = Get.find<AppBuilder>();
  final MyOrderController = Get.find<MyOrderPageController>();
  var selectedReasonId = RxnInt();
  late final token;

  @override
  void onInit() {
    fetchCancelReasons();
    super.onInit();
  }

  @override
  void onClose() {
    super.onClose();
  }

  Future<void> fetchCancelReasons() async {
    ResponseModel response = await APIService.instance.request(
      Request(
          endPoint: EndPoints.CancelReason,
          fromJson: CancelReasonModel.fromJson,
          params: {
            "type":
                appBuilder.IsProvider.value == "true" ? "provider" : "customer"
          }),
    );

    if (response.success) {
      if (response.data != null) {
        ressons.value = response.data;
      }
    } else {
      ressons.error = response.errorType;
      Get.snackbar(tr(LocaleKeys.fail), response.message);
    }
  }

  CancelOrder(id, int? reasonId) async {
    token = appBuilder.token;

    ResponseModel response = await APIService.instance.request(
      Request(
        endPoint: appBuilder.IsProvider.value == "true"
            ? EndPoints.CancelOrderProvider
            : EndPoints.CancelOrderCustomer,
        method: RequestMethod.Post,
        body: {
          "order_id": id,
          "order_cancel_reason_id": reasonId,
          "absence": true
        },
        copyHeader: {
          'Accept': 'application/json',
          'Content-Type': 'application/json'
        },
      ),
    );

    if (response.success) {
      await MyOrderController.pagerControllerProccesing.refreshData();
      await MyOrderController.pagerControllerCanceld.refreshData();
      Get.snackbar(tr(LocaleKeys.Success), tr(LocaleKeys.canceled_reason));
    } else {
      Get.snackbar(tr(LocaleKeys.fail), response.message);
    }
  }
}
