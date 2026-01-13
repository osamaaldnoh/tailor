import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:tailoring/src/core/extensions/context_extensions.dart';
import 'package:tailoring/src/core/widgets/custom_icon_widget.dart';
import 'package:tailoring/src/core/widgets/divider_widget.dart';
import 'package:tailoring/src/features/sale/presentation/getX/sale_controller.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/items/item_controller.dart';

class BuildFabricSelectionWidget extends StatelessWidget {
  BuildFabricSelectionWidget({super.key});
  final ItemController _itemsCtrl = Get.find<ItemController>();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CategorySelectionController>(
      builder: (ctrl) {
        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 100),
            child: Column(
              children: [
                Row(
                  children: [
                    Text(
                      "الاقمشة",
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Expanded(child: DividerWidget()),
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
                  padding: EdgeInsets.zero,
                  physics: const NeverScrollableScrollPhysics(),

                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 16,
                    childAspectRatio: 1.2,
                  ),
                  itemCount: _itemsCtrl.fabrics.length,
                  itemBuilder: (_, index) {
                    final fabric = _itemsCtrl.fabrics[index];
                    final isSelected = ctrl.selectedFabric.value == fabric.name;

                    return InkWell(
                      onTap: () => ctrl.selectFabric(fabric.name),
                      child: Column(
                        children: [
                          // ===== الكرت العلوي الأزرق =====
                          Container(
                            height: 120,
                            decoration: BoxDecoration(
                              color: const Color(0xFF0A4C8B),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Stack(
                              children: [
                                // علامة الاستفهام
                                const Positioned(
                                  top: 8,
                                  left: 8,
                                  child: CircleAvatar(
                                    radius: 14,
                                    backgroundColor: Colors.white24,
                                    child: Text(
                                      '?',
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ),
                                ),

                                // التحديد (✔)
                                Positioned(
                                  bottom: 8,
                                  right: 8,
                                  child: CircleAvatar(
                                    radius: 16,
                                    backgroundColor:
                                        isSelected
                                            ? Colors.green
                                            : Colors.white24,
                                    child:
                                        isSelected
                                            ? const Icon(
                                              Icons.check,
                                              color: Colors.white,
                                              size: 18,
                                            )
                                            : const Text(
                                              'x1.0',
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 10,
                                              ),
                                            ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 8),

                          // ===== القيمة =====
                          Row(
                            children: [
                              // ===== الاسم =====
                              Expanded(
                                child: Text(
                                  fabric.name,
                                  style: const TextStyle(fontSize: 14),
                                ),
                              ),
                              // Text(
                              //   '${fabric['price']! as String} ر.س',
                              //   style: const TextStyle(
                              //     fontWeight: FontWeight.bold,
                              //   ),
                              // ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
                const SizedBox(height: 16),

                // /// ---------------------- اختيار اللون ----------------------
                // Row(
                //   children: [
                //     Text(
                //       "لون القماش",
                //       style: const TextStyle(
                //         fontSize: 16,
                //         fontWeight: FontWeight.w600,
                //       ),
                //     ),
                //     const SizedBox(width: 8),
                //     const Expanded(child: DividerWidget()),
                //     const SizedBox(width: 8),
                //     CustomIconWidget(
                //       icon: FontAwesomeIcons.layerGroup,
                //       color: context.outlineColor,
                //     ),
                //   ],
                // ),

                // const SizedBox(height: 16),

                // Wrap(
                //   spacing: 12,
                //   children: [
                //     _colorBox(Colors.white),
                //     _colorBox(Colors.grey.shade200),
                //     _colorBox(const Color(0xff57515B)),
                //     _colorBox(const Color(0xff4D5463)),
                //     _colorBox(const Color(0xff2E3A4B)),
                //     _colorBox(const Color(0xff334359)),
                //     _colorBox(const Color(0xff885F47)),
                //     _colorBox(Colors.black),
                //     _colorBox(const Color(0xff2F3E4C)),
                //   ],
                // ),
              ],
            ),
          ),
        );
      },
    );
  }
}
