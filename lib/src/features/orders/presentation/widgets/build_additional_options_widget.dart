import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tailoring/src/features/sale/presentation/getX/sale_controller.dart';

class BuildAdditionalOptionsWidget extends StatelessWidget {
  const BuildAdditionalOptionsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CategorySelectionController>(
      builder: (ctrl) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: GridView.builder(
            itemCount: ctrl.additionalOptionFields.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 4.5,
              crossAxisSpacing: 12,
              mainAxisSpacing: 8,
            ),
            itemBuilder: (_, index) {
              final option = ctrl.additionalOptionFields[index];
              final checked = ctrl.additionalOptions[option['key']] ?? false;

              return Row(
                children: [
                  Checkbox(
                    value: checked,
                    onChanged:
                        (v) => ctrl.toggleAdditionalOption(
                          option['key'],
                          v ?? false,
                        ),
                  ),
                  Expanded(
                    child: Text(
                      option['label'],
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              );
            },
          ),
        );
      },
    );
  }
}
