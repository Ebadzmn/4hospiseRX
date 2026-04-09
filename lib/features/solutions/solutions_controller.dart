import 'package:get/get.dart';

class SolutionsController extends GetxController {
  final List<String> solutionCategories = [
    'PBM Pharmacy',
    'Macy Catheter',
    'DME Solutions',
    'Clinical Logistics'
  ];
  
  final selectedCategory = 'PBM Pharmacy'.obs;

  void selectCategory(String category) {
    selectedCategory.value = category;
  }
}
