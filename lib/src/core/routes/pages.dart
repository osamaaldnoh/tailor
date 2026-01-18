library route_pages;

import 'package:tailoring/src/core/routes/app_routes.dart';
import 'package:get/get.dart';
import 'package:tailoring/src/features/app_initialization/presentation/getX/app_initialization_binding.dart';
import 'package:tailoring/src/features/app_initialization/presentation/pages/app_initialization_page.dart';
import 'package:tailoring/src/features/main/presentation/getX/bottomnav_binding.dart';
import 'package:tailoring/src/features/main/presentation/pages/bottom_nav_bar_page.dart';
import 'package:tailoring/src/features/orders/presentation/pages/pages.dart';
import 'package:tailoring/src/features/orders/presentation/getX/order_binding.dart';
import 'package:tailoring/src/features/orders/presentation/pages/category_selection_page.dart';
import 'package:tailoring/src/features/orders/presentation/pages/pages.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/clothing_types/clothing_types_binding.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/fabrics/fabric_category_binding.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/fabrics/fabrics_binding.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/item_group/item_group_binding.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/item_type/item_type_binding.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/item_unit/item_unit_binding.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/items/item_binding.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/models/models_binding.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/models_categories/models_categories_binding.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/sewing_options/sewing_options_binding.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/size_guide/size_guide_binding.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/unit_guides/unit_guides_binding.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/pages/clothing_types_page.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/pages/fabric_category_page.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/pages/fabrics_page.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/pages/item_details_page.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/pages/item_group_page.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/pages/items_page.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/pages/model_page.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/pages/models_categories_page.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/pages/pages.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/pages/sewing_options_page.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/pages/size_guide_page.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/pages/unit_guides_page.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: AppRoutes.initial,
      page: () => AppInitializationPage(),
      binding: AppInitializationBinding(),
    ),
    GetPage(
      name: AppRoutes.bottomNavBar,
      page: () => BottomNavBarPage(),
      binding: BottomNavBinding(),
    ),
    GetPage(name: AppRoutes.tailoringCorePage, page: () => TailoringCorePage()),
    GetPage(
      name: AppRoutes.unitGuidesPage,
      page: () => UnitGuidesPage(),
      binding: UnitGuidesBinding(),
    ),

    GetPage(
      name: AppRoutes.modelsCategoriesPage,
      page: () => ModelsCategoriesPage(),
      binding: ModelCategoriesBinding(),
    ),

    GetPage(
      name: AppRoutes.modelsPage,
      page: () => ModelsPage(),
      bindings: [ModelCategoriesBinding(), ModelsBinding()],
    ),
    GetPage(
      name: AppRoutes.sizeGuidePage,
      page: () => SizeGuidePage(),
      binding: SizeGuidesBinding(),
    ),
    GetPage(
      name: AppRoutes.sewingOptionsPage,
      page: () => SewingOptionsPage(),
      binding: SewingOptionsBinding(),
    ),
    GetPage(
      name: AppRoutes.clothingTypesPage,
      page: () => ClothingTypesPage(),
      binding: ClothingTypesBinding(),
    ),

    GetPage(
      name: AppRoutes.itemGroupsPage,
      page: () => ItemGroupsPage(),
      binding: ItemGroupBinding(),
    ),
    GetPage(
      name: AppRoutes.itemsPage,
      page: () => ItemsPage(),
      bindings: [
        ItemTypeBinding(),
        ItemGroupBinding(),
        UnitGuidesBinding(),
        ItemUnitBinding(),
        ItemBinding(),
      ],
    ),
    GetPage(name: AppRoutes.itemDetailsPage, page: () => ItemDetailsPage()),
    GetPage(name: AppRoutes.orderPage, page: () => OrderPage()),

    GetPage(
      name: AppRoutes.orderCreationPage,
      page: () => OrderCreationPage(),
      bindings: [
        UnitGuidesBinding(),
        ItemUnitBinding(),
        ItemBinding(),
        SizeGuidesBinding(),
        ModelCategoriesBinding(), ModelsBinding(),
        SewingOptionsBinding(),
        //  ordersBinding()
      ],
    ),

    GetPage(
      name: AppRoutes.fabricCategoriesPage,
      page: () => FabricCategoriesPage(),
      binding: FabricCategoryBinding(),
    ),

    GetPage(
      name: AppRoutes.fabricsPage,
      page: () => FabricsPage(),
      bindings: [FabricCategoryBinding(), FabricsBinding()],
    ),
  ];
}
