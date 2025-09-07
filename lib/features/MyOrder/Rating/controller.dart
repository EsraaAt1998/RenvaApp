import 'package:easy_localization/easy_localization.dart';
import 'package:get/get.dart';
import 'package:renvo/core/localization/strings.dart';
import '../../../core/services/rest_api/rest_api.dart';

class RatingController extends GetxController {
  var rating = 0.0.obs;
  var comment = ''.obs;

  void setRating(double value) {
    rating.value = value;
  }

  void setComment(String value) {
    comment.value = value;
  }

  RateOrder(int id) async {
    ResponseModel response = await APIService.instance.request(
      Request(
        endPoint: EndPoints.ReviewProvider,
        method: RequestMethod.Post,
        body: {
          "order_id": id,
          "rate": rating.value.toInt(),
          "review": comment.value,
        },
      ),
    );
    if (response.success) {
      Get.back();
      Get.snackbar(tr(LocaleKeys.Success), tr(LocaleKeys.ReviewSent));
    } else {
      Get.back();
      Get.snackbar(tr(LocaleKeys.Error), tr(LocaleKeys.ReviewFailed));
    }
  }
}
