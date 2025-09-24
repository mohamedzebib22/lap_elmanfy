// feature/showproduct/logic/laptop_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laptop_elmanfy/feature/showproduct/data/cubit/laptop_state.dart';
import 'package:laptop_elmanfy/feature/showproduct/data/model/laptop_model.dart';


class LaptopCubit extends Cubit<LaptopState> {
  LaptopCubit(List<LaptopModel> laptops) : super(LaptopState.initial(laptops));

  void setBrand(String brand) {
    emit(state.copyWith(selectedBrand: brand));
    _applyFilters();
  }

  void setCategory(String category) {
    emit(state.copyWith(selectedCategory: category));
    _applyFilters();
  }

  void _applyFilters() {
    final filtered = state.allLaptops.where((laptop) {
      final brandOk =
          state.selectedBrand == "All" || laptop.brand == state.selectedBrand;
      final categoryOk = state.selectedCategory == "All" ||
          laptop.category == state.selectedCategory;
      return brandOk && categoryOk;
    }).toList();

    emit(state.copyWith(filteredLaptops: filtered));
  }
}
