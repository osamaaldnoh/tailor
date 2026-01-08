// ⚠️ نفس imports — بدون تغيير
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:path/path.dart';
import 'package:tailoring/src/core/extensions/context_extensions.dart';
import 'package:tailoring/src/core/widgets/custom_icon_widget.dart';
import 'package:tailoring/src/core/widgets/custom_text.dart';
import 'package:tailoring/src/core/widgets/divider_widget.dart';
import 'package:tailoring/src/features/sale/presentation/getX/sale_controller.dart';
import 'package:tailoring/src/features/sale/presentation/pages/customer_measurement_view.dart';
import 'package:tailoring/src/features/sale/presentation/widgets/category_selection_appBar_widget.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/model_category_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/model_entity.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/models/models_controller.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/models_categories/models_categories_controller.dart';

class CategorySelectionPage extends StatelessWidget {
  CategorySelectionPage({super.key});

  final modelsCtrl = Get.find<ModelsController>();
  final categoriesCtrl = Get.find<ModelCategoriesController>();
  final selectionCtrl = Get.put(CategorySelectionController());

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadInitialData();
    });

    return Scaffold(
      extendBody: true,

      // ================= APP BAR =================
      appBar: categorySelectionAppBar(
        titleWidget: GetBuilder<CategorySelectionController>(
          builder:
              (ctrl) => CustomTextWidget(
                text: ctrl.getStepTitle(ctrl.currentStep),
                style: const TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w600,
                ),
              ),
        ),
      ),

      //  AppBar(
      //   elevation: 0,
      //   backgroundColor: Colors.white,
      //   centerTitle: true,
      //   title: GetBuilder<CategorySelectionController>(
      //     builder:
      //         (ctrl) => Text(
      //           ctrl.getStepTitle(ctrl.currentStep),
      //           style: const TextStyle(
      //             color: Colors.black,
      //             fontWeight: FontWeight.w600,
      //           ),
      //         ),
      //   ),
      //   actions: const [
      //     Icon(Icons.arrow_forward_ios, color: Colors.black, size: 18),
      //     SizedBox(width: 12),
      //   ],
      // ),
      body: GetBuilder<CategorySelectionController>(
        builder: (ctrl) {
          if (ctrl.isLoading || categoriesCtrl.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                SizedBox(height: 16),
                _buildMainStepper(),
                SizedBox(height: 16),
                Expanded(child: _buildStepContent(ctrl, context)),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: _buildActionButton(context),
      // floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
      // floatingActionButton: Obx(
      //   () =>
      //       selectionCtrl.selectedFabric.value.isNotEmpty
      //           ? _buildActionButton(context)
      //           : SizedBox.shrink(),
      // ),
    );
  }

  // ================= STEPPER (صحيح كما هو) =================
  Widget _buildMainStepper() {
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

  // ================= CONTENT SWITCH =================
  Widget _buildStepContent(
    CategorySelectionController ctrl,
    BuildContext context,
  ) {
    switch (ctrl.currentStep) {
      case SelectionStep.fabricSelection:
        return _buildFabricSelection(context); // 🔥 معدل
      case SelectionStep.modelSelection:
        return _buildModelSelection(context);
      case SelectionStep.customerMeasurements:
        return MeasurementsScreen();
      case SelectionStep.additionalOptions:
        return _buildAdditionalOptions();
      case SelectionStep.orderInfo:
        return _buildOrderInfo();
      case SelectionStep.orderConfirmation:
        return _buildOrderConfirmation();
    }
  }

  Widget _buildFabricSelection(BuildContext context) {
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
                  itemCount: ctrl.fabrics.length,
                  itemBuilder: (_, index) {
                    final fabric = ctrl.fabrics[index];
                    final isSelected =
                        ctrl.selectedFabric.value == fabric['value'];

                    return InkWell(
                      onTap:
                          () => ctrl.selectFabric(fabric['value']! as String),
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
                                  fabric['name']! as String,
                                  style: const TextStyle(fontSize: 14),
                                ),
                              ),
                              Text(
                                '${fabric['price']! as String} ر.س',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
                const SizedBox(height: 16),

                /// ---------------------- اختيار اللون ----------------------
                Row(
                  children: [
                    Text(
                      "لون القماش",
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

                Wrap(
                  spacing: 12,
                  children: [
                    _colorBox(Colors.white),
                    _colorBox(Colors.grey.shade200),
                    _colorBox(const Color(0xff57515B)),
                    _colorBox(const Color(0xff4D5463)),
                    _colorBox(const Color(0xff2E3A4B)),
                    _colorBox(const Color(0xff334359)),
                    _colorBox(const Color(0xff885F47)),
                    _colorBox(Colors.black),
                    _colorBox(const Color(0xff2F3E4C)),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  //=========================== لون القماش ============================
  Widget _colorBox(Color c) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: c,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade400),
      ),
    );
  }

  // // ================= STEP 1 – FABRIC (تصميم الثاني + منطق الأول) =================
  // Widget _buildFabricSelection(BuildContext context) {
  //   return GetBuilder<CategorySelectionController>(
  //     builder: (ctrl) {
  //       return Column(
  //         children: [
  //           Row(
  //             children: [
  //               Text(
  //                 "الاقمشة",
  //                 style: const TextStyle(
  //                   fontSize: 16,
  //                   fontWeight: FontWeight.w600,
  //                 ),
  //               ),
  //               const SizedBox(width: 8),
  //               Expanded(child: const DividerWidget()),
  //               const SizedBox(width: 8),
  //               CustomIconWidget(
  //                 icon: FontAwesomeIcons.layerGroup,
  //                 color: context.lightIconColors,
  //               ),
  //             ],
  //           ),
  //           const SizedBox(height: 16),
  //           Expanded(
  //             child: GridView.builder(
  //               // padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
  //               gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
  //                 crossAxisCount: 2, // مثل التصميم الثاني (كروتين في الصف)
  //                 crossAxisSpacing: 10,
  //                 mainAxisSpacing: 10,
  //                 childAspectRatio: 1,
  //               ),
  //               shrinkWrap: true,
  //               itemCount: ctrl.fabrics.length,
  //               itemBuilder: (_, index) {
  //                 final fabric = ctrl.fabrics[index];
  //                 final isSelected =
  //                     ctrl.selectedFabric.value == fabric['value'];
  //                 return InkWell(
  //                   onTap: () => ctrl.selectFabric(fabric['value']),
  //                   child: Column(
  //                     children: [
  //                       // ===== الكرت العلوي الأزرق =====
  //                       Container(
  //                         height: 120,
  //                         decoration: BoxDecoration(
  //                           color: const Color(0xFF0A4C8B),
  //                           borderRadius: BorderRadius.circular(16),
  //                         ),
  //                         child: Stack(
  //                           children: [
  //                             // علامة الاستفهام
  //                             const Positioned(
  //                               top: 8,
  //                               left: 8,
  //                               child: CircleAvatar(
  //                                 radius: 14,
  //                                 backgroundColor: Colors.white24,
  //                                 child: Text(
  //                                   '?',
  //                                   style: TextStyle(color: Colors.white),
  //                                 ),
  //                               ),
  //                             ),
  //                             // التحديد (✔)
  //                             Positioned(
  //                               bottom: 8,
  //                               right: 8,
  //                               child: CircleAvatar(
  //                                 radius: 16,
  //                                 backgroundColor:
  //                                     isSelected
  //                                         ? Colors.green
  //                                         : Colors.white24,
  //                                 child:
  //                                     isSelected
  //                                         ? const Icon(
  //                                           Icons.check,
  //                                           color: Colors.white,
  //                                           size: 18,
  //                                         )
  //                                         : const Text(
  //                                           'x1.0',
  //                                           style: TextStyle(
  //                                             color: Colors.white,
  //                                             fontSize: 10,
  //                                           ),
  //                                         ),
  //                               ),
  //                             ),
  //                           ],
  //                         ),
  //                       ),
  //                       const SizedBox(height: 8),
  //                       // ===== القيمة =====
  //                       Row(
  //                         children: [
  //                           // ===== الاسم =====
  //                           Expanded(child: Text(fabric['name'])),
  //                           Text(
  //                             fabric['price']?.toString() ?? '0.0',
  //                             style: const TextStyle(
  //                               fontWeight: FontWeight.bold,
  //                             ),
  //                           ),
  //                         ],
  //                       ),
  //                       // // ===== الوحدة =====
  //                       // Container(
  //                       //   margin: const EdgeInsets.only(top: 4),
  //                       //   padding: const EdgeInsets.symmetric(
  //                       //     horizontal: 12,
  //                       //     vertical: 4,
  //                       //   ),
  //                       //   decoration: BoxDecoration(
  //                       //     color: Colors.white,
  //                       //     borderRadius: BorderRadius.circular(12),
  //                       //   ),
  //                       //   child: Text(
  //                       //     fabric['unit'] ?? '',
  //                       //     style: const TextStyle(fontSize: 12),
  //                       //   ),
  //                       // ),
  //                     ],
  //                   ),
  //                 );
  //               },
  //             ),
  //           ),
  //         ],
  //       );
  //     },
  //   );
  // }

  // ================= STEP 2 – MODELS (صحيح كما هو) =================
  Widget _buildModelSelection(BuildContext context) {
    return GetBuilder<CategorySelectionController>(
      builder: (ctrl) {
        return ListView.builder(
          // padding: const EdgeInsets.only(bottom: 80),
          itemCount: ctrl.currentPageCategories.length,
          itemBuilder: (_, index) {
            final category = ctrl.currentPageCategories[index];
            final models = modelsCtrl.findByClothingTypeId(category.id ?? 0);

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
                  itemBuilder: (_, i) => _buildModelCard(category, models[i]),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget _buildModelCard(ModelCategoryEntity category, ModelEntity model) {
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

  // ================= BUTTON =================
  Widget _buildActionButton(BuildContext context) {
    return GetBuilder<CategorySelectionController>(
      builder: (ctrl) {
        return ctrl.selectedFabric.isNotEmpty
            ? Padding(
              padding: const EdgeInsets.only(bottom: 20, left: 16, right: 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child:
                            ctrl.currentStep.index > 0
                                ? Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    CustomIconButtonWidget(
                                      onPressed: () {
                                        ctrl.goToPreviousStep();
                                      },
                                    ),
                                  ],
                                )
                                : SizedBox.shrink(),
                      ),

                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            if (ctrl.currentStep ==
                                SelectionStep.orderConfirmation) {
                              _submitOrder(ctrl);
                            } else {
                              ctrl.goToNextStep();
                            }
                          },
                          icon: Icon(
                            Icons.arrow_back,
                            color: context.onPrimary,
                          ),
                          label: Text(
                            ctrl.currentStep == SelectionStep.orderConfirmation
                                ? 'تأكيد الطلب'
                                : 'المتابعة',
                          ),
                          style: ElevatedButton.styleFrom(
                            // backgroundColor: const Color(0xFF2F4F4F),
                            // padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            )
            : SizedBox.shrink();
      },
    );
  }

  // ================= DATA =================
  Future<void> _loadInitialData() async {
    if (categoriesCtrl.modelCategories.isEmpty) {
      await categoriesCtrl.fetchModelCategories();
    }
    if (modelsCtrl.models.isEmpty) {
      await modelsCtrl.fetchModels();
    }
    if (selectionCtrl.allCategories.isEmpty) {
      await selectionCtrl.initialize(categoriesCtrl.modelCategories);
    }
  }

  Future<void> _submitOrder(CategorySelectionController ctrl) async {
    await ctrl.submitOrder();
  }

  Widget _buildCustomerMeasurements() {
    return GetBuilder<CategorySelectionController>(
      builder: (ctrl) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              /// صورة القياس
              Expanded(
                flex: 5,
                child: Image.asset(
                  'assets/images/thobe2.png', // نفس صورة التصميم
                  fit: BoxFit.contain,
                ),
              ),

              const SizedBox(width: 16),

              /// الحقول
              Expanded(
                flex: 5,
                child: ListView.builder(
                  itemCount: ctrl.measurementFields.length,
                  itemBuilder: (context, index) {
                    final field = ctrl.measurementFields[index];

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text('${index + 1}. ${field['label']}'),
                          const SizedBox(height: 4),
                          TextField(
                            keyboardType: TextInputType.number,
                            onChanged:
                                (v) => ctrl.updateMeasurement(field['key'], v),
                            decoration: const InputDecoration(
                              hintText: '00',
                              isDense: true,
                              border: UnderlineInputBorder(),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMeasurementField(
    Map<String, dynamic> field,
    CategorySelectionController ctrl,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        initialValue: ctrl.measurements[field['key']] ?? '',
        decoration: InputDecoration(
          labelText: '${field['label']}${field['required'] ? ' *' : ''}',
          prefixIcon: const Icon(Icons.straighten),
          suffixText: field['unit'],
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          errorText:
              field['required'] == true &&
                      (ctrl.measurements[field['key']]?.isEmpty ?? true)
                  ? 'هذا الحقل مطلوب'
                  : null,
        ),
        keyboardType: TextInputType.number,
        onChanged: (text) {
          ctrl.updateMeasurement(field['key'], text);
        },
      ),
    );
  }

  Widget _buildAdditionalOptions() {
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

  Widget _buildAdditionalOption(
    Map<String, dynamic> option,
    CategorySelectionController ctrl,
  ) {
    final isSelected = ctrl.additionalOptions[option['key']] ?? false;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Checkbox(
          value: isSelected,
          onChanged: (value) {
            ctrl.toggleAdditionalOption(option['key'], value ?? false);
          },
        ),
        title: Text(option['label']),
        subtitle: Text('+${option['price']} ر.س'),
        trailing: Text(
          '${option['price']} ر.س',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: isSelected ? Colors.green : Colors.grey,
          ),
        ),
        tileColor: isSelected ? Colors.green.withOpacity(0.1) : null,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide(
            color: isSelected ? Colors.green : Colors.grey.shade300,
          ),
        ),
      ),
    );
  }

  Widget _buildOrderInfo() {
    return GetBuilder<CategorySelectionController>(
      builder: (ctrl) {
        // البحث عن القماش المحدد
        final fabric = ctrl.fabrics.firstWhere(
          (f) => f['value'] == ctrl.selectedFabric.value,
          orElse: () => ctrl.fabrics.first,
        );

        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'معلومات الطلب',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              // عرض القماش المحدد
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    children: [
                      Container(
                        height: 100,
                        decoration: BoxDecoration(
                          color: const Color(0xFF0A4C8B),
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            fabric['name']! as String,
                            style: const TextStyle(fontSize: 16),
                          ),
                          Text(
                            '${fabric['price']} ر.س',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          fabric['unit']! as String,
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // حقول معلومات الطلب
              const Text(
                'معلومات العميل',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 16),

              // حقول إدخال البيانات
              ...ctrl.orderInfoFields.map((field) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: TextFormField(
                    decoration: InputDecoration(
                      labelText: field['label']! as String,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onChanged: (value) {
                      ctrl.updateOrderInfo(field['key']! as String, value);
                    },
                  ),
                );
              }).toList(),
            ],
          ),
        );
      },
    );
  }

  Widget _buildOrderInfoField(
    Map<String, dynamic> field,
    CategorySelectionController ctrl,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        onChanged: (v) => ctrl.updateOrderInfo(field['key'], v),
        decoration: InputDecoration(
          hintText: field['label'],
          border: const UnderlineInputBorder(),
        ),
      ),
    );
  }

  // ========== الخطوة 6: تأكيد الطلب ==========
  Widget _buildOrderConfirmation() {
    return GetBuilder<CategorySelectionController>(
      builder: (ctrl) {
        // الخيارات الإضافية
        final selectedOptions =
            ctrl.additionalOptionFields
                .where(
                  (option) => ctrl.additionalOptions[option['key']] == true,
                )
                .toList();
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'تأكيد الطلب',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'راجع معلومات الطلب قبل التأكيد النهائي',
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 24),

              // ملخص الطلب
              Card(
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'ملخص الطلب',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                      const SizedBox(height: 16),

                      // القماش
                      _buildSummaryItem('القماش', ctrl.selectedFabric.value),

                      // الموديلات
                      _buildSummaryItem(
                        'عدد الموديلات',
                        '${ctrl.modelSelections.length} موديل',
                      ),

                      // القياسات
                      _buildSummaryItem(
                        'عدد القياسات',
                        '${ctrl.measurements.length} قياس',
                      ),

                      _buildSummaryItem(
                        'الخيارات الإضافية',
                        selectedOptions.isNotEmpty
                            ? selectedOptions.map((o) => o['label']).join(', ')
                            : 'لا توجد',
                      ),

                      // معلومات العميل
                      _buildSummaryItem(
                        'اسم العميل',
                        ctrl.orderInfo['customer_name'] ?? '',
                      ),
                      _buildSummaryItem(
                        'رقم الهاتف',
                        ctrl.orderInfo['customer_phone'] ?? '',
                      ),
                      _buildSummaryItem(
                        'تاريخ التسليم',
                        ctrl.orderInfo['delivery_date'] ?? '',
                      ),
                      _buildSummaryItem(
                        'طريقة الدفع',
                        ctrl.orderInfo['payment_method'] ?? '',
                      ),

                      const Divider(),

                      // السعر الإجمالي
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'السعر الإجمالي:',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            '${ctrl.totalPrice} ر.س',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // شروط وسياسات
              Card(
                color: Colors.grey.shade50,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'الشروط والسياسات:',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text('• مدة التسليم: 7-10 أيام عمل'),
                      const Text('• يمكن تعديل القياسات قبل البدء في التنفيذ'),
                      const Text('• لا يمكن إرجاع القطع بعد البدء في التنفيذ'),
                      const Text('• الدفع نقداً أو ببطاقة الائتمان'),
                      const SizedBox(height: 16),

                      CheckboxListTile(
                        title: const Text(
                          'أوافق على الشروط والسياسات المذكورة',
                        ),
                        value: ctrl.additionalOptions['agree_terms'] ?? false,
                        onChanged: (value) {
                          ctrl.toggleAdditionalOption(
                            'agree_terms',
                            value ?? false,
                          );
                        },
                        controlAffinity: ListTileControlAffinity.leading,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSummaryItem(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(title, style: const TextStyle(color: Colors.grey)),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:tailoring/src/core/widgets/app_bars/custom_app_bar.dart';
// import 'package:tailoring/src/features/sale/presentation/getX/sale_controller.dart';
// import 'package:tailoring/src/features/tailoring_core/domain/entities/model_category_entity.dart';
// import 'package:tailoring/src/features/tailoring_core/domain/entities/model_entity.dart';
// import 'package:tailoring/src/features/tailoring_core/presentation/getX/models/models_controller.dart';
// import 'package:tailoring/src/features/tailoring_core/presentation/getX/models_categories/models_categories_controller.dart';

// class CategorySelectionPage extends StatelessWidget {
//   CategorySelectionPage({super.key});

//   final modelsCtrl = Get.find<ModelsController>();
//   final categoriesCtrl = Get.find<ModelCategoriesController>();
//   final selectionCtrl = Get.put(CategorySelectionController());

//   @override
//   Widget build(BuildContext context) {
//     // عند فتح الصفحة لأول مرة، تحميل البيانات
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       _loadInitialData();
//     });

//     return Scaffold(
//       appBar: customAppBarWidget(title: 'مقاس جديد'),
//       body: GetBuilder<CategorySelectionController>(
//         builder: (ctrl) {
//           if (categoriesCtrl.isLoading ||
//               categoriesCtrl.modelCategories.isEmpty) {
//             return const Scaffold(
//               body: Center(child: CircularProgressIndicator()),
//             );
//           }

//           // // إذا لم تكن هناك بيانات
//           // if (categoriesCtrl.modelCategories.isEmpty) {
//           //   return _buildEmptyState();
//           // }

//           return _buildMainContent();
//         },
//       ),
//       floatingActionButton: _buildActionButtons(),
//     );
//   }

//   Future<void> _loadInitialData() async {
//     // تحميل البيانات إذا لم تكن محملة
//     if (categoriesCtrl.modelCategories.isEmpty) {
//       await categoriesCtrl.fetchModelCategories();
//     }

//     if (modelsCtrl.models.isEmpty) {
//       await modelsCtrl.fetchModels();
//     }

//     // تهيئة الـ SelectionController بالبيانات
//     if (selectionCtrl.allCategories.isEmpty &&
//         categoriesCtrl.modelCategories.isNotEmpty) {
//       await selectionCtrl.initialize(categoriesCtrl.modelCategories);
//     }
//   }

//   Widget _buildEmptyState() {
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           const Icon(Icons.category, size: 80, color: Colors.grey),
//           const SizedBox(height: 16),
//           const Text(
//             'لا توجد تصنيفات متاحة',
//             style: TextStyle(fontSize: 18, color: Colors.grey),
//           ),
//           const SizedBox(height: 8),
//           ElevatedButton(
//             onPressed: () {
//               categoriesCtrl.fetchModelCategories();
//               modelsCtrl.fetchModels();
//             },
//             child: const Text('إعادة تحميل'),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildMainContent() {
//     return GetBuilder<ModelCategoriesController>(
//       builder: (categoriesCtrl) {
//         // تحديث الـ SelectionController إذا تغيرت البيانات
//         if (selectionCtrl.allCategories.length !=
//             categoriesCtrl.modelCategories.length) {
//           WidgetsBinding.instance.addPostFrameCallback((_) {
//             selectionCtrl.refreshData(categoriesCtrl.modelCategories);
//           });
//         }

//         return Column(
//           children: [_buildStepper(), Expanded(child: _buildCategoriesList())],
//         );
//       },
//     );
//   }

//   Widget _buildStepper() {
//     return GetBuilder<CategorySelectionController>(
//       builder: (ctrl) {
//         if (ctrl.totalSteps == 0) return const SizedBox();

//         return Padding(
//           padding: const EdgeInsets.symmetric(vertical: 16),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: List.generate(ctrl.totalSteps, (i) {
//               final stepNumber = i + 1;
//               final isActive = stepNumber == ctrl.currentStep;

//               return InkWell(
//                 onTap: () => ctrl.goToStep(stepNumber),
//                 child: Row(
//                   children: [
//                     Container(
//                       width: 36,
//                       height: 36,
//                       decoration: BoxDecoration(
//                         color: isActive ? Colors.green : Colors.grey.shade300,
//                         shape: BoxShape.circle,
//                       ),
//                       child: Center(
//                         child: Text(
//                           '$stepNumber',
//                           style: TextStyle(
//                             fontSize: 16,
//                             color: isActive ? Colors.white : Colors.black,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ),
//                     ),
//                     if (i != ctrl.totalSteps - 1)
//                       Container(
//                         width: 32,
//                         height: 2,
//                         color: Colors.grey.shade300,
//                       ),
//                   ],
//                 ),
//               );
//             }),
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildCategoriesList() {
//     return GetBuilder<CategorySelectionController>(
//       builder: (ctrl) {
//         final currentCategories = ctrl.currentStepCategories;

//         if (currentCategories.isEmpty) {
//           return const Center(child: Text('لا توجد تصنيفات في هذه الخطوة'));
//         }

//         return ListView.builder(
//           padding: const EdgeInsets.only(bottom: 100),
//           itemCount: currentCategories.length,
//           itemBuilder: (context, index) {
//             final category = currentCategories[index];
//             final models = modelsCtrl.findByClothingTypeId(category.id ?? 0);

//             return _buildCategorySection(category, models);
//           },
//         );
//       },
//     );
//   }

//   Widget _buildCategorySection(
//     ModelCategoryEntity category,
//     List<ModelEntity> models,
//   ) {
//     return GetBuilder<CategorySelectionController>(
//       builder: (ctrl) {
//         return Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // عنوان التصنيف
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//               child: Row(
//                 children: [
//                   const Icon(Icons.category, size: 20, color: Colors.blue),
//                   const SizedBox(width: 8),
//                   Expanded(
//                     child: Text(
//                       category.mcName,
//                       style: const TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                   // مؤشر التحديد
//                   if (category.id != null &&
//                       ctrl.selections.containsKey(category.id!))
//                     const Icon(
//                       Icons.check_circle,
//                       color: Colors.green,
//                       size: 20,
//                     ),
//                 ],
//               ),
//             ),

//             // الموديلات
//             SizedBox(
//               height: 160,
//               child:
//                   models.isEmpty
//                       ? _buildNoModelsMessage()
//                       : ListView.separated(
//                         scrollDirection: Axis.horizontal,
//                         padding: const EdgeInsets.symmetric(horizontal: 12),
//                         itemCount: models.length,
//                         separatorBuilder: (_, __) => const SizedBox(width: 12),
//                         itemBuilder: (context, index) {
//                           final model = models[index];
//                           return _buildModelCard(category, model);
//                         },
//                       ),
//             ),
//             const SizedBox(height: 16),
//           ],
//         );
//       },
//     );
//   }

//   Widget _buildNoModelsMessage() {
//     return Center(
//       child: Container(
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           color: Colors.grey.shade100,
//           borderRadius: BorderRadius.circular(8),
//         ),
//         child: const Text(
//           'لا توجد موديلات متاحة',
//           style: TextStyle(color: Colors.grey),
//         ),
//       ),
//     );
//   }

//   Widget _buildModelCard(ModelCategoryEntity category, ModelEntity model) {
//     return GetBuilder<CategorySelectionController>(
//       builder: (ctrl) {
//         final isSelected =
//             category.id != null &&
//             model.id != null &&
//             ctrl.selections[category.id!] == model.id;

//         return InkWell(
//           onTap: () {
//             if (category.id != null && model.id != null) {
//               ctrl.selectModel(category.id!, model.id!);
//             }
//           },
//           child: Container(
//             width: 140,
//             margin: const EdgeInsets.symmetric(vertical: 8),
//             decoration: BoxDecoration(
//               color: isSelected ? Colors.green.withOpacity(0.1) : Colors.white,
//               borderRadius: BorderRadius.circular(12),
//               border: Border.all(
//                 color: isSelected ? Colors.green : Colors.grey.shade300,
//                 width: isSelected ? 2 : 1,
//               ),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.grey.withOpacity(0.1),
//                   blurRadius: 4,
//                   offset: const Offset(0, 2),
//                 ),
//               ],
//             ),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 // أيقونة الموديل
//                 Container(
//                   width: 50,
//                   height: 50,
//                   decoration: BoxDecoration(
//                     color: isSelected ? Colors.green : Colors.blue.shade100,
//                     shape: BoxShape.circle,
//                   ),
//                   child: Icon(
//                     Icons.design_services,
//                     color: isSelected ? Colors.white : Colors.blue,
//                     size: 24,
//                   ),
//                 ),
//                 const SizedBox(height: 8),

//                 // اسم الموديل
//                 Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 8),
//                   child: Text(
//                     model.modelName,
//                     textAlign: TextAlign.center,
//                     maxLines: 2,
//                     overflow: TextOverflow.ellipsis,
//                     style: TextStyle(
//                       fontSize: 13,
//                       fontWeight: FontWeight.w500,
//                       color: isSelected ? Colors.green : Colors.black87,
//                     ),
//                   ),
//                 ),

//                 // // السعر (إذا وجد)
//                 // if (model.modelPrice != null && model.modelPrice! > 0)
//                 //   Padding(
//                 //     padding: const EdgeInsets.only(top: 4),
//                 //     child: Text(
//                 //       '${model.modelPrice} ر.س',
//                 //       style: TextStyle(
//                 //         fontSize: 11,
//                 //         color: isSelected ? Colors.green : Colors.grey.shade700,
//                 //       ),
//                 //     ),
//                 //   ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildActionButtons() {
//     return Obx(() {
//       final isLastStep = selectionCtrl.currentStep == selectionCtrl.totalSteps;
//       final canProceed = selectionCtrl.isCurrentStepCompleted;

//       if (!canProceed) return const SizedBox.shrink();

//       return Container(
//         margin: const EdgeInsets.only(bottom: 16),
//         // width: MediaQuery.of(context).size.width * 0.9,
//         child: Row(
//           children: [
//             if (selectionCtrl.currentStep > 1)
//               Expanded(
//                 child: ElevatedButton(
//                   onPressed: () {
//                     selectionCtrl.goToPreviousStep();
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.grey.shade300,
//                     foregroundColor: Colors.black,
//                     padding: const EdgeInsets.symmetric(vertical: 16),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                   child: const Text(
//                     'السابق',
//                     style: TextStyle(fontWeight: FontWeight.bold),
//                   ),
//                 ),
//               ),
//             if (selectionCtrl.currentStep > 1) const SizedBox(width: 12),
//             Expanded(
//               child: ElevatedButton(
//                 onPressed: () {
//                   if (!isLastStep) {
//                     selectionCtrl.goToNextStep();
//                   } else {
//                     // ();
//                   }
//                 },
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.green,
//                   foregroundColor: Colors.white,
//                   padding: const EdgeInsets.symmetric(vertical: 16),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   elevation: 4,
//                 ),
//                 child: Text(
//                   isLastStep ? 'إنهاء' : 'التالي',
//                   style: const TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       );
//     });
//   }
// }

// // // features/tailoring_core/presentation/pages/category_selection_page.dart
// // import 'package:flutter/material.dart';
// // import 'package:get/get.dart';
// // import 'package:tailoring/src/core/extensions/context_extensions.dart';
// // import 'package:tailoring/src/core/widgets/app_bars/custom_app_bar.dart';
// // import 'package:tailoring/src/core/widgets/media/custom_image.dart';
// // import 'package:tailoring/src/features/sale/presentation/getX/sale_controller.dart';
// // import 'package:tailoring/src/features/tailoring_core/domain/entities/model_category_entity.dart';
// // import 'package:tailoring/src/features/tailoring_core/domain/entities/model_entity.dart';
// // import 'package:tailoring/src/features/tailoring_core/presentation/getX/models/models_controller.dart';
// // import 'package:tailoring/src/features/tailoring_core/presentation/getX/models_categories/models_categories_controller.dart';

// // class CategorySelectionPage extends StatefulWidget {
// //   const CategorySelectionPage({super.key});

// //   @override
// //   State<CategorySelectionPage> createState() => _CategorySelectionPageState();
// // }

// // class _CategorySelectionPageState extends State<CategorySelectionPage> {
// //   late final ModelCategoriesController categoriesCtrl;
// //   late final ModelsController modelsCtrl;
// //   late final CategorySelectionController selectionCtrl;

// //   @override
// //   void initState() {
// //     super.initState();
// //     categoriesCtrl = Get.find<ModelCategoriesController>();
// //     modelsCtrl = Get.find<ModelsController>();
// //     selectionCtrl = Get.put(CategorySelectionController());

// //     // تحميل البيانات
// //     _loadData();
// //   }

// //   Future<void> _loadData() async {
// //     if (categoriesCtrl.modelCategories.isEmpty) {
// //       await categoriesCtrl.fetchModelCategories();
// //     }

// //     if (modelsCtrl.models.isEmpty) {
// //       await modelsCtrl.fetchModels();
// //     }

// //     // تقسيم التصنيفات إلى خطوات
// //     _initializeSteps();
// //   }

// //   void _initializeSteps() {
// //     if (categoriesCtrl.modelCategories.isNotEmpty) {
// //       final steps = _splitCategoriesToSteps(categoriesCtrl.modelCategories);
// //       selectionCtrl.setSteps(steps);
// //     }
// //   }

// //   List<List<ModelCategoryEntity>> _splitCategoriesToSteps(
// //     List<ModelCategoryEntity> categories,
// //   ) {
// //     final List<List<ModelCategoryEntity>> steps = [];
// //     final int itemsPerStep = 6; // 6 تصنيفات في كل خطوة

// //     for (int i = 0; i < categories.length; i += itemsPerStep) {
// //       final end = i + itemsPerStep;
// //       steps.add(
// //         categories.sublist(
// //           i,
// //           end > categories.length ? categories.length : end,
// //         ),
// //       );
// //     }

// //     return steps;
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return GetBuilder<ModelCategoriesController>(
// //       builder: (categoriesCtrl) {
// //         if (categoriesCtrl.isLoading ||
// //             categoriesCtrl.modelCategories.isEmpty) {
// //           return const Scaffold(
// //             body: Center(child: CircularProgressIndicator()),
// //           );
// //         }

// //         return Scaffold(
// //           appBar: customAppBarWidget(
// //             title: 'مقاس جديد - الخطوة ${selectionCtrl.currentStep.value}',
// //           ),
// //           body: Column(
// //             children: [
// //               // Stepper
// //               _buildStepper(),

// //               // المحتوى الحالي
// //               _buildCurrentStepContent(),
// //             ],
// //           ),
// //           floatingActionButtonLocation:
// //               FloatingActionButtonLocation.centerFloat,
// //           floatingActionButton: _buildActionButtons(),
// //         );
// //       },
// //     );
// //   }

// //   Widget _buildStepper() {
// //     return Obx(() {
// //       return Padding(
// //         padding: const EdgeInsets.symmetric(vertical: 16),
// //         child: Row(
// //           mainAxisAlignment: MainAxisAlignment.center,
// //           children: List.generate(selectionCtrl.totalSteps.value, (i) {
// //             final stepNumber = i + 1;
// //             final isActive = stepNumber == selectionCtrl.currentStep.value;
// //             final isCompleted = stepNumber < selectionCtrl.currentStep.value;

// //             return InkWell(
// //               // onTap: () => selectionCtrl.goToStep(stepNumber),
// //               child: Row(
// //                 children: [
// //                   Container(
// //                     width: 32,
// //                     height: 32,
// //                     decoration: BoxDecoration(
// //                       color:
// //                           isCompleted
// //                               ? Colors.green
// //                               : isActive
// //                               ? Colors.green
// //                               : Colors.grey.shade300,
// //                       shape: BoxShape.circle,
// //                     ),
// //                     child: Center(
// //                       child:
// //                           isCompleted
// //                               ? const Icon(
// //                                 Icons.check,
// //                                 size: 18,
// //                                 color: Colors.white,
// //                               )
// //                               : Text(
// //                                 '$stepNumber',
// //                                 style: TextStyle(
// //                                   fontSize: 14,
// //                                   color: isActive ? Colors.white : Colors.black,
// //                                   fontWeight: FontWeight.bold,
// //                                 ),
// //                               ),
// //                     ),
// //                   ),
// //                   if (i != selectionCtrl.totalSteps.value - 1)
// //                     Container(
// //                       width: 40,
// //                       height: 2,
// //                       color: isCompleted ? Colors.green : Colors.grey.shade300,
// //                     ),
// //                 ],
// //               ),
// //             );
// //           }),
// //         ),
// //       );
// //     });
// //   }

// //   Widget _buildCurrentStepContent() {
// //     return Expanded(
// //       child: Obx(() {
// //         if (selectionCtrl.totalSteps.value == 0) {
// //           return const Center(child: Text('لا توجد تصنيفات'));
// //         }

// //         final currentCategories = selectionCtrl.currentStepCategories;
// //         if (currentCategories.isEmpty) {
// //           return const Center(child: Text('لا توجد تصنيفات في هذه الخطوة'));
// //         }

// //         return ListView.builder(
// //           padding: const EdgeInsets.only(bottom: 100),
// //           itemCount: currentCategories.length,
// //           itemBuilder: (context, index) {
// //             final category = currentCategories[index];
// //             final models = modelsCtrl.findByClothingTypeId(category.id ?? 0);

// //             if (models.isEmpty) {
// //               return _buildEmptyCategorySection(category);
// //             }

// //             return _buildCategorySection(category, models);
// //           },
// //         );
// //       }),
// //     );
// //   }

// //   Widget _buildCategorySection(
// //     ModelCategoryEntity category,
// //     List<ModelEntity> models,
// //   ) {
// //     return Column(
// //       crossAxisAlignment: CrossAxisAlignment.start,
// //       children: [
// //         // عنوان القسم
// //         Padding(
// //           padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
// //           child: Row(
// //             children: [
// //               Icon(Icons.category, size: 20, color: Colors.blue.shade700),
// //               const SizedBox(width: 8),
// //               Expanded(
// //                 child: Text(
// //                   category.mcName,
// //                   style: const TextStyle(
// //                     fontSize: 16,
// //                     fontWeight: FontWeight.bold,
// //                   ),
// //                 ),
// //               ),
// //               if (category.id != null)
// //                 Obx(() {
// //                   final isSelected =
// //                       selectionCtrl.selections[category.id] != null;
// //                   return Icon(
// //                     isSelected
// //                         ? Icons.check_circle
// //                         : Icons.radio_button_unchecked,
// //                     color: isSelected ? Colors.green : Colors.grey,
// //                     size: 20,
// //                   );
// //                 }),
// //             ],
// //           ),
// //         ),

// //         // قائمة الموديلات
// //         SizedBox(
// //           height: 160,
// //           child: ListView.separated(
// //             scrollDirection: Axis.horizontal,
// //             padding: const EdgeInsets.symmetric(horizontal: 12),
// //             itemCount: models.length,
// //             separatorBuilder: (_, __) => const SizedBox(width: 12),
// //             itemBuilder: (context, index) {
// //               final model = models[index];
// //               return _buildModelCard(category, model);
// //             },
// //           ),
// //         ),

// //         const SizedBox(height: 16),
// //       ],
// //     );
// //   }

// //   Widget _buildModelCard(ModelCategoryEntity category, ModelEntity model) {
// //     return Obx(() {
// //       final isSelected =
// //           category.id != null &&
// //           selectionCtrl.selections[category.id] == model.id;

// //       return InkWell(
// //         onTap: () {
// //           if (category.id != null && model.id != null) {
// //             selectionCtrl.selectModel(category.id!, model.id!);
// //           }
// //         },
// //         child: Container(
// //           width: 140,
// //           decoration: BoxDecoration(
// //             // color: isSelected ? Colors.green.withOpacity(0.1) : Colors.white,
// //             borderRadius: BorderRadius.circular(16),
// //             border: Border.all(
// //               color: isSelected ? context.iconColors : context.lightIconColors,
// //               width: isSelected ? 2 : 1,
// //             ),

// //             // boxShadow:
// //             //     isSelected
// //             //         ? [
// //             //           BoxShadow(
// //             //             color: Colors.green.withOpacity(0.2),
// //             //             blurRadius: 8,
// //             //             offset: const Offset(0, 4),
// //             //           ),
// //             //         ]
// //             //         : [
// //             //           BoxShadow(
// //             //             color: Colors.grey.withOpacity(0.1),
// //             //             blurRadius: 4,
// //             //             offset: const Offset(0, 2),
// //             //           ),
// //             //         ],
// //           ),
// //           child: Column(
// //             mainAxisAlignment: MainAxisAlignment.center,
// //             children: [
// //               SizedBox(height: 8),
// //               model.modelProfile != null
// //                   ? Expanded(
// //                     child: CustomImage(
// //                       // width: 70,
// //                       // height: 70,

// //                       // width: double.infinity,
// //                       // height: double.infinity,
// //                       imageMemory: model.modelProfile,
// //                     ),
// //                   )
// //                   : Container(
// //                     width: 60,
// //                     height: 60,
// //                     decoration: BoxDecoration(
// //                       color: isSelected ? Colors.green : Colors.blue.shade100,
// //                       shape: BoxShape.circle,
// //                     ),
// //                     child: Icon(
// //                       Icons.design_services,
// //                       color: isSelected ? Colors.white : Colors.blue,
// //                       size: 30,
// //                     ),
// //                   ),
// //               const SizedBox(height: 12),
// //               Padding(
// //                 padding: const EdgeInsets.symmetric(horizontal: 8),
// //                 child: Text(
// //                   model.modelName,
// //                   textAlign: TextAlign.center,
// //                   maxLines: 2,
// //                   overflow: TextOverflow.ellipsis,
// //                   style: TextStyle(
// //                     fontSize: 14,
// //                     fontWeight: FontWeight.bold,
// //                     color: isSelected ? Colors.green : Colors.black,
// //                   ),
// //                 ),
// //               ),
// //               // if (model.modelPrice != null && model.modelPrice! > 0)
// //               //   Padding(
// //               //     padding: const EdgeInsets.only(top: 6),
// //               //     child: Text(
// //               //       '${model.modelPrice} ر.س',
// //               //       style: TextStyle(
// //               //         fontSize: 12,
// //               //         color: isSelected ? Colors.green : Colors.grey.shade700,
// //               //       ),
// //               //     ),
// //               //   ),
// //             ],
// //           ),
// //         ),
// //       );
// //     });
// //   }

// //   Widget _buildEmptyCategorySection(ModelCategoryEntity category) {
// //     return Padding(
// //       padding: const EdgeInsets.all(16),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           Row(
// //             children: [
// //               Icon(Icons.category, size: 20, color: Colors.grey),
// //               const SizedBox(width: 8),
// //               Text(
// //                 category.mcName,
// //                 style: TextStyle(
// //                   fontSize: 16,
// //                   fontWeight: FontWeight.bold,
// //                   color: Colors.grey,
// //                 ),
// //               ),
// //             ],
// //           ),
// //           const SizedBox(height: 12),
// //           Container(
// //             padding: const EdgeInsets.all(16),
// //             decoration: BoxDecoration(
// //               color: Colors.grey.shade100,
// //               borderRadius: BorderRadius.circular(12),
// //             ),
// //             child: const Center(
// //               child: Text(
// //                 'لا توجد موديلات متاحة في هذا التصنيف',
// //                 style: TextStyle(color: Colors.grey),
// //               ),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   Widget _buildActionButtons() {
// //     return Obx(() {
// //       final isLastStep =
// //           selectionCtrl.currentStep.value == selectionCtrl.totalSteps.value;
// //       final canProceed = selectionCtrl.isCurrentStepCompleted;

// //       if (!canProceed) return const SizedBox.shrink();

// //       return Container(
// //         margin: const EdgeInsets.only(bottom: 16),
// //         width: MediaQuery.of(context).size.width * 0.9,
// //         child: Row(
// //           children: [
// //             if (selectionCtrl.currentStep.value > 1)
// //               Expanded(
// //                 child: ElevatedButton(
// //                   onPressed: () {
// //                     selectionCtrl.goToPreviousStep();
// //                   },
// //                   style: ElevatedButton.styleFrom(
// //                     backgroundColor: Colors.grey.shade300,
// //                     foregroundColor: Colors.black,
// //                     padding: const EdgeInsets.symmetric(vertical: 16),
// //                     shape: RoundedRectangleBorder(
// //                       borderRadius: BorderRadius.circular(12),
// //                     ),
// //                   ),
// //                   child: const Text(
// //                     'السابق',
// //                     style: TextStyle(fontWeight: FontWeight.bold),
// //                   ),
// //                 ),
// //               ),
// //             if (selectionCtrl.currentStep.value > 1) const SizedBox(width: 12),
// //             Expanded(
// //               child: ElevatedButton(
// //                 onPressed: () {
// //                   if (!isLastStep) {
// //                     selectionCtrl.goToNextStep();
// //                   } else {
// //                     _completeSelection();
// //                   }
// //                 },
// //                 style: ElevatedButton.styleFrom(
// //                   backgroundColor: Colors.green,
// //                   foregroundColor: Colors.white,
// //                   padding: const EdgeInsets.symmetric(vertical: 16),
// //                   shape: RoundedRectangleBorder(
// //                     borderRadius: BorderRadius.circular(12),
// //                   ),
// //                   elevation: 4,
// //                 ),
// //                 child: Text(
// //                   isLastStep ? 'إنهاء' : 'التالي',
// //                   style: const TextStyle(
// //                     fontSize: 16,
// //                     fontWeight: FontWeight.bold,
// //                   ),
// //                 ),
// //               ),
// //             ),
// //           ],
// //         ),
// //       );
// //     });
// //   }

// //   void _completeSelection() {
// //     final selections = selectionCtrl.getSelectionsSummary();

// //     // هنا يمكنك حفظ التحديدات أو الانتقال للخطوة التالية
// //     print('التحديدات النهائية: $selections');

// //     // عرض ملخص
// //     Get.dialog(
// //       AlertDialog(
// //         title: const Text('تم التحديد بنجاح'),
// //         content: SingleChildScrollView(
// //           child: Column(
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             mainAxisSize: MainAxisSize.min,
// //             children: [
// //               for (final entry in selections.entries)
// //                 ListTile(
// //                   leading: const Icon(Icons.check_circle, color: Colors.green),
// //                   title: Text('التصنيف ${entry.key}'),
// //                   subtitle: Text('الموديل ${entry.value}'),
// //                 ),
// //             ],
// //           ),
// //         ),
// //         actions: [
// //           TextButton(onPressed: () => Get.back(), child: const Text('إلغاء')),
// //           ElevatedButton(
// //             onPressed: () {
// //               Get.back();
// //               // هنا يمكنك الانتقال للخطوة التالية
// //               Get.snackbar(
// //                 'نجاح',
// //                 'تم حفظ التحديدات بنجاح',
// //                 backgroundColor: Colors.green,
// //                 colorText: Colors.white,
// //               );
// //             },
// //             child: const Text('متابعة'),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // // import 'package:flutter/material.dart';
// // // import 'package:get/get.dart';
// // // import 'package:tailoring/src/core/widgets/app_bars/custom_app_bar.dart';
// // // import 'package:tailoring/src/features/sale/presentation/getX/sale_controller.dart';
// // // import 'package:tailoring/src/features/tailoring_core/domain/entities/model_category_entity.dart';
// // // import 'package:tailoring/src/features/tailoring_core/domain/entities/model_entity.dart';
// // // import 'package:tailoring/src/features/tailoring_core/presentation/getX/models/models_controller.dart';
// // // import 'package:tailoring/src/features/tailoring_core/presentation/getX/models_categories/models_categories_controller.dart';

// // // class CategorySelectionPage extends StatelessWidget {
// // //   final int step;
// // //   CategorySelectionPage({super.key, required this.step});

// // //   final modelsCtrl = Get.find<ModelsController>();

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return GetBuilder<ModelCategoriesController>(
// // //       builder: (categoriesCtrl) {
// // //         // ⛔ أثناء التحميل
// // //         if (categoriesCtrl.isLoading ||
// // //             categoriesCtrl.modelCategories.isEmpty) {
// // //           return const Scaffold(
// // //             body: Center(child: CircularProgressIndicator()),
// // //           );
// // //         }

// // //         final steps = categoriesCtrl.splitCategoriesToSteps(
// // //           categoriesCtrl.modelCategories,
// // //         );

// // //         final stepIndex = step - 1;

// // //         if (stepIndex < 0 || stepIndex >= steps.length) {
// // //           return const Scaffold(
// // //             body: Center(child: Text('لا توجد خطوات متاحة')),
// // //           );
// // //         }

// // //         final stepCategories = steps[stepIndex];

// // //         final stepCtrl = Get.put(
// // //           CategorySelectionController(stepIndex: stepIndex),
// // //           tag: 'step-$step',
// // //         );

// // //         stepCtrl.setCategories(stepCategories);

// // //         return Scaffold(
// // //           appBar: customAppBarWidget(title: 'مقاس جديد'),
// // //           body: GetBuilder<CategorySelectionController>(
// // //             tag: 'step-$step',
// // //             builder: (_) {
// // //               return Column(
// // //                 children: [
// // //                   stepper(step, steps.length),

// // //                   Expanded(
// // //                     child: ListView.builder(
// // //                       padding: const EdgeInsets.only(bottom: 100),
// // //                       itemCount: stepCategories.length,
// // //                       itemBuilder: (context, index) {
// // //                         final category = stepCategories[index];
// // //                         final models = modelsCtrl.findByClothingTypeId(
// // //                           category.id ?? 0,
// // //                         );

// // //                         return CategorySection(
// // //                           category: category,
// // //                           models: models,
// // //                           selectedModelId: stepCtrl.selections[category.id],
// // //                           onSelect: (modelId) {
// // //                             stepCtrl.selectModel(category.id ?? 0, modelId);
// // //                           },
// // //                         );
// // //                       },
// // //                     ),
// // //                   ),
// // //                 ],
// // //               );
// // //             },
// // //           ),
// // //           floatingActionButtonLocation:
// // //               FloatingActionButtonLocation.centerFloat,
// // //           floatingActionButton: GetBuilder<CategorySelectionController>(
// // //             tag: 'step-$step',
// // //             builder: (_) {
// // //               return stepCtrl.isStepCompleted
// // //                   ? NextButton(step: step)
// // //                   : const SizedBox.shrink();
// // //             },
// // //           ),
// // //         );
// // //       },
// // //     );
// // //   }
// // // }

// // // class CategorySection extends StatelessWidget {
// // //   final ModelCategoryEntity category;
// // //   final List<ModelEntity> models;
// // //   final int? selectedModelId;
// // //   final ValueChanged<int> onSelect;

// // //   const CategorySection({
// // //     super.key,
// // //     required this.category,
// // //     required this.models,
// // //     required this.selectedModelId,
// // //     required this.onSelect,
// // //   });

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Column(
// // //       crossAxisAlignment: CrossAxisAlignment.start,
// // //       children: [
// // //         Padding(
// // //           padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
// // //           child: Row(
// // //             children: [
// // //               const Icon(Icons.grid_view, size: 18),
// // //               const SizedBox(width: 8),
// // //               Text(
// // //                 category.mcName,
// // //                 style: const TextStyle(
// // //                   fontSize: 16,
// // //                   fontWeight: FontWeight.bold,
// // //                 ),
// // //               ),
// // //             ],
// // //           ),
// // //         ),
// // //         SizedBox(
// // //           height: 160,
// // //           child: ListView.separated(
// // //             scrollDirection: Axis.horizontal,
// // //             padding: const EdgeInsets.symmetric(horizontal: 12),
// // //             itemCount: models.length,
// // //             separatorBuilder: (_, __) => const SizedBox(width: 12),
// // //             itemBuilder: (context, index) {
// // //               final model = models[index];
// // //               final isSelected = model.id == selectedModelId;

// // //               return InkWell(
// // //                 onTap: () => onSelect(model.id ?? 0),
// // //                 child: Container(
// // //                   width: 130,
// // //                   decoration: BoxDecoration(
// // //                     color: isSelected ? Colors.green : Colors.white,
// // //                     borderRadius: BorderRadius.circular(16),
// // //                     border: Border.all(
// // //                       color: isSelected ? Colors.green : Colors.grey.shade300,
// // //                       width: isSelected ? 3 : 1,
// // //                     ),
// // //                   ),
// // //                   child: Center(
// // //                     child: Text(
// // //                       model.modelName,
// // //                       textAlign: TextAlign.center,
// // //                       style: TextStyle(
// // //                         fontWeight: FontWeight.bold,
// // //                         color: isSelected ? Colors.white : Colors.black,
// // //                       ),
// // //                     ),
// // //                   ),
// // //                 ),
// // //               );
// // //             },
// // //           ),
// // //         ),
// // //         const SizedBox(height: 8),
// // //       ],
// // //     );
// // //   }
// // // }

// // // class NextButton extends StatelessWidget {
// // //   final int step;
// // //   const NextButton({super.key, required this.step});

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return TextButton(
// // //       onPressed: () {
// // //         Get.to(() => CategorySelectionPage(step: step + 1));
// // //       },
// // //       style: TextButton.styleFrom(
// // //         backgroundColor: Colors.green,
// // //         foregroundColor: Colors.white,
// // //         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
// // //       ),
// // //       child: const Padding(
// // //         padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
// // //         child: Text(
// // //           'التالي',
// // //           style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
// // //         ),
// // //       ),
// // //     );
// // //   }
// // // }

// // // Widget stepper(int currentStep, int totalSteps) {
// // //   return Padding(
// // //     padding: const EdgeInsets.symmetric(vertical: 16),
// // //     child: Row(
// // //       mainAxisAlignment: MainAxisAlignment.center,
// // //       children: List.generate(totalSteps, (i) {
// // //         final stepNumber = totalSteps - i;
// // //         final isActive = stepNumber == currentStep;

// // //         return InkWell(
// // //           onTap: () {
// // //             if (stepNumber <= totalSteps) {
// // //               Get.to(() => CategorySelectionPage(step: stepNumber));
// // //             }
// // //           },
// // //           child: Row(
// // //             children: [
// // //               CircleAvatar(
// // //                 radius: 12,
// // //                 backgroundColor: isActive ? Colors.green : Colors.grey.shade300,
// // //                 child: Text(
// // //                   '$stepNumber',
// // //                   style: TextStyle(
// // //                     fontSize: 12,
// // //                     color: isActive ? Colors.white : Colors.black,
// // //                   ),
// // //                 ),
// // //               ),
// // //               if (i != totalSteps - 1)
// // //                 Container(width: 24, height: 2, color: Colors.grey.shade300),
// // //             ],
// // //           ),
// // //         );
// // //       }),
// // //     ),
// // //   );
// // // }

// // // // import 'package:flutter/material.dart';
// // // // import 'package:get/get.dart';
// // // // import 'package:tailoring/src/core/widgets/app_bars/custom_app_bar.dart';

// // // // class CategorySelectionPage extends StatefulWidget {
// // // //   const CategorySelectionPage({super.key});

// // // //   @override
// // // //   State<CategorySelectionPage> createState() => _CategorySelectionPageState();
// // // // }

// // // // class _CategorySelectionPageState extends State<CategorySelectionPage> {
// // // //   // حالة لتتبع التحديدات - الآن نقوم بتخزين القيم الفعلية بدلاً من true/false فقط
// // // //   Map<String, String?> selections = {
// // // //     'fabric': null,
// // // //     'model': null,
// // // //     'neck': null,
// // // //     'sleeve': null,
// // // //   };

// // // //   // دالة للتحقق مما إذا تم تحديد كل شيء
// // // //   bool get allSelected => selections.values.every((value) => value != null);

// // // //   // دالة لتحديد قيمة معينة
// // // //   void selectItem(String category, String? value) {
// // // //     setState(() {
// // // //       selections[category] = value;
// // // //     });
// // // //   }

// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     return Scaffold(
// // // //       extendBody: true,
// // // //       appBar: customAppBarWidget(title: 'مقاس جديد'),
// // // //       body: Column(
// // // //         children: [
// // // //           _stepper(),
// // // //           Expanded(
// // // //             child: SingleChildScrollView(
// // // //               child: Column(
// // // //                 children: [
// // // //                   _sectionTitle('الأقمشة'),
// // // //                   _fabricRow(),
// // // //                   _sectionTitle('موديلات الثوب'),
// // // //                   _modelRow(),
// // // //                   _sectionTitle('موديلات الرقبة'),
// // // //                   _neckRow(),
// // // //                   _sectionTitle('موديلات الأكمام'),
// // // //                   _sleeveRow(),
// // // //                   const SizedBox(height: 80),
// // // //                 ],
// // // //               ),
// // // //             ),
// // // //           ),

// // // //           // زر الانتقال الذي يظهر فقط عند تحديد كل شيء
// // // //         ],
// // // //       ),
// // // //       floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
// // // //       floatingActionButton: allSelected ? _nextButton() : null,
// // // //     );
// // // //   }

// // // //   // ---------------- زر الانتقال ----------------
// // // //   Widget _nextButton() {
// // // //     return TextButton(
// // // //       onPressed: () {
// // // //         // الانتقال إلى الخطوة الثانية
// // // //         Get.to(() => StepPage(step: 2));
// // // //       },
// // // //       style: TextButton.styleFrom(
// // // //         backgroundColor: Colors.green,
// // // //         foregroundColor: Colors.white,
// // // //         // minimumSize: const Size(double.infinity, 56),
// // // //         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
// // // //       ),
// // // //       child: Text(
// // // //         'التالي',
// // // //         style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
// // // //       ),
// // // //     );
// // // //   }

// // // //   // ---------------- STEPPER ----------------
// // // //   Widget _stepper() {
// // // //     return Padding(
// // // //       padding: const EdgeInsets.symmetric(vertical: 16),
// // // //       child: Row(
// // // //         mainAxisAlignment: MainAxisAlignment.center,
// // // //         children: List.generate(6, (i) {
// // // //           final step = 6 - i;
// // // //           final active = step == 1;
// // // //           return InkWell(
// // // //             onTap: () => Get.to(() => StepPage(step: step)),
// // // //             child: Row(
// // // //               children: [
// // // //                 CircleAvatar(
// // // //                   radius: 12,
// // // //                   backgroundColor: active ? Colors.green : Colors.grey.shade300,
// // // //                   child: Text(
// // // //                     '$step',
// // // //                     style: TextStyle(
// // // //                       fontSize: 12,
// // // //                       color: active ? Colors.white : Colors.black,
// // // //                     ),
// // // //                   ),
// // // //                 ),
// // // //                 if (i != 5)
// // // //                   Container(width: 24, height: 2, color: Colors.grey.shade300),
// // // //               ],
// // // //             ),
// // // //           );
// // // //         }),
// // // //       ),
// // // //     );
// // // //   }

// // // //   // ---------------- SECTIONS ----------------
// // // //   Widget _sectionTitle(String title) {
// // // //     return Padding(
// // // //       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
// // // //       child: Row(
// // // //         children: [
// // // //           const Icon(Icons.grid_view, size: 18),
// // // //           const SizedBox(width: 8),
// // // //           Text(
// // // //             title,
// // // //             style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
// // // //           ),
// // // //         ],
// // // //       ),
// // // //     );
// // // //   }

// // // //   Widget _fabricRow() {
// // // //     return Padding(
// // // //       padding: const EdgeInsets.symmetric(horizontal: 12),
// // // //       child: Row(
// // // //         children: [
// // // //           _fabricCard('المينا', '0.0', 'متر', value: 'المينا'),
// // // //           const SizedBox(width: 12),
// // // //           _fabricCard('محلي', '500.0', 'ثوب كبير', value: 'محلي'),
// // // //         ],
// // // //       ),
// // // //     );
// // // //   }

// // // //   Widget _fabricCard(
// // // //     String title,
// // // //     String price,
// // // //     String unit, {
// // // //     required String value,
// // // //   }) {
// // // //     bool isSelected = selections['fabric'] == value;

// // // //     return Expanded(
// // // //       child: InkWell(
// // // //         onTap: () {
// // // //           selectItem('fabric', value);
// // // //         },
// // // //         child: Column(
// // // //           children: [
// // // //             Container(
// // // //               height: 120,
// // // //               decoration: BoxDecoration(
// // // //                 color: isSelected ? Colors.green : const Color(0xFF0A4C8B),
// // // //                 borderRadius: BorderRadius.circular(16),
// // // //                 border:
// // // //                     isSelected
// // // //                         ? Border.all(color: Colors.green, width: 3)
// // // //                         : null,
// // // //               ),
// // // //               child:
// // // //                   isSelected
// // // //                       ? const Center(
// // // //                         child: CircleAvatar(
// // // //                           radius: 22,
// // // //                           backgroundColor: Colors.white,
// // // //                           child: Icon(Icons.check, color: Colors.green),
// // // //                         ),
// // // //                       )
// // // //                       : null,
// // // //             ),
// // // //             const SizedBox(height: 8),
// // // //             Text(price, style: const TextStyle(fontWeight: FontWeight.bold)),
// // // //             Text(title),
// // // //             Container(
// // // //               margin: const EdgeInsets.only(top: 4),
// // // //               padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
// // // //               decoration: BoxDecoration(
// // // //                 color: Colors.white,
// // // //                 borderRadius: BorderRadius.circular(12),
// // // //               ),
// // // //               child: Text(unit, style: const TextStyle(fontSize: 12)),
// // // //             ),
// // // //           ],
// // // //         ),
// // // //       ),
// // // //     );
// // // //   }

// // // //   Widget _modelRow() {
// // // //     final models = [
// // // //       ('الثوب الكويتي', 'الكويتي'),
// // // //       ('الثوب السعودي', 'السعودي'),
// // // //       ('الثوب الإماراتي', 'الإماراتي'),
// // // //     ];

// // // //     return Padding(
// // // //       padding: const EdgeInsets.symmetric(horizontal: 12),
// // // //       child: Row(
// // // //         children:
// // // //             models.map((model) {
// // // //               return Expanded(
// // // //                 child: InkWell(
// // // //                   onTap: () {
// // // //                     selectItem('model', model.$2);
// // // //                   },
// // // //                   child: Column(
// // // //                     children: [
// // // //                       Container(
// // // //                         height: 120,
// // // //                         margin: const EdgeInsets.symmetric(horizontal: 6),
// // // //                         decoration: BoxDecoration(
// // // //                           color:
// // // //                               selections['model'] == model.$2
// // // //                                   ? Colors.green
// // // //                                   : Colors.white,
// // // //                           borderRadius: BorderRadius.circular(16),
// // // //                           border:
// // // //                               selections['model'] == model.$2
// // // //                                   ? Border.all(color: Colors.green, width: 3)
// // // //                                   : null,
// // // //                         ),
// // // //                         child:
// // // //                             selections['model'] == model.$2
// // // //                                 ? const Center(
// // // //                                   child: CircleAvatar(
// // // //                                     radius: 22,
// // // //                                     backgroundColor: Colors.white,
// // // //                                     child: Icon(
// // // //                                       Icons.check,
// // // //                                       color: Colors.green,
// // // //                                     ),
// // // //                                   ),
// // // //                                 )
// // // //                                 : null,
// // // //                       ),
// // // //                       const SizedBox(height: 6),
// // // //                       Text(model.$1),
// // // //                     ],
// // // //                   ),
// // // //                 ),
// // // //               );
// // // //             }).toList(),
// // // //       ),
// // // //     );
// // // //   }

// // // //   Widget _neckRow() {
// // // //     final necks = [('سبعة', 'سبعة'), ('دائرية', 'دائرية'), ('عادية', 'عادية')];

// // // //     return Padding(
// // // //       padding: const EdgeInsets.symmetric(horizontal: 12),
// // // //       child: Row(
// // // //         children:
// // // //             necks.map((neck) {
// // // //               return Expanded(
// // // //                 child: InkWell(
// // // //                   onTap: () {
// // // //                     selectItem('neck', neck.$2);
// // // //                   },
// // // //                   child: Column(
// // // //                     children: [
// // // //                       Container(
// // // //                         height: 120,
// // // //                         margin: const EdgeInsets.symmetric(horizontal: 6),
// // // //                         decoration: BoxDecoration(
// // // //                           color:
// // // //                               selections['neck'] == neck.$2
// // // //                                   ? Colors.green
// // // //                                   : Colors.white,
// // // //                           borderRadius: BorderRadius.circular(16),
// // // //                           border:
// // // //                               selections['neck'] == neck.$2
// // // //                                   ? Border.all(color: Colors.green, width: 3)
// // // //                                   : null,
// // // //                         ),
// // // //                         child:
// // // //                             selections['neck'] == neck.$2
// // // //                                 ? const Center(
// // // //                                   child: CircleAvatar(
// // // //                                     radius: 22,
// // // //                                     backgroundColor: Colors.white,
// // // //                                     child: Icon(
// // // //                                       Icons.check,
// // // //                                       color: Colors.green,
// // // //                                     ),
// // // //                                   ),
// // // //                                 )
// // // //                                 : null,
// // // //                       ),
// // // //                       const SizedBox(height: 6),
// // // //                       Text(neck.$1),
// // // //                     ],
// // // //                   ),
// // // //                 ),
// // // //               );
// // // //             }).toList(),
// // // //       ),
// // // //     );
// // // //   }

// // // //   Widget _sleeveRow() {
// // // //     final sleeves = [
// // // //       ('كم طويل', 'طويل'),
// // // //       ('كم قصير', 'قصير'),
// // // //       ('بدون كم', 'بدون'),
// // // //     ];

// // // //     return Padding(
// // // //       padding: const EdgeInsets.symmetric(horizontal: 12),
// // // //       child: Row(
// // // //         children:
// // // //             sleeves.map((sleeve) {
// // // //               return Expanded(
// // // //                 child: InkWell(
// // // //                   onTap: () {
// // // //                     selectItem('sleeve', sleeve.$2);
// // // //                   },
// // // //                   child: Column(
// // // //                     children: [
// // // //                       Container(
// // // //                         height: 120,
// // // //                         margin: const EdgeInsets.symmetric(horizontal: 6),
// // // //                         decoration: BoxDecoration(
// // // //                           color:
// // // //                               selections['sleeve'] == sleeve.$2
// // // //                                   ? Colors.green
// // // //                                   : Colors.white,
// // // //                           borderRadius: BorderRadius.circular(16),
// // // //                           border:
// // // //                               selections['sleeve'] == sleeve.$2
// // // //                                   ? Border.all(color: Colors.green, width: 3)
// // // //                                   : null,
// // // //                         ),
// // // //                         child:
// // // //                             selections['sleeve'] == sleeve.$2
// // // //                                 ? const Center(
// // // //                                   child: CircleAvatar(
// // // //                                     radius: 22,
// // // //                                     backgroundColor: Colors.white,
// // // //                                     child: Icon(
// // // //                                       Icons.check,
// // // //                                       color: Colors.green,
// // // //                                     ),
// // // //                                   ),
// // // //                                 )
// // // //                                 : null,
// // // //                       ),
// // // //                       const SizedBox(height: 6),
// // // //                       Text(sleeve.$1),
// // // //                     ],
// // // //                   ),
// // // //                 ),
// // // //               );
// // // //             }).toList(),
// // // //       ),
// // // //     );
// // // //   }
// // // // }

// // // // class FabricPage extends StatelessWidget {
// // // //   const FabricPage({super.key});
// // // //   @override
// // // //   Widget build(BuildContext context) =>
// // // //       const Scaffold(body: Center(child: Text('Fabric Page')));
// // // // }

// // // // class ThobeModelPage extends StatelessWidget {
// // // //   const ThobeModelPage({super.key});
// // // //   @override
// // // //   Widget build(BuildContext context) =>
// // // //       const Scaffold(body: Center(child: Text('Thobe Model Page')));
// // // // }

// // // // class SleevePage extends StatelessWidget {
// // // //   const SleevePage({super.key});
// // // //   @override
// // // //   Widget build(BuildContext context) =>
// // // //       const Scaffold(body: Center(child: Text('Sleeve Page')));
// // // // }

// // // // class StepPage extends StatelessWidget {
// // // //   final int step;
// // // //   const StepPage({super.key, required this.step});
// // // //   @override
// // // //   Widget build(BuildContext context) =>
// // // //       Scaffold(body: Center(child: Text('Step $step')));
// // // // }

// // // // // باقي الكود كما هو...
// // // // // import 'package:flutter/material.dart';
// // // // // import 'package:get/get.dart';

// // // // // class CategorySelectionPage extends StatelessWidget {
// // // // //   const CategorySelectionPage({super.key});

// // // // //   @override
// // // // //   Widget build(BuildContext context) {
// // // // //     return Scaffold(
// // // // //       backgroundColor: const Color(0xFFF5F5F5),
// // // // //       appBar: AppBar(
// // // // //         elevation: 0,
// // // // //         backgroundColor: Colors.white,
// // // // //         centerTitle: true,
// // // // //         title: const Text('مقاس جديد', style: TextStyle(color: Colors.black)),
// // // // //         actions: [
// // // // //           IconButton(
// // // // //             icon: const Icon(Icons.arrow_forward_ios, color: Colors.black),
// // // // //             onPressed: () => Get.back(),
// // // // //           ),
// // // // //         ],
// // // // //       ),
// // // // //       body: SingleChildScrollView(
// // // // //         child: Column(
// // // // //           children: [
// // // // //             _stepper(),
// // // // //             _sectionTitle('الأقمشة'),
// // // // //             _fabricRow(),
// // // // //             _sectionTitle('موديلات الثوب'),
// // // // //             _modelRow([
// // // // //               ('الثوب الكويتي', const ThobeModelPage()),
// // // // //               ('الثوب السعودي', const ThobeModelPage()),
// // // // //               ('الثوب الإماراتي', const ThobeModelPage()),
// // // // //             ]),
// // // // //             _sectionTitle('موديلات الرقبة'),
// // // // //             _neckRow(),
// // // // //             _sectionTitle('موديلات الأكمام'),
// // // // //             const SizedBox(height: 80),
// // // // //           ],
// // // // //         ),
// // // // //       ),
// // // // //     );
// // // // //   }

// // // // //   // ---------------- STEPPER ----------------
// // // // //   Widget _stepper() {
// // // // //     return Padding(
// // // // //       padding: const EdgeInsets.symmetric(vertical: 16),
// // // // //       child: Row(
// // // // //         mainAxisAlignment: MainAxisAlignment.center,
// // // // //         children: List.generate(6, (i) {
// // // // //           final step = 6 - i;
// // // // //           final active = step == 1;
// // // // //           return InkWell(
// // // // //             onTap: () => Get.to(() => StepPage(step: step)),
// // // // //             child: Row(
// // // // //               children: [
// // // // //                 CircleAvatar(
// // // // //                   radius: 12,
// // // // //                   backgroundColor: active ? Colors.green : Colors.grey.shade300,
// // // // //                   child: Text(
// // // // //                     '$step',
// // // // //                     style: TextStyle(
// // // // //                       fontSize: 12,
// // // // //                       color: active ? Colors.white : Colors.black,
// // // // //                     ),
// // // // //                   ),
// // // // //                 ),
// // // // //                 if (i != 5)
// // // // //                   Container(width: 24, height: 2, color: Colors.grey.shade300),
// // // // //               ],
// // // // //             ),
// // // // //           );
// // // // //         }),
// // // // //       ),
// // // // //     );
// // // // //   }

// // // // //   // ---------------- SECTIONS ----------------
// // // // //   Widget _sectionTitle(String title) {
// // // // //     return Padding(
// // // // //       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
// // // // //       child: Row(
// // // // //         children: [
// // // // //           const Icon(Icons.grid_view, size: 18),
// // // // //           const SizedBox(width: 8),
// // // // //           Text(
// // // // //             title,
// // // // //             style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
// // // // //           ),
// // // // //         ],
// // // // //       ),
// // // // //     );
// // // // //   }

// // // // //   Widget _fabricRow() {
// // // // //     return Padding(
// // // // //       padding: const EdgeInsets.symmetric(horizontal: 12),
// // // // //       child: Row(
// // // // //         children: [
// // // // //           _fabricCard('المينا', '0.0', 'متر'),
// // // // //           const SizedBox(width: 12),
// // // // //           _fabricCard('محلي', '500.0', 'ثوب كبير'),
// // // // //         ],
// // // // //       ),
// // // // //     );
// // // // //   }

// // // // //   Widget _fabricCard(String title, String value, String unit) {
// // // // //     return Expanded(
// // // // //       child: InkWell(
// // // // //         onTap: () => Get.to(() => const FabricPage()),
// // // // //         child: Column(
// // // // //           children: [
// // // // //             Container(
// // // // //               height: 120,
// // // // //               decoration: BoxDecoration(
// // // // //                 color: const Color(0xFF0A4C8B),
// // // // //                 borderRadius: BorderRadius.circular(16),
// // // // //               ),
// // // // //             ),
// // // // //             const SizedBox(height: 8),
// // // // //             Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
// // // // //             Text(title),
// // // // //             Container(
// // // // //               margin: const EdgeInsets.only(top: 4),
// // // // //               padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
// // // // //               decoration: BoxDecoration(
// // // // //                 color: Colors.white,
// // // // //                 borderRadius: BorderRadius.circular(12),
// // // // //               ),
// // // // //               child: Text(unit, style: const TextStyle(fontSize: 12)),
// // // // //             ),
// // // // //           ],
// // // // //         ),
// // // // //       ),
// // // // //     );
// // // // //   }

// // // // //   Widget _modelRow(List<(String, Widget)> items) {
// // // // //     return Padding(
// // // // //       padding: const EdgeInsets.symmetric(horizontal: 12),
// // // // //       child: Row(
// // // // //         children:
// // // // //             items.map((e) {
// // // // //               return Expanded(
// // // // //                 child: InkWell(
// // // // //                   onTap: () => Get.to(() => e.$2),
// // // // //                   child: Column(
// // // // //                     children: [
// // // // //                       Container(
// // // // //                         height: 120,
// // // // //                         margin: const EdgeInsets.symmetric(horizontal: 6),
// // // // //                         decoration: BoxDecoration(
// // // // //                           color: Colors.white,
// // // // //                           borderRadius: BorderRadius.circular(16),
// // // // //                         ),
// // // // //                       ),
// // // // //                       const SizedBox(height: 6),
// // // // //                       Text(e.$1),
// // // // //                     ],
// // // // //                   ),
// // // // //                 ),
// // // // //               );
// // // // //             }).toList(),
// // // // //       ),
// // // // //     );
// // // // //   }

// // // // //   Widget _neckRow() {
// // // // //     return Padding(
// // // // //       padding: const EdgeInsets.symmetric(horizontal: 12),
// // // // //       child: Row(
// // // // //         children: [
// // // // //           Expanded(
// // // // //             child: InkWell(
// // // // //               onTap: () => Get.to(() => const SleevePage()),
// // // // //               child: Column(
// // // // //                 children: [
// // // // //                   Container(
// // // // //                     height: 120,
// // // // //                     margin: const EdgeInsets.symmetric(horizontal: 6),
// // // // //                     decoration: BoxDecoration(
// // // // //                       color: Colors.white,
// // // // //                       borderRadius: BorderRadius.circular(16),
// // // // //                     ),
// // // // //                     child: const Center(
// // // // //                       child: CircleAvatar(
// // // // //                         radius: 22,
// // // // //                         backgroundColor: Colors.green,
// // // // //                         child: Icon(Icons.check, color: Colors.white),
// // // // //                       ),
// // // // //                     ),
// // // // //                   ),
// // // // //                   const SizedBox(height: 6),
// // // // //                   const Text('سبعة'),
// // // // //                 ],
// // // // //               ),
// // // // //             ),
// // // // //           ),
// // // // //           _emptyCard('دائرية'),
// // // // //           _emptyCard('عادية'),
// // // // //         ],
// // // // //       ),
// // // // //     );
// // // // //   }

// // // // //   Widget _emptyCard(String title) {
// // // // //     return Expanded(
// // // // //       child: InkWell(
// // // // //         onTap: () => Get.to(() => const SleevePage()),
// // // // //         child: Column(
// // // // //           children: [
// // // // //             Container(
// // // // //               height: 120,
// // // // //               margin: const EdgeInsets.symmetric(horizontal: 6),
// // // // //               decoration: BoxDecoration(
// // // // //                 color: Colors.white,
// // // // //                 borderRadius: BorderRadius.circular(16),
// // // // //               ),
// // // // //             ),
// // // // //             const SizedBox(height: 6),
// // // // //             Text(title),
// // // // //           ],
// // // // //         ),
// // // // //       ),
// // // // //     );
// // // // //   }
// // // // // }

// // // // // class FabricPage extends StatelessWidget {
// // // // //   const FabricPage({super.key});
// // // // //   @override
// // // // //   Widget build(BuildContext context) =>
// // // // //       const Scaffold(body: Center(child: Text('Fabric Page')));
// // // // // }

// // // // // class ThobeModelPage extends StatelessWidget {
// // // // //   const ThobeModelPage({super.key});
// // // // //   @override
// // // // //   Widget build(BuildContext context) =>
// // // // //       const Scaffold(body: Center(child: Text('Thobe Model Page')));
// // // // // }

// // // // // class SleevePage extends StatelessWidget {
// // // // //   const SleevePage({super.key});
// // // // //   @override
// // // // //   Widget build(BuildContext context) =>
// // // // //       const Scaffold(body: Center(child: Text('Sleeve Page')));
// // // // // }

// // // // // class StepPage extends StatelessWidget {
// // // // //   final int step;
// // // // //   const StepPage({super.key, required this.step});
// // // // //   @override
// // // // //   Widget build(BuildContext context) =>
// // // // //       Scaffold(body: Center(child: Text('Step $step')));
// // // // // }

// // // // // // // import 'package:flutter/material.dart';

// // // // // // // class CategorySelectionPage extends StatelessWidget {
// // // // // // //   const CategorySelectionPage({super.key});

// // // // // // //   @override
// // // // // // //   Widget build(BuildContext context) {
// // // // // // //     return Scaffold(
// // // // // // //       backgroundColor: const Color(0xFFF6F6F6),
// // // // // // //       appBar: AppBar(
// // // // // // //         backgroundColor: Colors.white,
// // // // // // //         elevation: 0,
// // // // // // //         centerTitle: true,
// // // // // // //         title: const Text(
// // // // // // //           'مقاس جديد',
// // // // // // //           style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
// // // // // // //         ),
// // // // // // //         leading: const SizedBox(),
// // // // // // //         actions: [
// // // // // // //           IconButton(
// // // // // // //             icon: const Icon(Icons.arrow_forward_ios, color: Colors.black),
// // // // // // //             onPressed: () {},
// // // // // // //           ),
// // // // // // //         ],
// // // // // // //       ),
// // // // // // //       body: SingleChildScrollView(
// // // // // // //         child: Column(
// // // // // // //           children: [
// // // // // // //             _steps(),
// // // // // // //             const SizedBox(height: 16),
// // // // // // //             _sectionDivider(),
// // // // // // //             _fabricSection(),
// // // // // // //             _sectionDivider(),
// // // // // // //             _modelsSection(
// // // // // // //               title: 'موديلات الثوب',
// // // // // // //               items: const [
// // // // // // //                 'الثوب الإماراتي',
// // // // // // //                 'الثوب السعودي',
// // // // // // //                 'الثوب الكويتي',
// // // // // // //               ],
// // // // // // //             ),
// // // // // // //             _sectionDivider(),
// // // // // // //             _modelsSection(
// // // // // // //               title: 'موديلات الرقبة',
// // // // // // //               items: const ['سبعة', 'دائرية', 'عادية'],
// // // // // // //               selectedIndex: 0,
// // // // // // //             ),
// // // // // // //             _sectionDivider(),
// // // // // // //             _modelsSection(
// // // // // // //               title: 'موديلات الأكمام',
// // // // // // //               items: const ['?', '?', '?'],
// // // // // // //             ),
// // // // // // //           ],
// // // // // // //         ),
// // // // // // //       ),
// // // // // // //     );
// // // // // // //   }

// // // // // // //   // -------------------- Widgets --------------------

// // // // // // //   Widget _steps() {
// // // // // // //     return Padding(
// // // // // // //       padding: const EdgeInsets.symmetric(vertical: 16),
// // // // // // //       child: Row(
// // // // // // //         mainAxisAlignment: MainAxisAlignment.center,
// // // // // // //         children: List.generate(6, (index) {
// // // // // // //           final isActive = index == 5;
// // // // // // //           return Row(
// // // // // // //             children: [
// // // // // // //               CircleAvatar(
// // // // // // //                 radius: 12,
// // // // // // //                 backgroundColor: isActive ? Colors.green : Colors.grey.shade300,
// // // // // // //                 child: Text(
// // // // // // //                   '${index + 1}',
// // // // // // //                   style: TextStyle(
// // // // // // //                     fontSize: 12,
// // // // // // //                     color: isActive ? Colors.white : Colors.black,
// // // // // // //                   ),
// // // // // // //                 ),
// // // // // // //               ),
// // // // // // //               if (index != 5)
// // // // // // //                 Container(width: 30, height: 1, color: Colors.grey.shade300),
// // // // // // //             ],
// // // // // // //           );
// // // // // // //         }),
// // // // // // //       ),
// // // // // // //     );
// // // // // // //   }

// // // // // // //   Widget _sectionDivider() {
// // // // // // //     return Padding(
// // // // // // //       padding: const EdgeInsets.symmetric(horizontal: 16),
// // // // // // //       child: Row(
// // // // // // //         children: [
// // // // // // //           const Icon(Icons.grid_view, size: 18),
// // // // // // //           const SizedBox(width: 8),
// // // // // // //           Expanded(child: Container(height: 1, color: Colors.grey.shade300)),
// // // // // // //         ],
// // // // // // //       ),
// // // // // // //     );
// // // // // // //   }

// // // // // // //   Widget _fabricSection() {
// // // // // // //     return Padding(
// // // // // // //       padding: const EdgeInsets.all(16),
// // // // // // //       child: Column(
// // // // // // //         crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // //         children: [
// // // // // // //           const Text('الأقمشة', style: TextStyle(fontWeight: FontWeight.w600)),
// // // // // // //           const SizedBox(height: 12),
// // // // // // //           Row(
// // // // // // //             children: [
// // // // // // //               _fabricCard(title: 'البنا', value: '0.0', unit: 'متر'),
// // // // // // //               const SizedBox(width: 12),
// // // // // // //               _fabricCard(title: 'محلي', value: '500.0', unit: 'ثوب كبير'),
// // // // // // //             ],
// // // // // // //           ),
// // // // // // //         ],
// // // // // // //       ),
// // // // // // //     );
// // // // // // //   }

// // // // // // //   Widget _fabricCard({
// // // // // // //     required String title,
// // // // // // //     required String value,
// // // // // // //     required String unit,
// // // // // // //   }) {
// // // // // // //     return Expanded(
// // // // // // //       child: Container(
// // // // // // //         height: 110,
// // // // // // //         decoration: BoxDecoration(
// // // // // // //           color: const Color(0xFF0B4A8B),
// // // // // // //           borderRadius: BorderRadius.circular(12),
// // // // // // //         ),
// // // // // // //         child: Stack(
// // // // // // //           children: [
// // // // // // //             Positioned(
// // // // // // //               top: 8,
// // // // // // //               left: 8,
// // // // // // //               child: CircleAvatar(
// // // // // // //                 backgroundColor: Colors.white24,
// // // // // // //                 child: const Text('?', style: TextStyle(color: Colors.white)),
// // // // // // //               ),
// // // // // // //             ),
// // // // // // //             Positioned(
// // // // // // //               bottom: 8,
// // // // // // //               right: 8,
// // // // // // //               child: CircleAvatar(
// // // // // // //                 backgroundColor: Colors.white24,
// // // // // // //                 radius: 16,
// // // // // // //                 child: const Text(
// // // // // // //                   'x1.0',
// // // // // // //                   style: TextStyle(color: Colors.white, fontSize: 12),
// // // // // // //                 ),
// // // // // // //               ),
// // // // // // //             ),
// // // // // // //             Center(
// // // // // // //               child: Column(
// // // // // // //                 mainAxisSize: MainAxisSize.min,
// // // // // // //                 children: [
// // // // // // //                   Container(width: 80, height: 6, color: Colors.black),
// // // // // // //                   const SizedBox(height: 6),
// // // // // // //                   Container(width: 80, height: 6, color: Colors.black),
// // // // // // //                 ],
// // // // // // //               ),
// // // // // // //             ),
// // // // // // //             Positioned(
// // // // // // //               bottom: 8,
// // // // // // //               left: 8,
// // // // // // //               child: Column(
// // // // // // //                 crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // //                 children: [
// // // // // // //                   Text(value, style: const TextStyle(color: Colors.white)),
// // // // // // //                   Text(title, style: const TextStyle(color: Colors.white)),
// // // // // // //                   Text(
// // // // // // //                     unit,
// // // // // // //                     style: const TextStyle(color: Colors.white70, fontSize: 12),
// // // // // // //                   ),
// // // // // // //                 ],
// // // // // // //               ),
// // // // // // //             ),
// // // // // // //           ],
// // // // // // //         ),
// // // // // // //       ),
// // // // // // //     );
// // // // // // //   }

// // // // // // //   Widget _modelsSection({
// // // // // // //     required String title,
// // // // // // //     required List<String> items,
// // // // // // //     int selectedIndex = -1,
// // // // // // //   }) {
// // // // // // //     return Padding(
// // // // // // //       padding: const EdgeInsets.all(16),
// // // // // // //       child: Column(
// // // // // // //         crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // //         children: [
// // // // // // //           Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
// // // // // // //           const SizedBox(height: 12),
// // // // // // //           Row(
// // // // // // //             children: List.generate(items.length, (index) {
// // // // // // //               final isSelected = index == selectedIndex;
// // // // // // //               return Expanded(
// // // // // // //                 child: Padding(
// // // // // // //                   padding: const EdgeInsets.symmetric(horizontal: 6),
// // // // // // //                   child: Column(
// // // // // // //                     children: [
// // // // // // //                       Container(
// // // // // // //                         height: 100,
// // // // // // //                         decoration: BoxDecoration(
// // // // // // //                           color: Colors.grey.shade200,
// // // // // // //                           borderRadius: BorderRadius.circular(12),
// // // // // // //                         ),
// // // // // // //                         child: Center(
// // // // // // //                           child: CircleAvatar(
// // // // // // //                             backgroundColor:
// // // // // // //                                 isSelected ? Colors.green : Colors.white,
// // // // // // //                             child:
// // // // // // //                                 isSelected
// // // // // // //                                     ? const Icon(
// // // // // // //                                       Icons.check,
// // // // // // //                                       color: Colors.white,
// // // // // // //                                     )
// // // // // // //                                     : const Text('?'),
// // // // // // //                           ),
// // // // // // //                         ),
// // // // // // //                       ),
// // // // // // //                       const SizedBox(height: 8),
// // // // // // //                       Text(items[index]),
// // // // // // //                     ],
// // // // // // //                   ),
// // // // // // //                 ),
// // // // // // //               );
// // // // // // //             }),
// // // // // // //           ),
// // // // // // //         ],
// // // // // // //       ),
// // // // // // //     );
// // // // // // //   }
// // // // // // // }

// // // // // // // // import 'package:flutter/material.dart';

// // // // // // // // class CategorySelectionPage extends StatelessWidget {
// // // // // // // //   const CategorySelectionPage({super.key});

// // // // // // // //   @override
// // // // // // // //   Widget build(BuildContext context) {
// // // // // // // //     return Scaffold(
// // // // // // // //       backgroundColor: const Color(0xFFF5F5F5),
// // // // // // // //       appBar: AppBar(
// // // // // // // //         elevation: 0,
// // // // // // // //         backgroundColor: Colors.white,
// // // // // // // //         centerTitle: true,
// // // // // // // //         title: const Text('مقاس جديد', style: TextStyle(color: Colors.black)),
// // // // // // // //         actions: const [
// // // // // // // //           Icon(Icons.arrow_forward_ios, color: Colors.black),
// // // // // // // //           SizedBox(width: 12),
// // // // // // // //         ],
// // // // // // // //       ),
// // // // // // // //       body: SingleChildScrollView(
// // // // // // // //         child: Column(
// // // // // // // //           children: [
// // // // // // // //             _stepper(),
// // // // // // // //             _sectionTitle('الأقمشة'),
// // // // // // // //             _fabricSection(),
// // // // // // // //             _sectionTitle('موديلات الثوب'),
// // // // // // // //             _modelRow(['الثوب الكويتي', 'الثوب السعودي', 'الثوب الإماراتي']),
// // // // // // // //             _sectionTitle('موديلات الرقبة'),
// // // // // // // //             _neckRow(),
// // // // // // // //             _sectionTitle('موديلات الأكمام'),
// // // // // // // //             const SizedBox(height: 80),
// // // // // // // //           ],
// // // // // // // //         ),
// // // // // // // //       ),
// // // // // // // //     );
// // // // // // // //   }

// // // // // // // //   Widget _stepper() {
// // // // // // // //     return Padding(
// // // // // // // //       padding: const EdgeInsets.symmetric(vertical: 16),
// // // // // // // //       child: Row(
// // // // // // // //         mainAxisAlignment: MainAxisAlignment.center,
// // // // // // // //         children:
// // // // // // // //             List.generate(6, (index) {
// // // // // // // //               final isActive = index == 5;
// // // // // // // //               return Row(
// // // // // // // //                 children: [
// // // // // // // //                   CircleAvatar(
// // // // // // // //                     radius: 12,
// // // // // // // //                     backgroundColor:
// // // // // // // //                         isActive ? Colors.green : Colors.grey.shade300,
// // // // // // // //                     child: Text(
// // // // // // // //                       '${index + 1}',
// // // // // // // //                       style: TextStyle(
// // // // // // // //                         color: isActive ? Colors.white : Colors.black,
// // // // // // // //                         fontSize: 12,
// // // // // // // //                       ),
// // // // // // // //                     ),
// // // // // // // //                   ),
// // // // // // // //                   if (index != 5)
// // // // // // // //                     Container(
// // // // // // // //                       width: 25,
// // // // // // // //                       height: 2,
// // // // // // // //                       color: Colors.grey.shade300,
// // // // // // // //                     ),
// // // // // // // //                 ],
// // // // // // // //               );
// // // // // // // //             }).reversed.toList(),
// // // // // // // //       ),
// // // // // // // //     );
// // // // // // // //   }

// // // // // // // //   Widget _sectionTitle(String title) {
// // // // // // // //     return Padding(
// // // // // // // //       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
// // // // // // // //       child: Row(
// // // // // // // //         children: [
// // // // // // // //           const Icon(Icons.grid_view, size: 18),
// // // // // // // //           const SizedBox(width: 8),
// // // // // // // //           Text(
// // // // // // // //             title,
// // // // // // // //             style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
// // // // // // // //           ),
// // // // // // // //         ],
// // // // // // // //       ),
// // // // // // // //     );
// // // // // // // //   }

// // // // // // // //   Widget _fabricSection() {
// // // // // // // //     return Padding(
// // // // // // // //       padding: const EdgeInsets.symmetric(horizontal: 12),
// // // // // // // //       child: Row(
// // // // // // // //         children: [
// // // // // // // //           _fabricCard('المينا', '0.0', 'متر'),
// // // // // // // //           const SizedBox(width: 12),
// // // // // // // //           _fabricCard('محلي', '500.0', 'ثوب كبير'),
// // // // // // // //         ],
// // // // // // // //       ),
// // // // // // // //     );
// // // // // // // //   }

// // // // // // // //   Widget _fabricCard(String title, String value, String unit) {
// // // // // // // //     return Expanded(
// // // // // // // //       child: Column(
// // // // // // // //         children: [
// // // // // // // //           Container(
// // // // // // // //             height: 120,
// // // // // // // //             decoration: BoxDecoration(
// // // // // // // //               color: const Color(0xFF0A4C8B),
// // // // // // // //               borderRadius: BorderRadius.circular(16),
// // // // // // // //             ),
// // // // // // // //             child: Stack(
// // // // // // // //               children: [
// // // // // // // //                 const Positioned(
// // // // // // // //                   top: 8,
// // // // // // // //                   left: 8,
// // // // // // // //                   child: CircleAvatar(
// // // // // // // //                     radius: 14,
// // // // // // // //                     backgroundColor: Colors.white24,
// // // // // // // //                     child: Text('?', style: TextStyle(color: Colors.white)),
// // // // // // // //                   ),
// // // // // // // //                 ),
// // // // // // // //                 const Positioned(
// // // // // // // //                   bottom: 8,
// // // // // // // //                   right: 8,
// // // // // // // //                   child: CircleAvatar(
// // // // // // // //                     radius: 16,
// // // // // // // //                     backgroundColor: Colors.white24,
// // // // // // // //                     child: Text(
// // // // // // // //                       'x1.0',
// // // // // // // //                       style: TextStyle(color: Colors.white, fontSize: 10),
// // // // // // // //                     ),
// // // // // // // //                   ),
// // // // // // // //                 ),
// // // // // // // //               ],
// // // // // // // //             ),
// // // // // // // //           ),
// // // // // // // //           const SizedBox(height: 8),
// // // // // // // //           Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
// // // // // // // //           Text(title),
// // // // // // // //           Container(
// // // // // // // //             margin: const EdgeInsets.only(top: 4),
// // // // // // // //             padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
// // // // // // // //             decoration: BoxDecoration(
// // // // // // // //               color: Colors.white,
// // // // // // // //               borderRadius: BorderRadius.circular(12),
// // // // // // // //             ),
// // // // // // // //             child: Text(unit, style: const TextStyle(fontSize: 12)),
// // // // // // // //           ),
// // // // // // // //         ],
// // // // // // // //       ),
// // // // // // // //     );
// // // // // // // //   }

// // // // // // // //   Widget _modelRow(List<String> titles) {
// // // // // // // //     return Padding(
// // // // // // // //       padding: const EdgeInsets.symmetric(horizontal: 12),
// // // // // // // //       child: Row(children: titles.map((t) => _grayCard(t)).toList()),
// // // // // // // //     );
// // // // // // // //   }

// // // // // // // //   Widget _grayCard(String title) {
// // // // // // // //     return Expanded(
// // // // // // // //       child: Column(
// // // // // // // //         children: [
// // // // // // // //           Container(
// // // // // // // //             height: 120,
// // // // // // // //             margin: const EdgeInsets.symmetric(horizontal: 6),
// // // // // // // //             decoration: BoxDecoration(
// // // // // // // //               color: Colors.white,
// // // // // // // //               borderRadius: BorderRadius.circular(16),
// // // // // // // //             ),
// // // // // // // //             child: const Center(
// // // // // // // //               child: Icon(Icons.search, size: 40, color: Colors.grey),
// // // // // // // //             ),
// // // // // // // //           ),
// // // // // // // //           const SizedBox(height: 6),
// // // // // // // //           Text(title),
// // // // // // // //         ],
// // // // // // // //       ),
// // // // // // // //     );
// // // // // // // //   }

// // // // // // // //   Widget _neckRow() {
// // // // // // // //     return Padding(
// // // // // // // //       padding: const EdgeInsets.symmetric(horizontal: 12),
// // // // // // // //       child: Row(
// // // // // // // //         children: [
// // // // // // // //           _selectedCard('سبعة'),
// // // // // // // //           _grayCard('دائرية'),
// // // // // // // //           _grayCard('عادية'),
// // // // // // // //         ],
// // // // // // // //       ),
// // // // // // // //     );
// // // // // // // //   }

// // // // // // // //   Widget _selectedCard(String title) {
// // // // // // // //     return Expanded(
// // // // // // // //       child: Column(
// // // // // // // //         children: [
// // // // // // // //           Container(
// // // // // // // //             height: 120,
// // // // // // // //             margin: const EdgeInsets.symmetric(horizontal: 6),
// // // // // // // //             decoration: BoxDecoration(
// // // // // // // //               color: Colors.white,
// // // // // // // //               borderRadius: BorderRadius.circular(16),
// // // // // // // //             ),
// // // // // // // //             child: const Center(
// // // // // // // //               child: CircleAvatar(
// // // // // // // //                 radius: 22,
// // // // // // // //                 backgroundColor: Colors.green,
// // // // // // // //                 child: Icon(Icons.check, color: Colors.white),
// // // // // // // //               ),
// // // // // // // //             ),
// // // // // // // //           ),
// // // // // // // //           const SizedBox(height: 6),
// // // // // // // //           Text(title),
// // // // // // // //         ],
// // // // // // // //       ),
// // // // // // // //     );
// // // // // // // //   }
// // // // // // // // }

// // // // // // // // // import 'package:flutter/material.dart';
// // // // // // // // // import 'package:tailoring/src/core/extensions/context_extensions.dart';
// // // // // // // // // import 'package:tailoring/src/core/widgets/app_bars/custom_app_bar.dart';

// // // // // // // // // class CategorySelectionPage extends StatelessWidget {
// // // // // // // // //   const CategorySelectionPage({super.key});

// // // // // // // // //   @override
// // // // // // // // //   Widget build(BuildContext context) {
// // // // // // // // //     return Scaffold(
// // // // // // // // //       appBar: customAppBarWidget(title: "إضافة قياس جديد"),

// // // // // // // // //       body: Theme(
// // // // // // // // //         data: Theme.of(context).copyWith(
// // // // // // // // //           canvasColor: context.background, // لون خلفية الـ Stepper
// // // // // // // // //         ),

// // // // // // // // //         child: Stepper(
// // // // // // // // //           currentStep: 0,
// // // // // // // // //           elevation: 0,
// // // // // // // // //           stepIconHeight: 25,
// // // // // // // // //           connectorColor: MaterialStateColor.resolveWith(
// // // // // // // // //             (states) => Colors.grey.shade300,
// // // // // // // // //           ),

// // // // // // // // //           type: StepperType.horizontal,
// // // // // // // // //           physics: const NeverScrollableScrollPhysics(),
// // // // // // // // //           steps: getSteps(),
// // // // // // // // //           controlsBuilder: (context, details) => const SizedBox.shrink(),
// // // // // // // // //         ),
// // // // // // // // //       ),
// // // // // // // // //     );
// // // // // // // // //   }

// // // // // // // // //   List<Step> getSteps() => [
// // // // // // // // //     Step(title: const Text(''), content: BuildCategoryBody(), isActive: true),
// // // // // // // // //     Step(
// // // // // // // // //       title: const Text(''),
// // // // // // // // //       content: const Text('محتوى الخطوة 2'),
// // // // // // // // //       isActive: false,
// // // // // // // // //     ),
// // // // // // // // //     Step(
// // // // // // // // //       title: const Text(''),
// // // // // // // // //       content: const Text('محتوى الخطوة 3'),
// // // // // // // // //       isActive: false,
// // // // // // // // //     ),
// // // // // // // // //     Step(
// // // // // // // // //       title: const Text(''),
// // // // // // // // //       content: const Text('محتوى الخطوة 4'),
// // // // // // // // //       isActive: false,
// // // // // // // // //     ),
// // // // // // // // //     Step(
// // // // // // // // //       title: const Text(''),
// // // // // // // // //       content: const Text('محتوى الخطوة 5'),
// // // // // // // // //       isActive: false,
// // // // // // // // //     ),
// // // // // // // // //   ];
// // // // // // // // // }

// // // // // // // // // class BuildCategoryBody extends StatelessWidget {
// // // // // // // // //   const BuildCategoryBody({super.key});

// // // // // // // // //   @override
// // // // // // // // //   Widget build(BuildContext context) {
// // // // // // // // //     return SingleChildScrollView(
// // // // // // // // //       physics: const BouncingScrollPhysics(),
// // // // // // // // //       // padding: const EdgeInsets.symmetric(horizontal: 16),
// // // // // // // // //       child: Column(
// // // // // // // // //         crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // //         children: [
// // // // // // // // //           ///----------------------  STEPPER  --------------------------

// // // // // // // // //           ///----------------------  اختيار الصنف  ----------------------
// // // // // // // // //           const Text(
// // // // // // // // //             "اختيار الصنف",
// // // // // // // // //             style: TextStyle(
// // // // // // // // //               fontSize: 18,
// // // // // // // // //               fontWeight: FontWeight.bold,
// // // // // // // // //               color: Colors.grey,
// // // // // // // // //             ),
// // // // // // // // //           ),
// // // // // // // // //           const SizedBox(height: 16),
// // // // // // // // //           Row(
// // // // // // // // //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
// // // // // // // // //             children: [
// // // // // // // // //               _itemBox(
// // // // // // // // //                 // image: "https://i.ibb.co/SR8hZL1/kid.png",
// // // // // // // // //                 title: "ثوب ولادي",
// // // // // // // // //               ),
// // // // // // // // //               _itemBox(
// // // // // // // // //                 // image: "https://i.ibb.co/8z2cVdP/man-dark.png",
// // // // // // // // //                 title: "ثوب شيوخ",
// // // // // // // // //               ),
// // // // // // // // //               _itemBox(
// // // // // // // // //                 // image: "https://i.ibb.co/PZw7g4h/youth.png",
// // // // // // // // //                 title: "ثوب شبابي",
// // // // // // // // //               ),
// // // // // // // // //             ],
// // // // // // // // //           ),
// // // // // // // // //           const SizedBox(height: 16),

// // // // // // // // //           ///----------------------  اختيار القماش  ----------------------
// // // // // // // // //           const Text(
// // // // // // // // //             "اختيار القماش",
// // // // // // // // //             style: TextStyle(
// // // // // // // // //               fontSize: 18,
// // // // // // // // //               fontWeight: FontWeight.bold,
// // // // // // // // //               color: Colors.grey,
// // // // // // // // //             ),
// // // // // // // // //           ),
// // // // // // // // //           const SizedBox(height: 12),
// // // // // // // // //           Row(
// // // // // // // // //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
// // // // // // // // //             children: [
// // // // // // // // //               _fabricBox(
// // // // // // // // //                 // image: "https://i.ibb.co/CBW9Hq6/fab1.jpg",
// // // // // // // // //                 title: "سنجا لين شتوي",
// // // // // // // // //               ),
// // // // // // // // //               _fabricBox(
// // // // // // // // //                 // image: "https://i.ibb.co/nP3kv4p/fab2.jpg",
// // // // // // // // //                 title: "قطن ناعم صيفي",
// // // // // // // // //               ),
// // // // // // // // //               _fabricBox(
// // // // // // // // //                 // image: "https://i.ibb.co/j3Kyj2h/fab3.jpg",
// // // // // // // // //                 title: "تويسند لين صيفي",
// // // // // // // // //               ),
// // // // // // // // //             ],
// // // // // // // // //           ),
// // // // // // // // //           const SizedBox(height: 16),

// // // // // // // // //           ///----------------------  اختيار لون القماش  ----------------------
// // // // // // // // //           const Text(
// // // // // // // // //             "اختيار لون القماش",
// // // // // // // // //             style: TextStyle(
// // // // // // // // //               fontSize: 18,
// // // // // // // // //               fontWeight: FontWeight.bold,
// // // // // // // // //               color: Colors.grey,
// // // // // // // // //             ),
// // // // // // // // //           ),
// // // // // // // // //           const SizedBox(height: 16),
// // // // // // // // //           Wrap(
// // // // // // // // //             spacing: 12,
// // // // // // // // //             children: [
// // // // // // // // //               _colorBox(Colors.white),
// // // // // // // // //               _colorBox(Colors.grey.shade200),
// // // // // // // // //               _colorBox(Color(0xff57515B)),
// // // // // // // // //               _colorBox(Color(0xff4D5463)),
// // // // // // // // //               _colorBox(Color(0xff2E3A4B)),
// // // // // // // // //               _colorBox(Color(0xff334359)),
// // // // // // // // //               _colorBox(Color(0xff885F47)),
// // // // // // // // //               _colorBox(Colors.black),
// // // // // // // // //               _colorBox(Color(0xff2F3E4C)),
// // // // // // // // //             ],
// // // // // // // // //           ),
// // // // // // // // //           const SizedBox(height: 40),

// // // // // // // // //           ///----------------------  أزرار التالي / السابق  ----------------------
// // // // // // // // //           Row(
// // // // // // // // //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
// // // // // // // // //             children: [_prevBtn(), _nextBtn()],
// // // // // // // // //           ),
// // // // // // // // //           const SizedBox(height: 40),
// // // // // // // // //         ],
// // // // // // // // //       ),
// // // // // // // // //     );
// // // // // // // // //   }

// // // // // // // // //   //=========================== عنصر اختيار الصنف =============================
// // // // // // // // //   Widget _itemBox({String? image, required String title}) {
// // // // // // // // //     return Container(
// // // // // // // // //       width: 105,
// // // // // // // // //       height: 165,
// // // // // // // // //       decoration: BoxDecoration(
// // // // // // // // //         borderRadius: BorderRadius.circular(12),
// // // // // // // // //         border: Border.all(color: Colors.grey.shade400, width: 1),
// // // // // // // // //       ),
// // // // // // // // //       child: Column(
// // // // // // // // //         mainAxisAlignment: MainAxisAlignment.center,
// // // // // // // // //         children: [
// // // // // // // // //           // Image.network(image, width: 85, height: 105, fit: BoxFit.cover),
// // // // // // // // //           Expanded(
// // // // // // // // //             child: Container(
// // // // // // // // //               decoration: const BoxDecoration(
// // // // // // // // //                 image: DecorationImage(
// // // // // // // // //                   image: AssetImage('assets/images/thobe2.png'),
// // // // // // // // //                 ),
// // // // // // // // //               ),
// // // // // // // // //             ),
// // // // // // // // //           ),
// // // // // // // // //           const SizedBox(height: 8),
// // // // // // // // //           Text(
// // // // // // // // //             title,
// // // // // // // // //             style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
// // // // // // // // //           ),
// // // // // // // // //           const SizedBox(height: 8),
// // // // // // // // //         ],
// // // // // // // // //       ),
// // // // // // // // //     );
// // // // // // // // //   }

// // // // // // // // //   //=========================== عنصر اختيار القماش ============================
// // // // // // // // //   Widget _fabricBox({String? image, required String title}) {
// // // // // // // // //     return Container(
// // // // // // // // //       width: 105,
// // // // // // // // //       height: 165,
// // // // // // // // //       decoration: BoxDecoration(
// // // // // // // // //         borderRadius: BorderRadius.circular(12),
// // // // // // // // //         border: Border.all(color: Colors.grey.shade400, width: 1),
// // // // // // // // //       ),
// // // // // // // // //       child: Column(
// // // // // // // // //         children: [
// // // // // // // // //           Expanded(
// // // // // // // // //             child: Container(
// // // // // // // // //               decoration: const BoxDecoration(
// // // // // // // // //                 image: DecorationImage(
// // // // // // // // //                   image: AssetImage('assets/images/thobe2.png'),
// // // // // // // // //                 ),
// // // // // // // // //               ),
// // // // // // // // //             ),
// // // // // // // // //           ),
// // // // // // // // //           Container(
// // // // // // // // //             height: 45,
// // // // // // // // //             alignment: Alignment.center,
// // // // // // // // //             child: Text(
// // // // // // // // //               title,
// // // // // // // // //               style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
// // // // // // // // //             ),
// // // // // // // // //           ),
// // // // // // // // //         ],
// // // // // // // // //       ),
// // // // // // // // //     );
// // // // // // // // //   }

// // // // // // // // //   //=========================== لون القماش ============================
// // // // // // // // //   Widget _colorBox(Color c) {
// // // // // // // // //     return Container(
// // // // // // // // //       width: 40,
// // // // // // // // //       height: 40,
// // // // // // // // //       decoration: BoxDecoration(
// // // // // // // // //         color: c,
// // // // // // // // //         borderRadius: BorderRadius.circular(8),
// // // // // // // // //         border: Border.all(color: Colors.grey.shade400),
// // // // // // // // //       ),
// // // // // // // // //     );
// // // // // // // // //   }

// // // // // // // // //   //=========================== زر السابق ============================
// // // // // // // // //   Widget _prevBtn() {
// // // // // // // // //     return Container(
// // // // // // // // //       width: 120,
// // // // // // // // //       height: 45,
// // // // // // // // //       decoration: BoxDecoration(
// // // // // // // // //         borderRadius: BorderRadius.circular(10),
// // // // // // // // //         border: Border.all(color: Colors.grey.shade500),
// // // // // // // // //       ),
// // // // // // // // //       child: const Center(
// // // // // // // // //         child: Text(
// // // // // // // // //           "السابق",
// // // // // // // // //           style: TextStyle(color: Colors.black, fontSize: 16),
// // // // // // // // //         ),
// // // // // // // // //       ),
// // // // // // // // //     );
// // // // // // // // //   }

// // // // // // // // //   //=========================== زر التالي ============================
// // // // // // // // //   Widget _nextBtn() {
// // // // // // // // //     return Container(
// // // // // // // // //       width: 120,
// // // // // // // // //       height: 45,
// // // // // // // // //       decoration: BoxDecoration(
// // // // // // // // //         borderRadius: BorderRadius.circular(10),
// // // // // // // // //         color: Colors.green,
// // // // // // // // //       ),
// // // // // // // // //       child: const Center(
// // // // // // // // //         child: Text(
// // // // // // // // //           "التالي",
// // // // // // // // //           style: TextStyle(color: Colors.white, fontSize: 16),
// // // // // // // // //         ),
// // // // // // // // //       ),
// // // // // // // // //     );
// // // // // // // // //   }
// // // // // // // // // }

// // // // // // // // // // import 'package:flutter/material.dart';
// // // // // // // // // // import 'package:tailoring/src/core/widgets/app_bars/custom_app_bar.dart';

// // // // // // // // // // class CategorySelectionPage extends StatelessWidget {
// // // // // // // // // //   const CategorySelectionPage({super.key});

// // // // // // // // // //   @override
// // // // // // // // // //   Widget build(BuildContext context) {
// // // // // // // // // //     return Directionality(
// // // // // // // // // //       textDirection: TextDirection.rtl,
// // // // // // // // // //       child: Scaffold(
// // // // // // // // // //         appBar: customAppBarWidget(title: "إضافة قياس جديد"),

// // // // // // // // // //         body: SingleChildScrollView(
// // // // // // // // // //           physics: const BouncingScrollPhysics(),
// // // // // // // // // //           padding: const EdgeInsets.symmetric(horizontal: 20),
// // // // // // // // // //           child: Column(
// // // // // // // // // //             crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // //             children: [
// // // // // // // // // //               ///----------------------  STEP BAR  --------------------------
// // // // // // // // // //               const SizedBox(height: 10),
// // // // // // // // // //               Row(
// // // // // // // // // //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
// // // // // // // // // //                 children: List.generate(5, (index) {
// // // // // // // // // //                   final isActive = index == 0;
// // // // // // // // // //                   return CircleAvatar(
// // // // // // // // // //                     radius: 17,
// // // // // // // // // //                     backgroundColor: isActive ? Colors.green : Colors.grey[400],
// // // // // // // // // //                     child: Text(
// // // // // // // // // //                       "${index + 1}",
// // // // // // // // // //                       style: const TextStyle(color: Colors.white),
// // // // // // // // // //                     ),
// // // // // // // // // //                   );
// // // // // // // // // //                 }),
// // // // // // // // // //               ),
// // // // // // // // // //               const SizedBox(height: 30),

// // // // // // // // // //               ///----------------------  اختيار الصنف  ----------------------
// // // // // // // // // //               const Text(
// // // // // // // // // //                 "اختيار الصنف",
// // // // // // // // // //                 style: TextStyle(
// // // // // // // // // //                   fontSize: 18,
// // // // // // // // // //                   fontWeight: FontWeight.bold,
// // // // // // // // // //                   color: Colors.grey,
// // // // // // // // // //                 ),
// // // // // // // // // //               ),
// // // // // // // // // //               const SizedBox(height: 15),

// // // // // // // // // //               Row(
// // // // // // // // // //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
// // // // // // // // // //                 children: [
// // // // // // // // // //                   _itemBox(
// // // // // // // // // //                     // image: "https://i.ibb.co/SR8hZL1/kid.png",
// // // // // // // // // //                     title: "ثوب ولادي",
// // // // // // // // // //                   ),
// // // // // // // // // //                   _itemBox(
// // // // // // // // // //                     // image: "https://i.ibb.co/8z2cVdP/man-dark.png",
// // // // // // // // // //                     title: "ثوب شيوخ",
// // // // // // // // // //                   ),
// // // // // // // // // //                   _itemBox(
// // // // // // // // // //                     // image: "https://i.ibb.co/PZw7g4h/youth.png",
// // // // // // // // // //                     title: "ثوب شبابي",
// // // // // // // // // //                   ),
// // // // // // // // // //                 ],
// // // // // // // // // //               ),

// // // // // // // // // //               const SizedBox(height: 35),

// // // // // // // // // //               ///----------------------  اختيار القماش  ----------------------
// // // // // // // // // //               const Text(
// // // // // // // // // //                 "اختيار القماش",
// // // // // // // // // //                 style: TextStyle(
// // // // // // // // // //                   fontSize: 18,
// // // // // // // // // //                   fontWeight: FontWeight.bold,
// // // // // // // // // //                   color: Colors.grey,
// // // // // // // // // //                 ),
// // // // // // // // // //               ),
// // // // // // // // // //               const SizedBox(height: 15),

// // // // // // // // // //               Row(
// // // // // // // // // //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
// // // // // // // // // //                 children: [
// // // // // // // // // //                   _fabricBox(
// // // // // // // // // //                     // image: "https://i.ibb.co/CBW9Hq6/fab1.jpg",
// // // // // // // // // //                     title: "سنجا لين شتوي",
// // // // // // // // // //                   ),
// // // // // // // // // //                   _fabricBox(
// // // // // // // // // //                     // image: "https://i.ibb.co/nP3kv4p/fab2.jpg",
// // // // // // // // // //                     title: "قطن ناعم صيفي",
// // // // // // // // // //                   ),
// // // // // // // // // //                   _fabricBox(
// // // // // // // // // //                     // image: "https://i.ibb.co/j3Kyj2h/fab3.jpg",
// // // // // // // // // //                     title: "تويسند لين صيفي",
// // // // // // // // // //                   ),
// // // // // // // // // //                 ],
// // // // // // // // // //               ),

// // // // // // // // // //               const SizedBox(height: 35),

// // // // // // // // // //               ///----------------------  اختيار لون القماش  ----------------------
// // // // // // // // // //               const Text(
// // // // // // // // // //                 "اختيار لون القماش",
// // // // // // // // // //                 style: TextStyle(
// // // // // // // // // //                   fontSize: 18,
// // // // // // // // // //                   fontWeight: FontWeight.bold,
// // // // // // // // // //                   color: Colors.grey,
// // // // // // // // // //                 ),
// // // // // // // // // //               ),
// // // // // // // // // //               const SizedBox(height: 15),

// // // // // // // // // //               Wrap(
// // // // // // // // // //                 spacing: 12,
// // // // // // // // // //                 children: [
// // // // // // // // // //                   _colorBox(Colors.white),
// // // // // // // // // //                   _colorBox(Colors.grey.shade200),
// // // // // // // // // //                   _colorBox(Color(0xff57515B)),
// // // // // // // // // //                   _colorBox(Color(0xff4D5463)),
// // // // // // // // // //                   _colorBox(Color(0xff2E3A4B)),
// // // // // // // // // //                   _colorBox(Color(0xff334359)),
// // // // // // // // // //                   _colorBox(Color(0xff885F47)),
// // // // // // // // // //                   _colorBox(Colors.black),
// // // // // // // // // //                   _colorBox(Color(0xff2F3E4C)),
// // // // // // // // // //                 ],
// // // // // // // // // //               ),

// // // // // // // // // //               const SizedBox(height: 40),

// // // // // // // // // //               ///----------------------  أزرار التالي / السابق  ----------------------
// // // // // // // // // //               Row(
// // // // // // // // // //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
// // // // // // // // // //                 children: [_prevBtn(), _nextBtn()],
// // // // // // // // // //               ),

// // // // // // // // // //               const SizedBox(height: 40),
// // // // // // // // // //             ],
// // // // // // // // // //           ),
// // // // // // // // // //         ),
// // // // // // // // // //       ),
// // // // // // // // // //     );
// // // // // // // // // //   }

// // // // // // // // // //   //=========================== عنصر اختيار الصنف =============================
// // // // // // // // // //   Widget _itemBox({String? image, required String title}) {
// // // // // // // // // //     return Container(
// // // // // // // // // //       width: 105,
// // // // // // // // // //       height: 165,
// // // // // // // // // //       decoration: BoxDecoration(
// // // // // // // // // //         borderRadius: BorderRadius.circular(12),
// // // // // // // // // //         border: Border.all(color: Colors.grey.shade400, width: 1),
// // // // // // // // // //       ),
// // // // // // // // // //       child: Column(
// // // // // // // // // //         mainAxisAlignment: MainAxisAlignment.center,
// // // // // // // // // //         children: [
// // // // // // // // // //           // Image.network(image, width: 85, height: 105, fit: BoxFit.cover),
// // // // // // // // // //           Expanded(
// // // // // // // // // //             child: Container(
// // // // // // // // // //               decoration: const BoxDecoration(
// // // // // // // // // //                 image: DecorationImage(
// // // // // // // // // //                   image: AssetImage('assets/images/thobe2.png'),
// // // // // // // // // //                 ),
// // // // // // // // // //               ),
// // // // // // // // // //             ),
// // // // // // // // // //           ),
// // // // // // // // // //           const SizedBox(height: 8),
// // // // // // // // // //           Text(
// // // // // // // // // //             title,
// // // // // // // // // //             style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
// // // // // // // // // //           ),
// // // // // // // // // //         ],
// // // // // // // // // //       ),
// // // // // // // // // //     );
// // // // // // // // // //   }

// // // // // // // // // //   //=========================== عنصر اختيار القماش ============================
// // // // // // // // // //   Widget _fabricBox({String? image, required String title}) {
// // // // // // // // // //     return Container(
// // // // // // // // // //       width: 105,
// // // // // // // // // //       height: 165,
// // // // // // // // // //       decoration: BoxDecoration(
// // // // // // // // // //         borderRadius: BorderRadius.circular(12),
// // // // // // // // // //         border: Border.all(color: Colors.grey.shade400, width: 1),
// // // // // // // // // //       ),
// // // // // // // // // //       child: Column(
// // // // // // // // // //         children: [
// // // // // // // // // //           Expanded(
// // // // // // // // // //             child: Container(
// // // // // // // // // //               decoration: const BoxDecoration(
// // // // // // // // // //                 image: DecorationImage(
// // // // // // // // // //                   image: AssetImage('assets/images/thobe2.png'),
// // // // // // // // // //                 ),
// // // // // // // // // //               ),
// // // // // // // // // //             ),
// // // // // // // // // //           ),
// // // // // // // // // //           Container(
// // // // // // // // // //             height: 45,
// // // // // // // // // //             alignment: Alignment.center,
// // // // // // // // // //             child: Text(
// // // // // // // // // //               title,
// // // // // // // // // //               style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
// // // // // // // // // //             ),
// // // // // // // // // //           ),
// // // // // // // // // //         ],
// // // // // // // // // //       ),
// // // // // // // // // //     );
// // // // // // // // // //   }

// // // // // // // // // //   //=========================== لون القماش ============================
// // // // // // // // // //   Widget _colorBox(Color c) {
// // // // // // // // // //     return Container(
// // // // // // // // // //       width: 40,
// // // // // // // // // //       height: 40,
// // // // // // // // // //       decoration: BoxDecoration(
// // // // // // // // // //         color: c,
// // // // // // // // // //         borderRadius: BorderRadius.circular(8),
// // // // // // // // // //         border: Border.all(color: Colors.grey.shade400),
// // // // // // // // // //       ),
// // // // // // // // // //     );
// // // // // // // // // //   }

// // // // // // // // // //   //=========================== زر السابق ============================
// // // // // // // // // //   Widget _prevBtn() {
// // // // // // // // // //     return Container(
// // // // // // // // // //       width: 120,
// // // // // // // // // //       height: 45,
// // // // // // // // // //       decoration: BoxDecoration(
// // // // // // // // // //         borderRadius: BorderRadius.circular(10),
// // // // // // // // // //         border: Border.all(color: Colors.grey.shade500),
// // // // // // // // // //       ),
// // // // // // // // // //       child: const Center(
// // // // // // // // // //         child: Text(
// // // // // // // // // //           "السابق",
// // // // // // // // // //           style: TextStyle(color: Colors.black, fontSize: 16),
// // // // // // // // // //         ),
// // // // // // // // // //       ),
// // // // // // // // // //     );
// // // // // // // // // //   }

// // // // // // // // // //   //=========================== زر التالي ============================
// // // // // // // // // //   Widget _nextBtn() {
// // // // // // // // // //     return Container(
// // // // // // // // // //       width: 120,
// // // // // // // // // //       height: 45,
// // // // // // // // // //       decoration: BoxDecoration(
// // // // // // // // // //         borderRadius: BorderRadius.circular(10),
// // // // // // // // // //         color: Colors.green,
// // // // // // // // // //       ),
// // // // // // // // // //       child: const Center(
// // // // // // // // // //         child: Text(
// // // // // // // // // //           "التالي",
// // // // // // // // // //           style: TextStyle(color: Colors.white, fontSize: 16),
// // // // // // // // // //         ),
// // // // // // // // // //       ),
// // // // // // // // // //     );
// // // // // // // // // //   }
// // // // // // // // // // }

// // // // // // // // // // // import 'package:flutter/material.dart';

// // // // // // // // // // // class NewMeasurementPage extends StatelessWidget {
// // // // // // // // // // //   const NewMeasurementPage({super.key});

// // // // // // // // // // //   @override
// // // // // // // // // // //   Widget build(BuildContext context) {
// // // // // // // // // // //     return const Placeholder();
// // // // // // // // // // //   }
// // // // // // // // // // // }
