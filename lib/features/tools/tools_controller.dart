import 'package:get/get.dart';

class ToolsController extends GetxController {
  final List<String> categories = [
    'All',
    'Dosing',
    'Assessment',
    'Protocols',
    'Safety',
  ];

  final isFilterExpanded = false.obs;

  // Filter States
  final selectedSort = 'A -> Z'.obs;
  final selectedBadge = 'All Tools'.obs;
  final selectedCategory = 'All'.obs;

  void toggleFilter() {
    isFilterExpanded.value = !isFilterExpanded.value;
  }

  void selectSort(String sort) => selectedSort.value = sort;
  void selectBadge(String badge) => selectedBadge.value = badge;
  void selectCategoryByName(String category) =>
      selectedCategory.value = category;

  void resetFilters() {
    selectedSort.value = 'A -> Z';
    selectedBadge.value = 'All Tools';
    selectedCategory.value = 'All';
  }
}
