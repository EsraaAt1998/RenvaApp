import 'dart:io';
import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:get/get.dart' hide MultipartFile, FormData;
import 'package:image_picker/image_picker.dart';
import 'package:renvo/core/localization/strings.dart';

class page2offerController extends GetxController {
  final RxList<File> uploadedPhotos = <File>[].obs;
  List<MultipartFile> galleryImages = [];
  final Rx<File?> selectedPhoto = Rx<File?>(null);

  Future<void> pickImages() async {
    final picker = ImagePicker();
    final pickedFiles = await picker.pickMultiImage();

    final totalImages = [
      ...uploadedPhotos,
      ...pickedFiles.map((x) => File(x.path))
    ];

    if (totalImages.length > 10) {
      uploadedPhotos.value = totalImages.sublist(0, 10);
      Get.snackbar(tr(LocaleKeys.alert),
          tr(LocaleKeys.You_can_select_up_to_photos_only));
    } else {
      uploadedPhotos.value = totalImages;
    }

    galleryImages.clear();
    for (var file in uploadedPhotos) {
      galleryImages.add(await MultipartFile.fromFile(file.path));
    }
  }

  void selectPhoto(File file) {
    selectedPhoto.value = file;
  }
}
