import 'package:dotted_border/dotted_border.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';
import 'package:renvo/core/localization/strings.dart';
import 'package:renvo/core/services/state_management/state_management/widgets/obs_widget.dart';
import 'package:renvo/core/style/repo.dart';
import 'package:renvo/core/widgets/image.dart';
import 'package:renvo/core/widgets/svg_icon.dart';
import 'package:renvo/features/Profile/update_provider/widgets/steper/step_one/controller_step_one.dart';
import 'package:renvo/features/Profile/update_provider/widgets/steper/widgets/uploaded_photo.dart';
import 'package:renvo/gen/assets.gen.dart';

class UpdateStepOne extends StatelessWidget {
  const UpdateStepOne({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ControllerStepOne>();

    return ObsVariableBuilder(
      obs: controller.profile,
      builder: (context, profile) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: controller.formKeyStep1,
            child: ListView(
              shrinkWrap: true,
              children: [
                SizedBox(height: 12),
                Text(tr(LocaleKeys.Name),
                    style: Theme.of(context).textTheme.titleSmall),
                SizedBox(height: 12),
                TextFormField(
                  controller: controller.name,
                  decoration: InputDecoration(
                    prefixIcon: Padding(
                      padding: const EdgeInsets.only(left: 8, right: 8),
                      child: SvgIcon(
                        icon: Assets.icons.person,
                        size: 24,
                        color: StyleRepo.gray,
                      ),
                    ),
                    hintText: tr(LocaleKeys.User_name),
                  ),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return tr(LocaleKeys.This_field_is_required);
                    }
                    return null;
                  },
                ),
                SizedBox(height: 16),
                Text(tr(LocaleKeys.Phone_Number),
                    style: Theme.of(context).textTheme.titleSmall),
                SizedBox(height: 12),
                TextFormField(
                  controller: controller.phoneNumber,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    prefixIcon: Padding(
                      padding: const EdgeInsets.only(left: 8, right: 8),
                      child: SvgIcon(
                        icon: Assets.icons.call,
                        size: 24,
                        color: StyleRepo.gray,
                      ),
                    ),
                    hintText: tr(LocaleKeys.Ex),
                  ),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return tr(LocaleKeys.This_field_is_required);
                    }
                    if (!RegExp(r'^[0-9]+$').hasMatch(value))
                      return tr(LocaleKeys.only_numbers_allowed);

                    return null;
                  },
                ),
                SizedBox(height: 12),
                Text(tr(LocaleKeys.Description),
                    style: Theme.of(context).textTheme.titleSmall),
                const SizedBox(height: 5),
                DottedBorder(
                  color: StyleRepo.gray.withOpacity(0.4),
                  borderType: BorderType.RRect,
                  radius: const Radius.circular(12),
                  dashPattern: [6, 4],
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: TextFormField(
                      controller: controller.description,
                      maxLines: 5,
                      decoration: InputDecoration(
                          hintText: tr(LocaleKeys.Add_Description),
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          disabledBorder: InputBorder.none,
                          focusedErrorBorder: InputBorder.none,
                          errorBorder: InputBorder.none,
                          contentPadding: EdgeInsets.zero,
                          errorStyle: Theme.of(context)
                              .textTheme
                              .bodySmall!
                              .copyWith(color: StyleRepo.red)),
                      validator: (value) =>
                          value == null || value.trim().isEmpty
                              ? tr(LocaleKeys.This_field_is_required)
                              : null,
                    ),
                  ),
                ),
                SizedBox(height: 12),
                Text(tr(LocaleKeys.Old_Gallery),
                    style: Theme.of(context).textTheme.titleSmall),
                const SizedBox(height: 5),
                Container(
                  padding: const EdgeInsets.all(5),
                  width: double.infinity,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: controller.profile.value?.provider?.gallery
                              .asMap()
                              .entries
                              .map((entry) {
                            int index = entry.key;
                            var item = entry.value;

                            return Padding(
                              padding: const EdgeInsets.only(right: 13),
                              child: GestureDetector(
                                onTap: () {
                                  showDialog(
                                    context: context,
                                    builder: (_) => Dialog(
                                      backgroundColor: Colors.black,
                                      insetPadding: EdgeInsets.zero,
                                      child: PhotoViewGallery.builder(
                                        itemCount: controller.profile.value
                                                ?.provider?.gallery.length ??
                                            0,
                                        pageController: PageController(
                                          initialPage: index,
                                        ),
                                        builder: (context, i) {
                                          return PhotoViewGalleryPageOptions(
                                            imageProvider: NetworkImage(
                                              controller
                                                  .profile
                                                  .value!
                                                  .provider!
                                                  .gallery[i]
                                                  .originalUrl,
                                            ),
                                            heroAttributes:
                                                PhotoViewHeroAttributes(
                                              tag:
                                                  '${controller.profile.value!.provider!.gallery[i].originalUrl}$i',
                                            ),
                                          );
                                        },
                                        backgroundDecoration:
                                            const BoxDecoration(
                                          color: StyleRepo.black,
                                        ),
                                      ),
                                    ),
                                  );
                                },
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(20),
                                  child: AppImage(
                                    path: item.originalUrl,
                                    type: ImageType.CachedNetwork,
                                    fit: BoxFit.cover,
                                    width: 80,
                                    height: 80,
                                  ),
                                ),
                              ),
                            );
                          }).toList() ??
                          [],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(tr(LocaleKeys.Upload_Photos),
                    style: Theme.of(context).textTheme.titleSmall),
                const SizedBox(height: 5),
                FormField<bool>(
                  validator: (value) {
                    return controller.uploadedPhotos.length < 2
                        ? tr(LocaleKeys.You_must_select_at_least_two_photos)
                        : null;
                  },
                  builder: (field) => UpdatedPhotoField(field: field),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        );
      },
    );
  }
}
