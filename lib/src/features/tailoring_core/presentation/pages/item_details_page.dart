import 'package:flutter/material.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:tailoring/src/core/extensions/context_extensions.dart';
import 'package:tailoring/src/core/widgets/app_bars/custom_app_bar.dart';
import 'package:tailoring/src/core/widgets/custom_text.dart';
import 'package:tailoring/src/core/widgets/divider_widget.dart';
import 'package:tailoring/src/core/widgets/media/custom_image.dart';

class ItemDetailsPage extends StatelessWidget {
  const ItemDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBarWidget(
        title: "تفاصيل الصنف",
        leading: IconButton(
          onPressed: () {},
          icon: Icon(Icons.edit_outlined, color: context.primaryColor),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// -------------------- صورة المنتج --------------------
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Container(
                height: context.height * .23,
                decoration: BoxDecoration(
                  // border: Border.all(color: border),
                  // color: greyBg,
                ),
                child: const CustomImage(
                  width: double.infinity,
                  height: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            const SizedBox(height: 24),

            /// -------------------- معلومات أساسية --------------------
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _titleRow(context, "ثوب سعودي", "#10002"),
                const SizedBox(height: 6),
                CustomTextWidget(text: "Thob Sady"),
              ],
            ),

            const SizedBox(height: 20),

            /// -------------------- المجموعة + النوع --------------------
            // -------------------- المجموعة + النوع --------------------
            elegantInfoCard(
              context,
              leftTitle: "المجموعة",
              leftValue: "أثواب تقليدية",
              rightTitle: "النوع",
              rightValue: "رجالي",
            ),

            const SizedBox(height: 20),

            // -------------------- الضريبة + الباركود --------------------
            elegantInfoCard(
              context,
              leftTitle: "الضريبة",
              leftValue: "15%",
              rightTitle: "الباركود",
              rightValue: "978654321",
            ),
            const SizedBox(height: 20),

            /// -------------------- الوصف --------------------
            Row(
              children: [
                CustomTextWidget(text: "الوصف"),
                SizedBox(width: 5),
                Expanded(child: DividerWidget()),
              ],
            ),
            const SizedBox(height: 10),
            CustomTextWidget(
              maxLines: 4,
              text:
                  """ثوب سعودي من أعلى درجات الجودة، تصميم كلاسيكي رسمي يناسب الاحتفالات والدوام اليومي. ثوب سعودي من أعلى درجات الجودة، تصميم كلاسيكي رسمي يناسب الاحتفالات والدوام اليومي.""",
            ),

            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  Widget elegantInfoCard(
    BuildContext context, {
    required String leftTitle,
    required String leftValue,
    required String rightTitle,
    required String rightValue,
  }) {
    return Row(
      children: [
        // LEFT CARD
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomTextWidget(
                text: leftTitle,
                // fontWeight: FontWeight.w500,
                // fontSize: 14,
                // color: context.isDarkMode ? Colors.grey[400]! : Colors.grey[700]!,
              ),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: context.outlineColor.withOpacity(.25),
                  ),

                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: CustomTextWidget(
                        text: leftValue,
                        // fontWeight: FontWeight.w600,
                        // fontSize: 16,
                        // color: context.isDarkMode ? Colors.white : Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        const SizedBox(width: 16),

        // RIGHT CARD
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomTextWidget(
                text: rightTitle,
                // fontWeight: FontWeight.w500,
                // fontSize: 14,
                // color: context.isDarkMode ? Colors.grey[400]! : Colors.grey[700]!,
              ),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: context.outlineColor.withOpacity(.25),
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: CustomTextWidget(
                        text: rightValue,
                        // fontWeight: FontWeight.w600,
                        // fontSize: 16,
                        // color: context.isDarkMode ? Colors.white : Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// -------------------- HELPER WIDGETS --------------------

  Widget _sectionCard(BuildContext context, {required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: context.outlineColor.withOpacity(.25)),
      ),
      child: child,
    );
  }

  Widget _titleRow(BuildContext context, String name, String code) {
    return Row(
      children: [
        Expanded(child: CustomTextWidget(text: name)),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: context.outlineColor.withOpacity(.3)),
          ),
          child: CustomTextWidget(text: code),
        ),
      ],
    );
  }
}



// // final ItemEntity item = ItemEntity(
// //   itemGroupId: 1,
// //   itemCode: 5455,
// //   name: "ihihiu",
// //   hasTax: false,
// //   enName: "klj",
// //   isStopped: false,
// //   itemBarcode: "njkk545",
// //   createdAt: "createdAt",
// // );

// import 'package:flutter/material.dart';
// import 'package:get/get_utils/src/extensions/context_extensions.dart';
// import 'package:tailoring/src/core/extensions/context_extensions.dart';
// import 'package:tailoring/src/core/widgets/app_bars/custom_app_bar.dart';
// import 'package:tailoring/src/core/widgets/custom_text.dart';
// import 'package:tailoring/src/core/widgets/divider_widget.dart';
// import 'package:tailoring/src/core/widgets/media/custom_image.dart';

// class ItemDetailsPage extends StatelessWidget {
//   const ItemDetailsPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final isDark = context.isDarkMode;
//     final primaryColor = context.primaryColor;
//     final cardColor = isDark ? Colors.grey[900]! : Colors.white;
//     final surfaceColor = isDark ? Colors.grey[850]! : Colors.grey[50]!;
//     final borderColor = context.outlineColor.withOpacity(0.2);
//     final primaryTextColor = isDark ? Colors.white : Colors.black87;
//     final secondaryTextColor = isDark ? Colors.grey[400]! : Colors.grey[700]!;

//     return Scaffold(
//       appBar: customAppBarWidget(
//         title: "تفاصيل الصنف",
//         // actions: [
//         //   IconButton(
//         //     icon: Icon(Icons.edit_outlined, color: primaryColor),
//         //     onPressed: () {},
//         //     tooltip: 'تعديل',
//         //   ),
//         // ],
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Header Section
//               _buildHeaderSection(context, cardColor, borderColor),
//               const SizedBox(height: 28.0),

//               // ID Badge
//               _buildIDBadge(
//                 context,
//                 cardColor,
//                 borderColor,
//                 primaryTextColor,
//                 secondaryTextColor,
//               ),
//               const SizedBox(height: 24.0),

//               // Main Info Section
//               _buildMainInfoSection(
//                 context,
//                 primaryTextColor,
//                 secondaryTextColor,
//               ),
//               const SizedBox(height: 32.0),

//               // Details Grid
//               _buildDetailsGrid(
//                 context,
//                 cardColor,
//                 borderColor,
//                 primaryTextColor,
//                 secondaryTextColor,
//               ),
//               const SizedBox(height: 32.0),

//               // Description Section
//               _buildDescriptionSection(
//                 context,
//                 cardColor,
//                 borderColor,
//                 primaryTextColor,
//                 secondaryTextColor,
//               ),
//               const SizedBox(height: 32.0),

//               // Price Section
//               _buildPriceSection(
//                 context,
//                 cardColor,
//                 primaryColor,
//                 primaryTextColor,
//                 secondaryTextColor,
//               ),
//             ],
//           ),
//         ),
//       ),
//       bottomNavigationBar: Container(
//         padding: const EdgeInsets.fromLTRB(24.0, 16.0, 24.0, 24.0),
//         decoration: BoxDecoration(
//           color: cardColor,
//           border: Border(top: BorderSide(color: borderColor, width: 1.0)),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.05),
//               blurRadius: 8.0,
//               offset: const Offset(0, -2),
//             ),
//           ],
//         ),
//         child: Row(
//           children: [
//             Expanded(
//               flex: 2,
//               child: OutlinedButton(
//                 onPressed: () {},
//                 style: OutlinedButton.styleFrom(
//                   padding: const EdgeInsets.symmetric(vertical: 14.0),
//                   side: BorderSide(color: primaryColor, width: 1.5),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(10.0),
//                   ),
//                 ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Icon(Icons.edit_outlined, size: 20.0, color: primaryColor),
//                     const SizedBox(width: 8.0),
//                     CustomTextWidget(
//                       text: "تعديل",
//                       // fontWeight: FontWeight.w600,
//                       // fontSize: 16.0,
//                       // color: primaryColor,
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             const SizedBox(width: 12.0),
//             Expanded(
//               flex: 3,
//               child: ElevatedButton(
//                 onPressed: () {},
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: primaryColor,
//                   padding: const EdgeInsets.symmetric(vertical: 14.0),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(10.0),
//                   ),
//                   elevation: 0,
//                 ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Icon(
//                       Icons.shopping_cart_outlined,
//                       size: 20.0,
//                       color: Colors.white,
//                     ),
//                     const SizedBox(width: 8.0),
//                     CustomTextWidget(
//                       text: "إضافة للسلة",
//                       // fontWeight: FontWeight.w600,
//                       // fontSize: 16.0,
//                       // color: Colors.white,
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // Header Section
//   Widget _buildHeaderSection(
//     BuildContext context,
//     Color cardColor,
//     Color borderColor,
//   ) {
//     return Container(
//       height: 220.0,
//       decoration: BoxDecoration(
//         color: cardColor,
//         borderRadius: BorderRadius.circular(16.0),
//         border: Border.all(color: borderColor, width: 1.0),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.08),
//             blurRadius: 12.0,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(16.0),
//         child: Stack(
//           fit: StackFit.expand,
//           children: [
//             const CustomImage(
//               width: double.infinity,
//               height: double.infinity,
//               fit: BoxFit.cover,
//             ),
//             // Gradient Overlay
//             Container(
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   begin: Alignment.bottomCenter,
//                   end: Alignment.topCenter,
//                   colors: [Colors.black.withOpacity(0.4), Colors.transparent],
//                 ),
//               ),
//             ),
//             // Product Label
//             Positioned(
//               bottom: 16.0,
//               right: 16.0,
//               child: Container(
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 12.0,
//                   vertical: 6.0,
//                 ),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(8.0),
//                 ),
//                 child: CustomTextWidget(
//                   text: "ثوب سعودي",
//                   // fontWeight: FontWeight.w700,
//                   // fontSize: 16.0,
//                   // color: Colors.black87,
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // ID Badge
//   Widget _buildIDBadge(
//     BuildContext context,
//     Color cardColor,
//     Color borderColor,
//     Color primaryTextColor,
//     Color secondaryTextColor,
//   ) {
//     return Container(
//       padding: const EdgeInsets.all(16.0),
//       decoration: BoxDecoration(
//         color: cardColor,
//         borderRadius: BorderRadius.circular(12.0),
//         border: Border.all(color: borderColor, width: 1.0),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Row(
//             children: [
//               Icon(Icons.tag_outlined, size: 20.0, color: secondaryTextColor),
//               const SizedBox(width: 8.0),
//               CustomTextWidget(
//                 text: "رمز الصنف",
//                 // fontWeight: FontWeight.w500,
//                 // fontSize: 14.0,
//                 // color: secondaryTextColor,
//               ),
//             ],
//           ),
//           Container(
//             padding: const EdgeInsets.symmetric(
//               horizontal: 12.0,
//               vertical: 6.0,
//             ),
//             decoration: BoxDecoration(
//               color: context.primaryColor.withOpacity(0.1),
//               borderRadius: BorderRadius.circular(8.0),
//               border: Border.all(color: context.primaryColor.withOpacity(0.3)),
//             ),
//             child: CustomTextWidget(
//               text: "#10002",
//               // fontWeight: FontWeight.w700,
//               // fontSize: 16.0,
//               // color: context.primaryColor,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // Main Info Section
//   Widget _buildMainInfoSection(
//     BuildContext context,
//     Color primaryTextColor,
//     Color secondaryTextColor,
//   ) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   CustomTextWidget(
//                     text: "ثوب سعودي",
//                     // fontWeight: FontWeight.w700,
//                     // fontSize: 22.0,
//                     // color: primaryTextColor,
//                   ),
//                   const SizedBox(height: 4.0),
//                   CustomTextWidget(
//                     text: "Thob Sady - Traditional Saudi Garment",
//                     // fontWeight: FontWeight.w400,
//                     // fontSize: 15.0,
//                     // color: secondaryTextColor,
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(width: 16.0),
//             Container(
//               padding: const EdgeInsets.symmetric(
//                 horizontal: 12.0,
//                 vertical: 6.0,
//               ),
//               decoration: BoxDecoration(
//                 color: Colors.green.withOpacity(0.1),
//                 borderRadius: BorderRadius.circular(6.0),
//                 border: Border.all(color: Colors.green.withOpacity(0.3)),
//               ),
//               child: Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Icon(Icons.circle, size: 8.0, color: Colors.green),
//                   const SizedBox(width: 6.0),
//                   CustomTextWidget(
//                     text: "متوفر",
//                     // fontWeight: FontWeight.w600,
//                     // fontSize: 14.0,
//                     // color: Colors.green,
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ],
//     );
//   }

//   // Details Grid
//   Widget _buildDetailsGrid(
//     BuildContext context,
//     Color cardColor,
//     Color borderColor,
//     Color primaryTextColor,
//     Color secondaryTextColor,
//   ) {
//     final details = [
//       {
//         'icon': Icons.category_outlined,
//         'title': 'المجموعة',
//         'value': 'أثواب تقليدية',
//       },
//       {'icon': Icons.style_outlined, 'title': 'النوع', 'value': 'رجالي'},
//       {'icon': Icons.percent_outlined, 'title': 'الضريبة', 'value': '15%'},
//       {'icon': Icons.barcode_reader, 'title': 'الباركود', 'value': '978654321'},
//     ];

//     return GridView.builder(
//       physics: const NeverScrollableScrollPhysics(),
//       shrinkWrap: true,
//       gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//         crossAxisCount: 2,
//         crossAxisSpacing: 12.0,
//         mainAxisSpacing: 12.0,
//         childAspectRatio: 1.6,
//       ),
//       itemCount: details.length,
//       itemBuilder: (context, index) {
//         final item = details[index];
//         return Container(
//           padding: const EdgeInsets.all(16.0),
//           decoration: BoxDecoration(
//             color: cardColor,
//             borderRadius: BorderRadius.circular(12.0),
//             border: Border.all(color: borderColor, width: 1.0),
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Row(
//                 children: [
//                   Icon(
//                     item['icon'] as IconData,
//                     size: 18.0,
//                     color: secondaryTextColor,
//                   ),
//                   const SizedBox(width: 8.0),
//                   Expanded(
//                     child: CustomTextWidget(
//                       text: item['title'] as String,
//                       // fontWeight: FontWeight.w500,
//                       // fontSize: 13.0,
//                       // color: secondaryTextColor,
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 8.0),
//               CustomTextWidget(
//                 text: item['value'] as String,
//                 // fontWeight: FontWeight.w600,
//                 // fontSize: 16.0,
//                 // color: primaryTextColor,
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   // Description Section
//   Widget _buildDescriptionSection(
//     BuildContext context,
//     Color cardColor,
//     Color borderColor,
//     Color primaryTextColor,
//     Color secondaryTextColor,
//   ) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         CustomTextWidget(
//           text: "الوصف",
//           // fontWeight: FontWeight.w600,
//           // fontSize: 18.0,
//           // color: primaryTextColor,
//         ),
//         const SizedBox(height: 12.0),
//         Container(
//           padding: const EdgeInsets.all(20.0),
//           decoration: BoxDecoration(
//             color: cardColor,
//             borderRadius: BorderRadius.circular(12.0),
//             border: Border.all(color: borderColor, width: 1.0),
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               CustomTextWidget(
//                 text: "ثوب سعودي تقليدي",
//                 // fontWeight: FontWeight.w600,
//                 // fontSize: 16.0,
//                 // color: primaryTextColor,
//               ),
//               const SizedBox(height: 8.0),
//               CustomTextWidget(
//                 text:
//                     "مصنوع من أجود أنواع الأقمشة القطنية والحريرية، بتصميم أنيق يناسب المناسبات الرسمية والاحتفالات. يتميز بجودة الخياطة والدقة في التفاصيل مع الحفاظ على الراحة والأناقة.",
//                 // fontWeight: FontWeight.w400,
//                 // fontSize: 15.0,
//                 // color: secondaryTextColor,
//                 // height: 1.6,
//               ),
//               const SizedBox(height: 16.0),
//               Wrap(
//                 spacing: 8.0,
//                 runSpacing: 8.0,
//                 children: [
//                   _buildTag("تقليدي", context.primaryColor),
//                   _buildTag("رجالي", Colors.blue),
//                   _buildTag("قطني", Colors.orange),
//                   _buildTag("رسمي", Colors.purple),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildTag(String text, Color color) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5.0),
//       decoration: BoxDecoration(
//         color: color.withOpacity(0.1),
//         borderRadius: BorderRadius.circular(6.0),
//         border: Border.all(color: color.withOpacity(0.2)),
//       ),
//       child: CustomTextWidget(
//         text: text,
//         // fontWeight: FontWeight.w500,
//         // fontSize: 12.0,
//         // color: color,
//       ),
//     );
//   }

//   // Price Section
//   Widget _buildPriceSection(
//     BuildContext context,
//     Color cardColor,
//     Color primaryColor,
//     Color primaryTextColor,
//     Color secondaryTextColor,
//   ) {
//     return Container(
//       padding: const EdgeInsets.all(20.0),
//       decoration: BoxDecoration(
//         color: cardColor,
//         borderRadius: BorderRadius.circular(16.0),
//         border: Border.all(color: primaryColor.withOpacity(0.2), width: 1.5),
//         boxShadow: [
//           BoxShadow(
//             color: primaryColor.withOpacity(0.05),
//             blurRadius: 20.0,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               CustomTextWidget(
//                 text: "السعر",
//                 // fontWeight: FontWeight.w500,
//                 // fontSize: 14.0,
//                 // color: secondaryTextColor,
//               ),
//               const SizedBox(height: 4.0),
//               Row(
//                 crossAxisAlignment: CrossAxisAlignment.baseline,
//                 textBaseline: TextBaseline.alphabetic,
//                 children: [
//                   CustomTextWidget(
//                     text: "250",
//                     // fontWeight: FontWeight.w800,
//                     // fontSize: 32.0,
//                     // color: primaryColor,
//                   ),
//                   const SizedBox(width: 4.0),
//                   CustomTextWidget(
//                     text: "ر.س",
//                     // fontWeight: FontWeight.w500,
//                     // fontSize: 16.0,
//                     // color: secondaryTextColor,
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 4.0),
//               CustomTextWidget(
//                 text: "شامل ضريبة القيمة المضافة",
//                 // fontWeight: FontWeight.w400,
//                 // fontSize: 13.0,
//                 // color: secondaryTextColor.withOpacity(0.7),
//               ),
//             ],
//           ),
//           Container(
//             padding: const EdgeInsets.symmetric(
//               horizontal: 16.0,
//               vertical: 10.0,
//             ),
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [primaryColor, primaryColor.withOpacity(0.8)],
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//               ),
//               borderRadius: BorderRadius.circular(10.0),
//             ),
//             child: Row(
//               children: [
//                 Icon(
//                   Icons.inventory_2_outlined,
//                   size: 20.0,
//                   color: Colors.white,
//                 ),
//                 const SizedBox(width: 8.0),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     CustomTextWidget(
//                       text: "المخزون",
//                       // fontWeight: FontWeight.w400,
//                       // fontSize: 12.0,
//                       // color: Colors.white.withOpacity(0.9),
//                     ),
//                     CustomTextWidget(
//                       text: "45 قطعة",
//                       // fontWeight: FontWeight.w700,
//                       // fontSize: 16.0,
//                       // color: Colors.white,
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }



// // import 'package:flutter/material.dart';
// // import 'package:get/get_utils/get_utils.dart';
// // import 'package:tailoring/src/core/extensions/context_extensions.dart';
// // import 'package:tailoring/src/core/widgets/app_bars/custom_app_bar.dart';
// // import 'package:tailoring/src/core/widgets/custom_text.dart';
// // import 'package:tailoring/src/core/widgets/media/custom_image.dart';

// // class ItemDetailsPage extends StatelessWidget {
// //   const ItemDetailsPage({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     final Color border = context.outlineColor.withOpacity(.3);
// //     final Color greyBg =
// //         context.isDarkMode ? Colors.grey.shade900 : Colors.grey.shade100;

// //     return Scaffold(
// //       backgroundColor: context.background,
// //       appBar: customAppBarWidget(
// //         title: "تفاصيل الصنف",
// //         leading: IconButton(
// //           onPressed: () {},
// //           icon: Icon(Icons.edit_outlined, color: context.primaryColor),
// //         ),
// //       ),

// //       body: SingleChildScrollView(
// //         padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             /// -------------------- صورة المنتج --------------------
// //             ClipRRect(
// //               borderRadius: BorderRadius.circular(12),
// //               child: Container(
// //                 height: context.height * .23,
// //                 decoration: BoxDecoration(
// //                   border: Border.all(color: border),
// //                   color: greyBg,
// //                 ),
// //                 child: const CustomImage(
// //                   width: double.infinity,
// //                   height: double.infinity,
// //                   fit: BoxFit.cover,
// //                 ),
// //               ),
// //             ),

// //             const SizedBox(height: 24),

// //             /// -------------------- معلومات أساسية --------------------
// //             _sectionCard(
// //               context,
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   _titleRow(context, "ثوب سعودي", "#10002"),
// //                   const SizedBox(height: 6),
// //                   CustomTextWidget(
// //                     text: "Thob Sady",
// //                     // color: Colors.grey,
// //                     // fontSize: 14,
// //                   ),
// //                 ],
// //               ),
// //             ),

// //             const SizedBox(height: 20),

// //             /// -------------------- المجموعة و النوع --------------------
// //             Row(
// //               children: [
// //                 Expanded(
// //                   child: _infoBlock(
// //                     context,
// //                     title: "المجموعة",
// //                     value: "أثواب تقليدية",
// //                     icon: Icons.category_outlined,
// //                   ),
// //                 ),
// //                 const SizedBox(width: 12),
// //                 Expanded(
// //                   child: _infoBlock(
// //                     context,
// //                     title: "النوع",
// //                     value: "رجالي",
// //                     icon: Icons.style_outlined,
// //                   ),
// //                 ),
// //               ],
// //             ),

// //             const SizedBox(height: 20),

// //             /// -------------------- الوصف --------------------
// //             _sectionTitle(context, "الوصف", Icons.description_outlined),
// //             const SizedBox(height: 10),

// //             _sectionCard(
// //               context,
// //               child: CustomTextWidget(
// //                 text:
// //                     "ثوب سعودي من أعلى درجات الجودة، تصميم كلاسيكي رسمي يناسب الاحتفالات والدوام اليومي.",
// //                 // fontSize: 15,
// //                 // color: Colors.grey,
// //                 // height: 1.6,
// //               ),
// //             ),

// //             const SizedBox(height: 20),

// //             /// -------------------- الضريبة + الباركود --------------------
// //             Row(
// //               children: [
// //                 Expanded(
// //                   child: _thinBlock(context, title: "الضريبة", value: "15%"),
// //                 ),
// //                 const SizedBox(width: 12),
// //                 Expanded(
// //                   child: _thinBlock(
// //                     context,
// //                     title: "الباركود",
// //                     value: "978654321",
// //                   ),
// //                 ),
// //               ],
// //             ),

// //             const SizedBox(height: 28),

// //             /// -------------------- السعر --------------------
// //             _sectionCard(
// //               context,
// //               child: Row(
// //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                 children: [
// //                   Column(
// //                     crossAxisAlignment: CrossAxisAlignment.start,
// //                     children: [
// //                       CustomTextWidget(
// //                         text: "السعر",
// //                         // fontSize: 14,
// //                         // color: Colors.grey,
// //                       ),
// //                       const SizedBox(height: 4),
// //                       CustomTextWidget(
// //                         text: "250 ر.س",
// //                         // fontSize: 22,
// //                         // fontWeight: FontWeight.bold,
// //                         // color: context.primaryColor,
// //                       ),
// //                     ],
// //                   ),
// //                   Icon(
// //                     Icons.payments_outlined,
// //                     size: 32,
// //                     color: context.primaryColor.withOpacity(.6),
// //                   ),
// //                 ],
// //               ),
// //             ),

// //             const SizedBox(height: 80),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   //--------------------------------------------------------------------------
// //   /// أسطر مساعدة للتصميم الرسمي
// //   //--------------------------------------------------------------------------

// //   Widget _sectionCard(BuildContext context, {required Widget child}) {
// //     return Container(
// //       padding: const EdgeInsets.all(16),
// //       decoration: BoxDecoration(
// //         color: context.isDarkMode ? Colors.grey.shade900 : Colors.white,
// //         borderRadius: BorderRadius.circular(12),
// //         border: Border.all(color: context.outlineColor.withOpacity(.25)),
// //       ),
// //       child: child,
// //     );
// //   }

// //   Widget _sectionTitle(BuildContext context, String title, IconData icon) {
// //     return Row(
// //       children: [
// //         Icon(icon, size: 20, color: context.primaryColor),
// //         const SizedBox(width: 8),
// //         CustomTextWidget(
// //           text: title,
// //           // fontSize: 16,
// //           // fontWeight: FontWeight.bold,
// //         ),
// //       ],
// //     );
// //   }

// //   Widget _titleRow(BuildContext context, String name, String code) {
// //     return Row(
// //       children: [
// //         Expanded(
// //           child: CustomTextWidget(
// //             text: name,
// //             // fontSize: 20,
// //             // fontWeight: FontWeight.bold,
// //           ),
// //         ),
// //         Container(
// //           padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
// //           decoration: BoxDecoration(
// //             borderRadius: BorderRadius.circular(6),
// //             border: Border.all(color: context.outlineColor.withOpacity(.3)),
// //           ),
// //           child: CustomTextWidget(
// //             text: code,
// //             // fontSize: 13,
// //             // color: Colors.grey.shade700,
// //           ),
// //         ),
// //       ],
// //     );
// //   }

// //   Widget _infoBlock(
// //     BuildContext context, {
// //     required String title,
// //     required String value,
// //     required IconData icon,
// //   }) {
// //     return _sectionCard(
// //       context,
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           Row(
// //             children: [
// //               Icon(icon, size: 18, color: context.primaryColor),
// //               const SizedBox(width: 6),
// //               CustomTextWidget(
// //                 text: title,
// //                 // fontSize: 13, color: Colors.grey
// //               ),
// //             ],
// //           ),
// //           const SizedBox(height: 8),
// //           CustomTextWidget(
// //             text: value,
// //             // fontSize: 15,
// //             // fontWeight: FontWeight.w600,
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   Widget _thinBlock(
// //     BuildContext context, {
// //     required String title,
// //     required String value,
// //   }) {
// //     return Container(
// //       padding: const EdgeInsets.all(16),
// //       decoration: BoxDecoration(
// //         border: Border.all(color: context.outlineColor.withOpacity(.25)),
// //         borderRadius: BorderRadius.circular(12),
// //         color: context.isDarkMode ? Colors.grey.shade900 : Colors.white,
// //       ),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           CustomTextWidget(
// //             text: title,
// //             // fontSize: 13, color: Colors.grey
// //           ),
// //           const SizedBox(height: 6),
// //           CustomTextWidget(
// //             text: value,
// //             // fontSize: 17,
// //             // fontWeight: FontWeight.bold,
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // // import 'package:flutter/material.dart';
// // // import 'package:get/get_utils/src/extensions/context_extensions.dart';
// // // import 'package:tailoring/src/core/extensions/context_extensions.dart';
// // // import 'package:tailoring/src/core/widgets/app_bars/custom_app_bar.dart';
// // // import 'package:tailoring/src/core/widgets/custom_text.dart';
// // // import 'package:tailoring/src/core/widgets/divider_widget.dart';
// // // import 'package:tailoring/src/core/widgets/media/custom_image.dart';

// // // class ItemDetailsPage extends StatelessWidget {
// // //   const ItemDetailsPage({super.key});

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Scaffold(
// // //       appBar: customAppBarWidget(
// // //         title: "تفاصيل الصنف",
// // //         leading: Row(
// // //           children: [
// // //             IconButton(
// // //               onPressed: () {},
// // //               icon: Icon(Icons.edit, color: context.primaryColor),
// // //             ),
// // //           ],
// // //         ),
// // //       ),
// // //       body: SingleChildScrollView(
// // //         child: Padding(
// // //           padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
// // //           child: Column(
// // //             crossAxisAlignment: CrossAxisAlignment.start,
// // //             children: [
// // //               // صورة المنتج
// // //               _buildProductImage(context),
// // //               const SizedBox(height: 24),

// // //               // معلومات الأساسية
// // //               _buildBasicInfo(context),
// // //               const SizedBox(height: 24),

// // //               // معلومات إضافية
// // //               _buildAdditionalInfo(context),
// // //               const SizedBox(height: 24),

// // //               // الوصف
// // //               _buildDescriptionSection(context),
// // //               const SizedBox(height: 24),

// // //               // معلومات التصنيف
// // //               _buildCategoryInfo(context),
// // //               const SizedBox(height: 32),

// // //               // سعر المنتج
// // //               _buildPriceSection(context),
// // //             ],
// // //           ),
// // //         ),
// // //       ),
// // //       floatingActionButton: FloatingActionButton.extended(
// // //         onPressed: () {},
// // //         backgroundColor: context.primaryColor,
// // //         foregroundColor: Colors.white,
// // //         elevation: 4,
// // //         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
// // //         icon: const Icon(Icons.shopping_cart_outlined),
// // //         label: const CustomTextWidget(
// // //           text: "إضافة للسلة",
// // //           // s: 16,
// // //           // fontWeight: FontWeight.w600,
// // //         ),
// // //       ),
// // //     );
// // //   }

// // //   Widget _buildProductImage(BuildContext context) {
// // //     return Container(
// // //       width: double.infinity,
// // //       height: context.height * .25,
// // //       decoration: BoxDecoration(
// // //         borderRadius: BorderRadius.circular(20),
// // //         boxShadow: [
// // //           BoxShadow(
// // //             color: Colors.grey.withOpacity(0.15),
// // //             blurRadius: 20,
// // //             offset: const Offset(0, 4),
// // //           ),
// // //         ],
// // //       ),
// // //       child: ClipRRect(
// // //         borderRadius: BorderRadius.circular(20),
// // //         child: Stack(
// // //           children: [
// // //             const CustomImage(
// // //               width: double.infinity,
// // //               height: double.infinity,
// // //               fit: BoxFit.cover,
// // //             ),
// // //             Positioned(
// // //               top: 12,
// // //               right: 12,
// // //               child: Container(
// // //                 padding: const EdgeInsets.symmetric(
// // //                   horizontal: 12,
// // //                   vertical: 6,
// // //                 ),
// // //                 decoration: BoxDecoration(
// // //                   color: Colors.white.withOpacity(0.9),
// // //                   borderRadius: BorderRadius.circular(12),
// // //                   boxShadow: [
// // //                     BoxShadow(
// // //                       color: Colors.black.withOpacity(0.1),
// // //                       blurRadius: 8,
// // //                     ),
// // //                   ],
// // //                 ),
// // //                 child: CustomTextWidget(
// // //                   text: "#10002",
// // //                   // fontSize: 14,
// // //                   // fontWeight: FontWeight.w600,
// // //                   // color: context.primaryColor,
// // //                 ),
// // //               ),
// // //             ),
// // //           ],
// // //         ),
// // //       ),
// // //     );
// // //   }

// // //   Widget _buildBasicInfo(BuildContext context) {
// // //     return Column(
// // //       crossAxisAlignment: CrossAxisAlignment.start,
// // //       children: [
// // //         Row(
// // //           children: [
// // //             Expanded(
// // //               child: CustomTextWidget(
// // //                 text: "ثوب سعودي",
// // //                 // fontSize: 24,
// // //                 // fontWeight: FontWeight.w700,
// // //                 // color: context.isDarkMode ? Colors.white : Colors.black87,
// // //               ),
// // //             ),
// // //             Container(
// // //               padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
// // //               decoration: BoxDecoration(
// // //                 gradient: LinearGradient(
// // //                   colors: [
// // //                     context.primaryColor.withOpacity(0.1),
// // //                     context.primaryColor.withOpacity(0.05),
// // //                   ],
// // //                 ),
// // //                 borderRadius: BorderRadius.circular(12),
// // //                 border: Border.all(
// // //                   color: context.primaryColor.withOpacity(0.3),
// // //                 ),
// // //               ),
// // //               child: CustomTextWidget(
// // //                 text: "متوفر",
// // //                 // fontSize: 14,
// // //                 // fontWeight: FontWeight.w600,
// // //                 // color: context.primaryColor,
// // //               ),
// // //             ),
// // //           ],
// // //         ),
// // //         const SizedBox(height: 8),
// // //         CustomTextWidget(
// // //           text: "Thob Sady",
// // //           // fontSize: 16,
// // //           // fontWeight: FontWeight.w500,
// // //           // color: context.isDarkMode ? Colors.grey[300] : Colors.grey[700],
// // //         ),
// // //       ],
// // //     );
// // //   }

// // //   Widget _buildAdditionalInfo(BuildContext context) {
// // //     return Row(
// // //       children: [
// // //         Expanded(
// // //           child: _buildInfoCard(
// // //             context,
// // //             icon: Icons.category_outlined,
// // //             title: "المجموعة",
// // //             value: "أثواب تقليدية",
// // //           ),
// // //         ),
// // //         const SizedBox(width: 12),
// // //         Expanded(
// // //           child: _buildInfoCard(
// // //             context,
// // //             icon: Icons.style_outlined,
// // //             title: "النوع",
// // //             value: "رجالي",
// // //           ),
// // //         ),
// // //       ],
// // //     );
// // //   }

// // //   Widget _buildInfoCard(
// // //     BuildContext context, {
// // //     required IconData icon,
// // //     required String title,
// // //     required String value,
// // //   }) {
// // //     return Container(
// // //       padding: const EdgeInsets.all(16),
// // //       decoration: BoxDecoration(
// // //         color: context.isDarkMode ? Colors.grey[900] : Colors.grey[50],
// // //         borderRadius: BorderRadius.circular(16),
// // //         border: Border.all(color: context.outlineColor.withOpacity(0.3)),
// // //       ),
// // //       child: Column(
// // //         crossAxisAlignment: CrossAxisAlignment.start,
// // //         children: [
// // //           Row(
// // //             children: [
// // //               Icon(icon, size: 20, color: context.primaryColor),
// // //               const SizedBox(width: 8),
// // //               CustomTextWidget(
// // //                 text: title,
// // //                 // fontSize: 14,
// // //                 // fontWeight: FontWeight.w600,
// // //               ),
// // //             ],
// // //           ),
// // //           const SizedBox(height: 8),
// // //           CustomTextWidget(
// // //             text: value,
// // //             // fontSize: 16,
// // //             // fontWeight: FontWeight.w700,
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }

// // //   Widget _buildDescriptionSection(BuildContext context) {
// // //     return Column(
// // //       crossAxisAlignment: CrossAxisAlignment.start,
// // //       children: [
// // //         Row(
// // //           children: [
// // //             Icon(
// // //               Icons.description_outlined,
// // //               color: context.primaryColor,
// // //               size: 22,
// // //             ),
// // //             const SizedBox(width: 8),
// // //             CustomTextWidget(
// // //               text: "الوصف",
// // //               // fontSize: 18,
// // //               // fontWeight: FontWeight.w700,
// // //             ),
// // //           ],
// // //         ),
// // //         const SizedBox(height: 12),
// // //         Container(
// // //           padding: const EdgeInsets.all(16),
// // //           decoration: BoxDecoration(
// // //             color: context.isDarkMode ? Colors.grey[900] : Colors.grey[50],
// // //             borderRadius: BorderRadius.circular(16),
// // //           ),
// // //           child: CustomTextWidget(
// // //             text:
// // //                 "ثوب سعودي تقليدي مصنوع من أجود الأقمشة، بتصميم أنيق يناسب المناسبات المختلفة. يتميز بالراحة والفخامة معاً.",
// // //             // fontSize: 15,
// // //             // height: 1.6,
// // //             // color: context.isDarkMode ? Colors.grey[300] : Colors.grey[700],
// // //           ),
// // //         ),
// // //       ],
// // //     );
// // //   }

// // //   Widget _buildCategoryInfo(BuildContext context) {
// // //     return Row(
// // //       children: [
// // //         Expanded(
// // //           child: _buildDetailCard(context, title: "الضريبة", value: "15%"),
// // //         ),
// // //         const SizedBox(width: 12),
// // //         Expanded(
// // //           child: _buildDetailCard(
// // //             context,
// // //             title: "الباركود",
// // //             value: "978654321",
// // //           ),
// // //         ),
// // //       ],
// // //     );
// // //   }

// // //   Widget _buildDetailCard(
// // //     BuildContext context, {
// // //     required String title,
// // //     required String value,
// // //   }) {
// // //     return Container(
// // //       padding: const EdgeInsets.all(16),
// // //       decoration: BoxDecoration(
// // //         color: context.isDarkMode ? Colors.grey[900] : Colors.grey[50],
// // //         borderRadius: BorderRadius.circular(16),
// // //         border: Border.all(color: context.outlineColor.withOpacity(0.3)),
// // //       ),
// // //       child: Column(
// // //         crossAxisAlignment: CrossAxisAlignment.start,
// // //         children: [
// // //           CustomTextWidget(
// // //             text: title,
// // //             // fontSize: 14,
// // //             // fontWeight: FontWeight.w600,
// // //             // color: context.isDarkMode ? Colors.grey[400] : Colors.grey[600],
// // //           ),
// // //           const SizedBox(height: 6),
// // //           CustomTextWidget(
// // //             text: value,
// // //             // fontSize: 18,
// // //             // fontWeight: FontWeight.w700,
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }

// // //   Widget _buildPriceSection(BuildContext context) {
// // //     return Container(
// // //       padding: const EdgeInsets.all(20),
// // //       decoration: BoxDecoration(
// // //         color: context.primaryColor.withOpacity(0.05),
// // //         borderRadius: BorderRadius.circular(20),
// // //         border: Border.all(color: context.primaryColor.withOpacity(0.2)),
// // //       ),
// // //       child: Row(
// // //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
// // //         children: [
// // //           Column(
// // //             crossAxisAlignment: CrossAxisAlignment.start,
// // //             children: [
// // //               CustomTextWidget(
// // //                 text: "السعر",
// // //                 // fontSize: 14,
// // //                 // fontWeight: FontWeight.w600,
// // //                 // color: context.isDarkMode ? Colors.grey[400] : Colors.grey[600],
// // //               ),
// // //               const SizedBox(height: 4),
// // //               CustomTextWidget(
// // //                 text: "250 ر.س",
// // //                 // fontSize: 28,
// // //                 // fontWeight: FontWeight.w800,
// // //                 // color: context.primaryColor,
// // //               ),
// // //             ],
// // //           ),
// // //           Icon(
// // //             Icons.attach_money_outlined,
// // //             size: 40,
// // //             color: context.primaryColor.withOpacity(0.5),
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }
// // // }

// // // // import 'package:flutter/material.dart';
// // // // import 'package:get/get_utils/src/extensions/context_extensions.dart';
// // // // import 'package:tailoring/src/core/extensions/context_extensions.dart';
// // // // import 'package:tailoring/src/core/widgets/app_bars/custom_app_bar.dart';
// // // // import 'package:tailoring/src/core/widgets/custom_text.dart';
// // // // import 'package:tailoring/src/core/widgets/divider_widget.dart';
// // // // import 'package:tailoring/src/core/widgets/media/custom_image.dart';

// // // // class ItemDetailsPage extends StatelessWidget {
// // // //   const ItemDetailsPage({super.key});

// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     return Scaffold(
// // // //       appBar: customAppBarWidget(title: "تفاصيل الصنف"),

// // // //       body: Padding(
// // // //         padding: const EdgeInsets.symmetric(horizontal: 16),
// // // //         child: Column(
// // // //           children: [
// // // //             CustomImage(width: double.infinity, height: context.height * .2),
// // // //             SizedBox(height: 16),
// // // //             Row(
// // // //               children: [
// // // //                 Expanded(child: CustomTextWidget(text: "ثوب سعودي")),
// // // //                 Container(
// // // //                   padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
// // // //                   decoration: BoxDecoration(
// // // //                     border: Border.all(color: context.outlineColor),
// // // //                     borderRadius: BorderRadius.circular(8),
// // // //                   ),
// // // //                   child: CustomTextWidget(text: "10002"),
// // // //                 ),
// // // //               ],
// // // //             ),
// // // //             SizedBox(height: 10),
// // // //             Row(
// // // //               children: [Expanded(child: CustomTextWidget(text: "Thob Sady"))],
// // // //             ),
// // // //             SizedBox(height: 10),

// // // //             Row(
// // // //               mainAxisAlignment: MainAxisAlignment.center,
// // // //               crossAxisAlignment: CrossAxisAlignment.center,
// // // //               children: [
// // // //                 CustomTextWidget(text: "الوصف"),
// // // //                 SizedBox(width: 10),

// // // //                 Expanded(child: DividerWidget()),
// // // //               ],
// // // //             ),
// // // //             SizedBox(height: 10),
// // // //             Row(
// // // //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
// // // //               children: [
// // // //                 Container(
// // // //                   padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
// // // //                   decoration: BoxDecoration(
// // // //                     border: Border.all(color: context.outlineColor),
// // // //                     borderRadius: BorderRadius.circular(8),
// // // //                   ),
// // // //                   child: CustomTextWidget(text: "المجموعه"),
// // // //                 ),
// // // //                 Container(
// // // //                   padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
// // // //                   decoration: BoxDecoration(
// // // //                     border: Border.all(color: context.outlineColor),
// // // //                     borderRadius: BorderRadius.circular(8),
// // // //                   ),
// // // //                   child: CustomTextWidget(text: "النوع"),
// // // //                 ),
// // // //               ],
// // // //             ),
// // // //             SizedBox(height: 10),
// // // //             Row(
// // // //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
// // // //               children: [
// // // //                 Container(
// // // //                   padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
// // // //                   decoration: BoxDecoration(
// // // //                     border: Border.all(color: context.outlineColor),
// // // //                     borderRadius: BorderRadius.circular(8),
// // // //                   ),
// // // //                   child: CustomTextWidget(text: "الضريبة"),
// // // //                 ),
// // // //                 Container(
// // // //                   padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
// // // //                   decoration: BoxDecoration(
// // // //                     border: Border.all(color: context.outlineColor),
// // // //                     borderRadius: BorderRadius.circular(8),
// // // //                   ),
// // // //                   child: CustomTextWidget(text: "الباركود"),
// // // //                 ),
// // // //               ],
// // // //             ),
// // // //           ],
// // // //         ),
// // // //       ),
// // // //     );
// // // //   }
// // // // }
