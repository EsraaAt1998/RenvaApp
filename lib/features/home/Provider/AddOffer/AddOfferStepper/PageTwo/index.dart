import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renvo/core/localization/strings.dart';
import 'package:renvo/core/routes/routes.dart';
import 'package:renvo/core/style/repo.dart';
import 'package:renvo/core/widgets/image.dart';
import 'package:renvo/features/home/Provider/AddOffer/AddOfferStepper/PageTwo/controller.dart';
import 'package:renvo/gen/assets.gen.dart';

class Page2offerPage extends StatelessWidget {
  const Page2offerPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(page2offerController());

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Positioned(
            top: 0,
            right: 0,
            left: 0,
            child: Obx(() {
              return Container(
                height: MediaQuery.of(context).size.height * .5,
                width: double.infinity,
                child: controller.selectedPhoto.value != null
                    ? AppImage(
                        path: controller.selectedPhoto.value!.path,
                        type: ImageType.File,
                      )
                    : AppImage(
                        path: Assets.icons.room.path,
                        type: ImageType.Asset,
                      ),
              );
            }),
          ),
          Positioned(
            top: MediaQuery.of(context).size.height * .45,
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(35),
                  color: StyleRepo.white),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tr(LocaleKeys.Add_Photo),
                  ),
                  const SizedBox(height: 10),
                  Obx(() => SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: List.generate(
                              controller.uploadedPhotos.length, (index) {
                            if (index < controller.uploadedPhotos.length) {
                              final imageFile =
                                  controller.uploadedPhotos[index];

                              return Padding(
                                padding: const EdgeInsets.only(right: 8.0),
                                child: InkWell(
                                  onTap: () =>
                                      controller.selectPhoto(imageFile),
                                  child: Stack(
                                    alignment: Alignment.topRight,
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(12),
                                        child: AppImage(
                                          path: imageFile.path,
                                          type: ImageType.File,
                                          width: 80,
                                          height: 85,
                                        ),
                                      ),
                                      Positioned(
                                        top: 27,
                                        right: 27,
                                        bottom: 27,
                                        left: 27,
                                        child: InkWell(
                                          onTap: () {
                                            controller.uploadedPhotos
                                                .remove(imageFile);
                                            if (controller.selectedPhoto.value
                                                    ?.path ==
                                                imageFile.path) {
                                              controller.selectedPhoto.value =
                                                  null;
                                            }
                                          },
                                          child: Container(
                                            child: Assets.icons.delete.svg(
                                              color: StyleRepo.white,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            } else {
                              return Padding(
                                padding: const EdgeInsets.only(right: 8.0),
                                child: Container(
                                  width: 80,
                                  height: 85,
                                  decoration: BoxDecoration(
                                    color: StyleRepo.gray,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                              );
                            }
                          }),
                        ),
                      )),
                  const SizedBox(height: 12),
                  InkWell(
                    onTap: controller.pickImages,
                    child: Row(
                      children: [
                        Icon(Icons.photo_library_outlined,
                            color: StyleRepo.blue),
                        const SizedBox(width: 8),
                        Text(tr(LocaleKeys.Select_From_Gallery),
                            style: TextStyle(color: StyleRepo.blue)),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 60,
                  ),
                  Center(
                    child: InkWell(
                      onTap: controller.pickImages,
                      child: Container(
                        height: 60,
                        width: 60,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: StyleRepo.blue,
                        ),
                        padding: EdgeInsets.all(12),
                        child: Assets.icons.photoCamera.svg(),
                      ),
                    ),
                  ),
                  Spacer(),
                  ElevatedButton(
                    onPressed: () {
                      Get.toNamed(Pages.addOffer3page.value);
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(double.infinity, 50),
                    ),
                    child: Text(tr(LocaleKeys.continue1)),
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
