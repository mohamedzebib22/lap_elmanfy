// feature/showproduct/logic/laptop_state.dart
import 'package:laptop_elmanfy/feature/showproduct/data/model/laptop_model.dart';

class LaptopState {
  final List<LaptopModel> allLaptops;
  final List<LaptopModel> filteredLaptops;
  final String selectedBrand;
  final String selectedCategory;

  LaptopState({
    required this.allLaptops,
    required this.filteredLaptops,
    required this.selectedBrand,
    required this.selectedCategory,
  });

  LaptopState copyWith({
    List<LaptopModel>? allLaptops,
    List<LaptopModel>? filteredLaptops,
    String? selectedBrand,
    String? selectedCategory,
  }) {
    return LaptopState(
      allLaptops: allLaptops ?? this.allLaptops,
      filteredLaptops: filteredLaptops ?? this.filteredLaptops,
      selectedBrand: selectedBrand ?? this.selectedBrand,
      selectedCategory: selectedCategory ?? this.selectedCategory,
    );
  }

  factory LaptopState.initial(List<LaptopModel> laptops) {
    return LaptopState(
      allLaptops: laptops,
      filteredLaptops: laptops,
      selectedBrand: "All",
      selectedCategory: "All",
    );
  }
}
