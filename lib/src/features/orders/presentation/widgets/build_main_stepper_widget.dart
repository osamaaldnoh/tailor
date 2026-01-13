import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tailoring/src/features/sale/presentation/getX/sale_controller.dart';

class BuildMainStepperWidget extends StatelessWidget {
  const BuildMainStepperWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CategorySelectionController>(
      builder: (ctrl) {
        return Row(
          children: List.generate(ctrl.steps.length, (index) {
            final isActive = index == ctrl.currentStepIndex;
            final isDone = index < ctrl.currentStepIndex;

            return Expanded(
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 12,
                    backgroundColor:
                        (isActive || isDone)
                            ? Colors.green
                            : Colors.grey.shade300,
                    child: Text(
                      '${index + 1}',
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                  if (index != ctrl.steps.length - 1)
                    Expanded(
                      child: Container(
                        height: 2,
                        color: isDone ? Colors.green : Colors.grey.shade300,
                      ),
                    ),
                ],
              ),
            );
          }),
        );
      },
    );
  }
}
