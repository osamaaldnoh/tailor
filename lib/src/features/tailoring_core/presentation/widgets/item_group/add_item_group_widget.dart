import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tailoring/src/core/enums/button_variant.dart';
import 'package:tailoring/src/core/enums/item_group_type.dart';
import 'package:tailoring/src/core/enums/status.dart';
import 'package:tailoring/src/core/extensions/context_extensions.dart';
import 'package:tailoring/src/core/extensions/style_context.dart';
import 'package:tailoring/src/core/widgets/buttons/custom_button.dart';
import 'package:tailoring/src/core/widgets/dialogs/app_massege.dart';
import 'package:tailoring/src/core/widgets/inputs/custom_dropdown.dart';
import 'package:tailoring/src/core/widgets/inputs/ds_input_field.dart';
import 'package:tailoring/src/core/widgets/labeled_checkbox_widget.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/item_group_entity.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/item_group/item_group_controller.dart';

class AddItemGroupWidget extends StatelessWidget {
  final ItemGroupEntity? itemGroup;
  final bool isEditing;

  const AddItemGroupWidget({super.key, this.itemGroup, this.isEditing = false});

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.85,
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(12),
            topRight: Radius.circular(12),
          ),
          color: context.background,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [_buildHeader(context), _buildContent()],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 12),
        // Drag handle
        Container(
          width: 40,
          height: 4,
          decoration: BoxDecoration(
            color: context.outlineColor.withOpacity(0.4),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(height: 16),
        // Title
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Text(
                isEditing ? "تعديل المجموعة" : "إضافة مجموعة جديدة",
                style: context.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Divider(
          height: 1,
          thickness: 1,
          color: context.outlineColor.withOpacity(0.2),
        ),
      ],
    );
  }

  Widget _buildContent() {
    return Flexible(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: ItemGroupForm(isEditing: isEditing, itemGroup: itemGroup),
      ),
    );
  }
}

class ItemGroupForm extends StatefulWidget {
  final bool isEditing;
  final ItemGroupEntity? itemGroup;

  const ItemGroupForm({super.key, required this.isEditing, this.itemGroup});

  @override
  State<ItemGroupForm> createState() => _ItemGroupFormState();
}

class _ItemGroupFormState extends State<ItemGroupForm> {
  final ItemGroupController _controller = Get.find<ItemGroupController>();
  late final TextEditingController _groupNameController;
  late final TextEditingController _descriptionController;

  final Rx<ItemGroupType> _groupType = Rx<ItemGroupType>(ItemGroupType.sub);
  final Rx<int?> _parentId = Rx<int?>(null);
  final Rx<bool> _isActive = Rx<bool>(true);
  final RxList<ItemGroupEntity> _parentGroups = RxList<ItemGroupEntity>([]);

  @override
  void initState() {
    super.initState();
    _groupNameController = TextEditingController();
    _descriptionController = TextEditingController();
    _initializeForm();
  }

  @override
  void dispose() {
    _groupNameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _initializeForm() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadParentGroups();
      _populateFormData();
    });
  }

  void _loadParentGroups() {
    try {
      _parentGroups.value =
          _controller.itemGroups
              .where(
                (group) =>
                    group.parent == null &&
                    group.id != widget.itemGroup?.id &&
                    group.status == true,
              )
              .toList();
    } catch (e) {
      _parentGroups.value = [];
    }
  }

  void _populateFormData() {
    if (widget.itemGroup != null) {
      final itemGroup = widget.itemGroup!;

      _groupNameController.text = itemGroup.name;
      _descriptionController.text = itemGroup.note ?? '';
      _isActive.value = itemGroup.status;

      final type = ItemGroupTypeUtils.parse(itemGroup.type);
      _groupType.value = type ?? ItemGroupType.sub;

      if (type == ItemGroupType.sub && itemGroup.parent != null) {
        _parentId.value = itemGroup.parent;
      } else {
        _parentId.value = null;
      }
    } else {
      // القيم الافتراضية للعنصر الجديد
      _groupNameController.clear();
      _descriptionController.clear();
      _isActive.value = true;
      _groupType.value = ItemGroupType.sub;
      _parentId.value = null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: 16),

        /// اسم المجموعة
        DSInputField(
          title: 'اسم المجموعة *',
          hint: 'أدخل اسم المجموعة',
          controller: _groupNameController,
        ),

        const SizedBox(height: 16),

        /// التصنيف الأب (يظهر فقط للمجموعات الفرعية)
        Obx(() {
          if (_groupType.value == ItemGroupType.main) return const SizedBox();

          return Column(
            children: [
              CustomDropdown<ItemGroupEntity?>(
                title: 'التصنيف الأب *',
                hint: 'اختر المجموعة الرئيسية',
                value:
                    _parentId.value == null
                        ? null
                        : _parentGroups.firstWhereOrNull(
                          (e) => e.id == _parentId.value,
                        ),
                items: [null, ..._parentGroups],
                itemBuilder: (item) => item?.name ?? 'اختر مجموعة',
                onChanged: (value) {
                  _parentId.value = value?.id;
                },
              ),
              if (_parentGroups.isEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    'لا توجد مجموعات رئيسية متاحة',
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                ),
            ],
          );
        }),

        const SizedBox(height: 16),

        /// الوصف
        DSInputField(
          title: 'الوصف',
          hint: 'أدخل وصفاً (اختياري)',
          controller: _descriptionController,
          maxLines: 3,
        ),

        const SizedBox(height: 16),

        /// الحالة والنوع
        Row(
          children: [
            /// الحالة (نشط/غير نشط)
            Obx(
              () => Expanded(
                child: LabeledCheckbox(
                  value: _isActive.value,
                  label: 'نشط',
                  onChanged: (value) => _isActive.value = value,
                ),
              ),
            ),

            const SizedBox(width: 12),

            /// النوع (رئيسي/فرعي)
            Obx(
              () => Expanded(
                child: LabeledCheckbox(
                  value: _groupType.value == ItemGroupType.main,
                  label: 'مجموعة رئيسية',
                  onChanged: (value) {
                    final newType = ItemGroupTypeUtils.fromBool(value);
                    _groupType.value = newType;

                    // إذا تحولت إلى مجموعة رئيسية، قم بإزالة المجموعة الأب
                    if (newType == ItemGroupType.main) {
                      _parentId.value = null;
                    }
                  },
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 24),

        /// أزرار الحفظ والإلغاء
        Row(
          children: [
            Expanded(
              flex: 2,
              child: DSButton(
                label: widget.isEditing ? 'تحديث' : 'حفظ',
                // isLoading: _controller.status == Status.loading,
                onPressed: _validateAndSave,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: DSButton(
                variant: DSButtonVariant.secondary,
                label: 'إلغاء',
                onPressed: () => Get.back(),
                // disabled: _controller.status == Status.loading,
              ),
            ),
          ],
        ),

        const SizedBox(height: 8),
      ],
    );
  }

  Future<void> _validateAndSave() async {
    // التحقق من صحة البيانات
    if (!_validateForm()) return;

    // إنشاء الكيان
    final entity = ItemGroupEntity(
      id: widget.isEditing ? widget.itemGroup!.id : null,
      name: _groupNameController.text.trim(),
      note:
          _descriptionController.text.trim().isEmpty
              ? ""
              : _descriptionController.text.trim(),
      type: ItemGroupTypeUtils.toCode(_groupType.value),
      parent: _groupType.value == ItemGroupType.main ? null : _parentId.value,
      status: _isActive.value,
      createdAt:
          widget.isEditing
              ? widget.itemGroup!.createdAt
              : DateTime.now().toIso8601String(),
      updatedAt: widget.isEditing ? DateTime.now().toIso8601String() : null,
    );

    // حفظ البيانات
    final success = await _controller.addOrUpdateItemGroup(
      isEditing: widget.isEditing,
      itemGroup: entity,
    );

    if (success && mounted) {
      Get.back();
    }
  }

  bool _validateForm() {
    // التحقق من الاسم
    final name = _groupNameController.text.trim();
    if (name.isEmpty) {
      MessageServiceProvider.snackBar(
        toastType: ToastType.error,
        message: 'يرجى إدخال اسم المجموعة',
      );
      return false;
    }

    // التحقق من طول الاسم
    if (name.length < 2) {
      MessageServiceProvider.snackBar(
        toastType: ToastType.error,
        message: 'اسم المجموعة يجب أن يكون على الأقل حرفين',
      );
      return false;
    }

    // التحقق من المجموعة الأب للمجموعات الفرعية
    if (_groupType.value == ItemGroupType.sub) {
      if (_parentId.value == null || _parentId.value == 0) {
        MessageServiceProvider.snackBar(
          toastType: ToastType.error,
          message: 'يجب اختيار المجموعة الرئيسية للمجموعة الفرعية',
        );
        return false;
      }

      // التحقق من أن المجموعة الأب موجودة في القائمة
      final parentExists = _parentGroups.any(
        (group) => group.id == _parentId.value,
      );
      if (!parentExists) {
        MessageServiceProvider.snackBar(
          toastType: ToastType.error,
          message: 'المجموعة الرئيسية المحددة غير متاحة',
        );
        return false;
      }
    }

    return true;
  }
}
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:tailoring/src/core/enums/button_variant.dart';
// import 'package:tailoring/src/core/enums/item_group_type.dart';
// import 'package:tailoring/src/core/enums/status.dart';
// import 'package:tailoring/src/core/extensions/context_extensions.dart';
// import 'package:tailoring/src/core/extensions/style_context.dart';
// import 'package:tailoring/src/core/widgets/buttons/custom_button.dart';
// import 'package:tailoring/src/core/widgets/dialogs/app_massege.dart';
// import 'package:tailoring/src/core/widgets/inputs/custom_dropdown.dart';
// import 'package:tailoring/src/core/widgets/inputs/ds_input_field.dart';
// import 'package:tailoring/src/core/widgets/labeled_checkbox_widget.dart';
// import 'package:tailoring/src/features/tailoring_core/domain/entities/item_group_entity.dart';
// import 'package:tailoring/src/features/tailoring_core/presentation/getX/item_group/item_group_controller.dart';

// class AddItemGroupWidget extends StatelessWidget {
//   final ItemGroupEntity? itemGroup;
//   final bool isEditing;

//   const AddItemGroupWidget({super.key, this.itemGroup, this.isEditing = false});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       constraints: BoxConstraints(
//         maxHeight: MediaQuery.of(context).size.height * 0.85,
//       ),
//       decoration: BoxDecoration(
//         borderRadius: const BorderRadius.only(
//           topLeft: Radius.circular(12),
//           topRight: Radius.circular(12),
//         ),
//         color: context.background,
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           // Header with drag handle
//           _buildHeader(context),
//           // Content with smart scrolling
//           _buildContent(),
//         ],
//       ),
//     );
//   }

//   Widget _buildHeader(BuildContext context) {
//     return Column(
//       children: [
//         const SizedBox(height: 12),
//         // Drag handle
//         Container(
//           width: 40,
//           height: 4,
//           decoration: BoxDecoration(
//             color: context.outlineColor.withOpacity(0.4),
//             borderRadius: BorderRadius.circular(2),
//           ),
//         ),
//         const SizedBox(height: 16),
//         // Title
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16),
//           child: Row(
//             children: [
//               Text(
//                 isEditing ? "تعديل المجموعة" : "إضافة مجموعة جديدة",
//                 style: context.titleMedium?.copyWith(
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ],
//           ),
//         ),
//         const SizedBox(height: 8),
//       ],
//     );
//   }

//   Widget _buildContent() {
//     return Flexible(
//       child: SingleChildScrollView(
//         physics: const ClampingScrollPhysics(),
//         padding: const EdgeInsets.symmetric(horizontal: 16),
//         child: Padding(
//           padding: const EdgeInsets.only(bottom: 16),
//           child: _BuildForm(isEditing: isEditing, itemGroup: itemGroup),
//         ),
//       ),
//     );
//   }
// }

// class _BuildForm extends StatelessWidget {
//   final bool isEditing;
//   final ItemGroupEntity? itemGroup;
//   final ItemGroupController controller = Get.find<ItemGroupController>();

//   final TextEditingController groupNameController = TextEditingController();
//   final TextEditingController descriptionController = TextEditingController();

//   _BuildForm({required this.isEditing, this.itemGroup});

//   final Rxn<ItemGroupType> groupType = Rxn<ItemGroupType>();

//   final Rx<int> parentId = 0.obs;
//   final Rx<bool> isActive = false.obs;

//   List<ItemGroupEntity> parentGroups = <ItemGroupEntity>[];

//   @override
//   Widget build(BuildContext context) {
//     parentGroups =
//         controller.itemGroups
//             .where((e) => e.parent == null && e.id != itemGroup?.id)
//             .toList();
//     isActive.value = itemGroup?.status ?? true;
//     parentId.value = itemGroup?.parent ?? 0;
//     groupType.value = ItemGroupTypeUtils.parse(itemGroup?.type);
//     groupNameController.text = itemGroup?.name ?? "";
//     descriptionController.text = itemGroup?.note ?? '';
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         /// اسم المجموعة
//         DSInputField(
//           title: 'اسم المجموعة *',
//           hint: 'أدخل اسم المجموعة',
//           controller: groupNameController,
//           onChanged: (value) => groupNameController.text = value,
//         ),

//         const SizedBox(height: 12),

//         /// التصنيف الأب
//         Obx(
//           () =>
//               groupType.value == ItemGroupType.sub
//                   ? CustomDropdown<ItemGroupEntity?>(
//                     title: 'التصنيف الأب',
//                     hint: '',
//                     value:
//                         parentId.value == 0
//                             ? null
//                             : parentGroups.firstWhere(
//                               (e) => e.id == parentId.value,
//                               orElse: () => ItemGroupEntity.empty(),
//                             ),
//                     items: [null, ...parentGroups],
//                     itemBuilder: (item) => item == null ? '' : item.name,
//                     onChanged: (value) {
//                       parentId.value = value?.id ?? 0;
//                     },
//                   )
//                   : const SizedBox(),
//         ),

//         const SizedBox(height: 12),

//         /// الوصف
//         DSInputField(
//           title: 'الوصف',
//           hint: 'أدخل وصفاً',
//           controller: descriptionController,
//           maxLines: 3,
//         ),

//         const SizedBox(height: 12),

//         /// الحالة
//         Row(
//           children: [
//             Obx(
//               () => Expanded(
//                 child: LabeledCheckbox(
//                   value: isActive.value,
//                   label: 'نشط',
//                   onChanged: (v) => isActive.value = v,
//                 ),
//               ),
//             ),
//             SizedBox(width: 8),

//             /// مجموعة رئيسية؟
//             Obx(
//               () => Expanded(
//                 child: LabeledCheckbox(
//                   value: ItemGroupTypeUtils.toBool(
//                     groupType.value ?? ItemGroupType.sub,
//                   ),
//                   label: 'مجموعة رئيسية',
//                   onChanged: (val) {
//                     groupType.value = ItemGroupTypeUtils.fromBool(val);
//                     if (groupType.value == ItemGroupType.main) {
//                       parentId.value = 0;
//                     }
//                   },
//                 ),
//               ),
//             ),
//           ],
//         ),

//         const SizedBox(height: 20),

//         Row(
//           children: [
//             Expanded(
//               flex: 2,
//               child: DSButton(
//                 label: isEditing ? 'تحديث' : 'حفظ',
//                 onPressed:
//                     () => _save(
//                       groupNameController.text,
//                       descriptionController.text,
//                       groupType.value ?? ItemGroupType.sub,
//                       parentId.value,
//                       isActive.value ?? false,
//                     ),
//               ),
//             ),
//             const SizedBox(width: 8),
//             Expanded(
//               child: DSButton(
//                 variant: DSButtonVariant.secondary,
//                 label: 'إلغاء',
//                 onPressed: () => Get.back(),
//               ),
//             ),
//           ],
//         ),
//       ],
//     );
//   }

//   Future<void> _save(
//     String name,
//     String description,
//     ItemGroupType type,
//     int? parentId,
//     bool isActive,
//   ) async {
//     // 1️⃣ التحقق من الاسم
//     if (name.trim().isEmpty) {
//       MessageServiceProvider.snackBar(
//         toastType: ToastType.error,
//         message: 'يرجى إدخال اسم المجموعة',
//       );
//       print("name: $name");
//       return;
//     }

//     // 2️⃣ التحقق من اختيار المجموعة الأب إذا كان النوع فرعي
//     if (type == ItemGroupType.sub || parentId == null) {
//       MessageServiceProvider.snackBar(
//         toastType: ToastType.error,
//         message: 'يجب تحديد المجموعة الأب',
//       );
//       print("name: $name");
//       print("description: $description");
//       print("type: $type");
//       print("parentId: $parentId");
//       print("isActive: $isActive");
//       return;
//     }

//     // 3️⃣ إنشاء الكيان
//     final entity = ItemGroupEntity(
//       id: isEditing ? itemGroup!.id : null,
//       name: name.trim(),
//       note: description.trim(),
//       type: ItemGroupTypeUtils.toCode(type), // main = 1 , sub = 0
//       parent: type == ItemGroupType.main ? null : parentId,
//       status: isActive,
//       createdAt: isEditing ? itemGroup!.createdAt : DateTime.now().toString(),
//       updatedAt: isEditing ? DateTime.now().toString() : null,
//     );

//     // 4️⃣ حفظ البيانات
//     final success = await controller.addOrUpdateItemGroup(
//       isEditing: isEditing,
//       itemGroup: entity,
//     );

//     if (success) Get.back();
//   }
// }


// class _BuildForm extends StatelessWidget {
//   final bool isEditing;
//   final ItemGroupEntity? itemGroup;
//   final ItemGroupController controller = Get.find<ItemGroupController>();

//   _BuildForm({required this.isEditing, this.itemGroup});

//   @override
//   Widget build(BuildContext context) {
//     final groupName = (itemGroup?.name ?? '').obs;
//     final description = (itemGroup?.note ?? '').obs;
//     final RxString type = (itemGroup?.type.toString() ?? '').obs;
//     final parentId = (itemGroup?.parent ?? 0).obs;
//     final isActive = (itemGroup?.status ?? true).obs;

//     // بيانات نموذجية - استبدلها ببيانات حقيقية من الـ controller
//     final availableTypes = ['ملابس', 'أقمشة', 'إكسسوارات'];
//     final parentGroups = [
//       {'id': 0, 'name': 'لا يوجد'},
//       {'id': 1, 'name': 'ملابس رجالية'},
//       {'id': 2, 'name': 'ملابس نسائية'},
//     ];

//     return Column(
//       mainAxisSize: MainAxisSize.min,
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         // اسم المجموعة
//         Obx(
//           () => DSInputField(
//             title: 'اسم المجموعة *',
//             hint: 'أدخل اسم المجموعة',
//             initialValue: groupName.value,
//             onChanged: (value) => groupName.value = value,
//           ),
//         ),

//         Row(
//           children: [
//             // النوع
//             Expanded(
//               flex: 1,
//               child: Obx(
//                 () => CustomDropdown<String>(
//                   items: availableTypes,
//                   value: type.value.isEmpty ? '' : type.value,
//                   onChanged: (value) => type.value = value ?? '',
//                   itemBuilder: (item) => item,
//                   title: 'النوع *',
//                   hint: 'اختر النوع',
//                 ),
//               ),
//             ),

//             const SizedBox(width: 10),

//             // التصنيف الأب
//             Expanded(
//               flex: 1,
//               child: Obx(
//                 () => CustomDropdown<String>(
//                   items: parentGroups.map((e) => e['name'] as String).toList(),
//                   value:
//                       parentId.value == 0
//                           ? null
//                           : parentGroups.firstWhere(
//                                 (e) => e['id'] == parentId.value,
//                               )['name']
//                               as String,
//                   onChanged: (value) {
//                     if (value != null) {
//                       final selected = parentGroups.firstWhere(
//                         (e) => e['name'] == value,
//                       );
//                       parentId.value = selected['id'] as int;
//                     }
//                   },
//                   itemBuilder: (item) => item,
//                   title: 'التصنيف الأب',
//                   hint: 'اختر التصنيف الأب',
//                 ),
//               ),
//             ),
//           ],
//         ),

//         // باقي الحقول...
//         Obx(
//           () => DSInputField(
//             title: 'الوصف',
//             hint: 'أدخل وصفاً',
//             initialValue: description.value,
//             onChanged: (value) => description.value = value,
//             maxLines: 3,
//           ),
//         ),

//         const SizedBox(height: 10),

//         Obx(
//           () => LabeledCheckbox(
//             value: isActive.value,
//             label: 'الحالة',
//             onChanged: (val) => isActive.value = val ?? false,
//           ),
//         ),

//         const SizedBox(height: 16),

//         // أزرار الحفظ
//         Row(
//           children: [
//             Expanded(
//               flex: 2,
//               child: DSButton(
//                 onPressed:
//                     () => _saveItemGroup(
//                       groupName.value,
//                       description.value,
//                       type.value,
//                       parentId.value,
//                       isActive.value,
//                     ),
//                 label: isEditing ? "تحديث" : "حفظ",
//               ),
//             ),
//             const SizedBox(width: 8),
//             Expanded(
//               child: DSButton(
//                 variant: DSButtonVariant.secondary,
//                 onPressed: () => Get.back(),
//                 label: "إلغاء",
//               ),
//             ),
//           ],
//         ),
//       ],
//     );
//   }

//   bool _validateForm(String groupNameValue) {
//     if (groupNameValue.trim().isEmpty) {
//       MessageServiceProvider.snackBar(
//         toastType: ToastType.error,
//         message: 'يرجى إدخال اسم المجموعة',
//       );
//       return false;
//     }

//     return true;
//   }

//   Future<void> _saveItemGroup(
//     String groupName,
//     String description,
//     String type,
//     int parentId,

//     bool isActive,
//   ) async {
//     if (!_validateForm(groupName)) return;

//     final itemGroupEntity = ItemGroupEntity(
//       id: isEditing ? itemGroup!.id : null,
//       name: groupName.trim(),
//       note: description.trim(),
//       status: isActive,
//       createdAt: isEditing ? itemGroup!.createdAt : DateTime.now().toString(),
//       updatedAt: isEditing ? DateTime.now().toString() : "",
//     );

//     final success = await controller.addOrUpdateItemGroup(
//       isEditing: isEditing,
//       itemGroup: itemGroupEntity,
//     );

//     if (success) {
//       Get.back();
//     }
//   }
// }








// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:tailoring/src/core/enums/button_variant.dart';
// import 'package:tailoring/src/core/enums/status.dart';
// import 'package:tailoring/src/core/extensions/context_extensions.dart';
// import 'package:tailoring/src/core/extensions/style_context.dart';
// import 'package:tailoring/src/core/widgets/buttons/custom_button.dart';
// import 'package:tailoring/src/core/widgets/dialogs/app_massege.dart';
// import 'package:tailoring/src/core/widgets/inputs/ds_input_field.dart';
// import 'package:tailoring/src/core/widgets/labeled_checkbox_widget.dart';
// import 'package:tailoring/src/features/tailoring_core/domain/entities/item_group_entity.dart';
// import 'package:tailoring/src/features/tailoring_core/presentation/getX/item_group/item_group_controller.dart';

// class AddItemGroupWidget extends StatelessWidget {
//   final ItemGroupEntity? itemGroup;
//   final bool isEditing;

//   const AddItemGroupWidget({super.key, this.itemGroup, this.isEditing = false});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       constraints: BoxConstraints(
//         maxHeight: MediaQuery.of(context).size.height * 0.85,
//       ),
//       decoration: BoxDecoration(
//         borderRadius: const BorderRadius.only(
//           topLeft: Radius.circular(12),
//           topRight: Radius.circular(12),
//         ),
//         color: context.background,
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           // Header with drag handle
//           _buildHeader(context),
//           // Content with smart scrolling
//           _buildContent(),
//         ],
//       ),
//     );
//   }

//   Widget _buildHeader(BuildContext context) {
//     return Column(
//       children: [
//         const SizedBox(height: 12),
//         // Drag handle
//         Container(
//           width: 40,
//           height: 4,
//           decoration: BoxDecoration(
//             color: context.outlineColor.withOpacity(0.4),
//             borderRadius: BorderRadius.circular(2),
//           ),
//         ),
//         const SizedBox(height: 16),
//         // Title
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16),
//           child: Row(
//             children: [
//               Text(
//                 isEditing ? "تعديل المجموعة" : "إضافة مجموعة جديدة",
//                 style: context.titleMedium?.copyWith(
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ],
//           ),
//         ),
//         const SizedBox(height: 8),
//       ],
//     );
//   }

//   Widget _buildContent() {
//     return Flexible(
//       child: SingleChildScrollView(
//         physics: const ClampingScrollPhysics(),
//         padding: const EdgeInsets.symmetric(horizontal: 16),
//         child: Padding(
//           padding: const EdgeInsets.only(bottom: 16),
//           child: _BuildForm(isEditing: isEditing, itemGroup: itemGroup),
//         ),
//       ),
//     );
//   }
// }

// class _BuildForm extends StatelessWidget {
//   final bool isEditing;
//   final ItemGroupEntity? itemGroup;
//   final ItemGroupController controller = Get.find<ItemGroupController>();

//   _BuildForm({required this.isEditing, this.itemGroup});

//   @override
//   Widget build(BuildContext context) {
//     // استخدام Rx فقط للحقول التي تحتاج تفاعل فوري
//     final groupName = (itemGroup?.name ?? '').obs;
//     final description = (itemGroup?.note ?? '').obs;
//     final isActive = (itemGroup?.status ?? true).obs;

//     // دالة التحقق من الصحة
//     bool _validateForm(String groupNameValue) {
//       if (groupNameValue.trim().isEmpty) {
//         MessageServiceProvider.snackBar(
//           toastType: ToastType.error,
//           message: 'يرجى إدخال اسم المجموعة',
//         );
//         return false;
//       }

//       return true;
//     }

//     // دالة الحفظ
//     Future<void> _saveItemGroup(
//       String groupName,
//       String description,
//       bool isActive,
//     ) async {
//       if (!_validateForm(groupName)) return;

//       final itemGroupEntity = ItemGroupEntity(
//         id: isEditing ? itemGroup!.id : null,
//         name: groupName.trim(),
//         note: description.trim(),
//         status: isActive,
//         createdAt: isEditing ? itemGroup!.createdAt : DateTime.now().toString(),
//         updatedAt: isEditing ? DateTime.now().toString() : "",
//       );

//       final success = await controller.addOrUpdateItemGroup(
//         isEditing: isEditing,
//         itemGroup: itemGroupEntity,
//       );

//       if (success) {
//         Get.back();
//       }
//     }

//     return Column(
//       mainAxisSize: MainAxisSize.min,
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         // اسم المجموعة
//         Obx(
//           () => DSInputField(
//             title: 'اسم المجموعة',
//             hint: 'أدخل اسم المجموعة',
//             initialValue: groupName.value,
//             onChanged: (value) => groupName.value = value,
//           ),
//         ),

//         const SizedBox(height: 16),

//         // الوصف
//         Obx(
//           () => DSInputField(
//             title: 'الوصف (اختياري)',
//             hint: 'أدخل وصف للمجموعة',
//             initialValue: description.value,
//             onChanged: (value) => description.value = value,
//             maxLines: 3,
//           ),
//         ),

//         const SizedBox(height: 10),

//         // الحالة
//         Obx(
//           () => LabeledCheckbox(
//             value: isActive.value,
//             label: 'الحالة',
//             onChanged: (val) => isActive.value = val ?? false,
//           ),
//         ),
//         const SizedBox(height: 16),

//         // أزرار الحفظ والإلغاء
//         Row(
//           children: [
//             Expanded(
//               flex: 2,
//               child: DSButton(
//                 onPressed:
//                     () => _saveItemGroup(
//                       groupName.value,
//                       description.value,
//                       isActive.value,
//                     ),
//                 label: isEditing ? "تحديث" : "حفظ",
//               ),
//             ),
//             const SizedBox(width: 8),
//             Expanded(
//               child: DSButton(
//                 variant: DSButtonVariant.secondary,
//                 onPressed: () => Get.back(),
//                 label: "إلغاء",
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(height: 8),
//       ],
//     );
//   }
// }
