import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tailoring/src/features/orders/presentation/getX/order_controller.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/sewing_options/sewing_options_controller.dart';

class AdditionalOptionsWidget extends StatelessWidget {
  AdditionalOptionsWidget({super.key});
  // final SewingOptionsController _optionsCtrl =
  //     Get.find<SewingOptionsController>();

  final OrderController _orderCtrl = Get.find<OrderController>();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SewingOptionsController>(
      builder: (ctrl) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: GridView.builder(
            itemCount: ctrl.sewingOptions.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 4.5,
              crossAxisSpacing: 12,
              mainAxisSpacing: 8,
            ),
            itemBuilder: (_, index) {
              final option = ctrl.sewingOptions[index];
              final checked =
                  _orderCtrl.additionalOptions[option.id.toString()] ?? false;

              return Row(
                children: [
                  Checkbox(
                    value: checked,
                    onChanged:
                        (v) => _orderCtrl.toggleAdditionalOption(
                          option.id.toString(),
                          v ?? false,
                        ),
                  ),
                  Expanded(
                    child: Text(
                      option.optionName,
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
