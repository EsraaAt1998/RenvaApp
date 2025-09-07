import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:renvo/core/services/state_management/state_management/widgets/obs_widget.dart';
import 'package:renvo/core/style/repo.dart';
import 'package:renvo/features/Profile/update_provider/widgets/steper/step_two/controller_step_two.dart';
import 'package:renvo/gen/assets.gen.dart';

class UpdateStepTwo extends StatelessWidget {
  const UpdateStepTwo({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ControllerStepTwo>();

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Form(
        key: controller.formKeyStep2,
        child: Column(
          children: [
            SizedBox(height: 80),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () => controller.fetch(),
                child: ObsListBuilder(
                  obs: controller.categories,
                  builder: (context, categories) {
                    return ListView.builder(
                      padding: const EdgeInsets.only(bottom: 52),
                      itemCount: categories.length,
                      itemBuilder: (context, index) {
                        final category = categories[index];
                        return Obx(() {
                          final isSelected = controller.selectedCategoryIds
                              .contains(category.id);

                          return GestureDetector(
                            onTap: () =>
                                controller.toggleSelection(category.id),
                            child: AnimatedContainer(
                              duration: Duration(milliseconds: 250),
                              margin: EdgeInsets.only(bottom: 16),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    StyleRepo.blue,
                                    StyleRepo.softblue, // أزرق سماوي فاتح
                                  ],
                                  stops: [0.4, 1.0],
                                  begin: Alignment.topLeft,
                                  end: Alignment.topRight,
                                ),
                                borderRadius: BorderRadius.circular(17),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  Assets.icons.linewhite
                                      .svg(color: StyleRepo.transparent),
                                  category.svg != null &&
                                          category.svg!.isNotEmpty
                                      ? SizedBox(
                                          width: 40,
                                          height: 40,
                                          child: SvgPicture.string(
                                            category.svg!,
                                            fit: BoxFit.contain,
                                            color: StyleRepo.softWhite,
                                          ))
                                      : const SizedBox(
                                          width: 40,
                                          height: 40,
                                        ),
                                  Text(
                                    category.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleSmall!
                                        .copyWith(color: StyleRepo.whiteSmoke),
                                  ),
                                  Checkbox(
                                    value: isSelected,
                                    onChanged: (_) =>
                                        controller.toggleSelection(category.id),
                                    checkColor: StyleRepo.indigo,
                                    activeColor: StyleRepo.white,
                                    shape: CircleBorder(),
                                  ),
                                ],
                              ),
                            ),
                          );
                        });
                      },
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
