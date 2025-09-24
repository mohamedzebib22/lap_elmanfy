// feature/showproduct/presentation/pages/show_product_page.dart


import 'package:flutter/material.dart';
import 'package:laptop_elmanfy/core/utils/widgets/custom_text_feild.dart';

import 'package:laptop_elmanfy/feature/showproduct/data/model/laptop_model.dart';

import 'package:laptop_elmanfy/feature/showproduct/presentation/widget/card_of_lab.dart';
import 'package:laptop_elmanfy/feature/showproduct/presentation/widget/filter_bottom_sheet.dart';

class ShowProductPage extends StatelessWidget {
  const ShowProductPage({super.key, required this.laptopModel});
  final LaptopModel laptopModel;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Laptops"),
        actions: [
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
      body:  ShowProductPageBody(),
    );
  }
}

class ShowProductPageBody extends StatelessWidget {
  const ShowProductPageBody({super.key, });
  
  @override
  Widget build(BuildContext context) {
    List<LaptopModel> dummyLaptops = [
      LaptopModel(
        name: "HP EliteBook",
        brand: "HP",
        category: "Business",
        price: 15000,
        cpu: "Intel Core i5",
        ram: "16GB",
        image: "assets/images/test.jfif",
      ),
      LaptopModel(
        name: "Dell XPS",
        brand: "Dell",
        category: "Ultrabook",
        price: 20000,
        cpu: "Intel Core i7",
        ram: "16GB",
        image: "assets/images/test.jfif",
      ),
      LaptopModel(
        name: "Asus ROG",
        brand: "Asus",
        category: "Gaming",
        price: 25000,
        cpu: "Intel Core i9",
        ram: "32GB",
        image: "assets/images/test.jfif",
      ),
    ];

    return Column(
      children: [
        CustomTextFeild(
          hintText: 'Search Laptop',
          isFill: true,
          fillColor: Colors.grey.withOpacity(0.5),
          prefix: const Icon(Icons.search),
        ),
        const SizedBox(height: 10),

        Expanded(
          child: ListView.builder(
            itemCount: dummyLaptops.length,
            itemBuilder: (_, index) {
              return CardOfLab(laptop: dummyLaptops[index]);
            },
          ),
        ),
      ],
    );
  }
}
