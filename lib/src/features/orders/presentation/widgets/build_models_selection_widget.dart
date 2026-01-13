import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:tailoring/src/core/extensions/context_extensions.dart';
import 'package:tailoring/src/core/widgets/custom_icon_widget.dart';
import 'package:tailoring/src/core/widgets/divider_widget.dart';
import 'package:tailoring/src/features/sale/presentation/getX/sale_controller.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/model_category_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/model_entity.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/models/models_controller.dart';

class BuildModelsSelectionWidget extends StatelessWidget {
  BuildModelsSelectionWidget({super.key});
  final ModelsController __modelsCtrl = Get.find<ModelsController>();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CategorySelectionController>(
      builder: (ctrl) {
        return ListView.builder(
          // padding: const EdgeInsets.only(bottom: 80),
          itemCount: ctrl.currentPageCategories.length,
          itemBuilder: (_, index) {
            final category = ctrl.currentPageCategories[index];
            final models = __modelsCtrl.findByClothingTypeId(category.id ?? 0);

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                Row(
                  children: [
                    Text(
                      category.mcName,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(child: const DividerWidget()),
                    const SizedBox(width: 8),
                    CustomIconWidget(
                      icon: FontAwesomeIcons.layerGroup,

                      color: context.outlineColor,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: .95,
                  ),
                  itemCount: models.length,
                  itemBuilder:
                      (_, i) => BuildModelCardWidget(
                        category: category,
                        model: models[i],
                      ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class BuildModelCardWidget extends StatelessWidget {
  final ModelCategoryEntity category;
  final ModelEntity model;

  const BuildModelCardWidget({
    super.key,
    required this.category,
    required this.model,
  });

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CategorySelectionController>(
      builder: (ctrl) {
        final isSelected = ctrl.modelSelections[category.id] == model.id;

        return InkWell(
          onTap: () => ctrl.selectModel(category.id!, model.id!),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 6),
              ],
            ),
            child: Stack(
              children: [
                const Center(
                  child: Icon(
                    Icons.image_search_outlined,
                    size: 48,
                    color: Colors.grey,
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: CircleAvatar(
                    radius: 14,
                    backgroundColor:
                        isSelected ? Colors.green : Colors.transparent,
                    child:
                        isSelected
                            ? const Icon(
                              Icons.check,
                              color: Colors.white,
                              size: 16,
                            )
                            : const Icon(
                              Icons.help_outline,
                              size: 16,
                              color: Colors.grey,
                            ),
                  ),
                ),
                Positioned(
                  bottom: 8,
                  left: 8,
                  right: 8,
                  child: Text(
                    model.modelName,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
