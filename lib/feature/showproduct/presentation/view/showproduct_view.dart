import 'package:flutter/material.dart';
import 'package:laptop_elmanfy/feature/showproduct/data/model/laptop_model.dart';
import 'package:laptop_elmanfy/feature/showproduct/presentation/widget/filter_bottom_sheet.dart';
import 'package:laptop_elmanfy/feature/showproduct/presentation/widget/showproduct_widget.dart';

class ShowProductPage extends StatelessWidget {
  const ShowProductPage({super.key, });
  static const String routeName = '/showproduct';

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: buildAppBar(context: context), body:  ShowProductPageBody());
  }

  AppBar buildAppBar({required BuildContext context}) {
    return AppBar(
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(Icons.arrow_back),
          const Text('Back', style: TextStyle(fontSize: 16)),
          Row(
            children: [
              const Icon(Icons.computer_outlined, color: Colors.blue),
              const Text('TechStore', style: TextStyle(fontSize: 20)),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.filter_alt_outlined),
            onPressed: () async {
              final result = await showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                builder: (_) => const FilterBottomSheet(),
              );

              if (result != null) {
                print(result); // هنا تقدر تبعتها للـ Cubit أو API
              }
            },
          ),
        ],
      ),
    );
  }
}
