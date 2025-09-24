import 'package:flutter/material.dart';

class FilterBottomSheet extends StatefulWidget {
  const FilterBottomSheet({super.key});

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {

  final List<String> brands = ["All Brands", "HP", "Dell", "Lenovo", "Asus"];
  String selectedBrand = "All Brands";

  double minPrice = 0;
  double maxPrice = 2000;
  RangeValues priceRange = const RangeValues(0, 2000);

  final List<String> categories = [
    "Ultrabook",
    "Convertible",
    "Business",
    "Gaming",
    "Budget"
  ];
  List<String> selectedCategories = [];

  final List<String> sortOptions = [
    "Name (A-Z)",
    "Name (Z-A)",
    "Price (Low to High)",
    "Price (High to Low)",
  ];
  String selectedSort = "Name (A-Z)";

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
        
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Filters",
                    style:
                        TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Brand
            const Text("Brand",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: selectedBrand,
              items: brands
                  .map((b) => DropdownMenuItem(value: b, child: Text(b)))
                  .toList(),
              onChanged: (val) => setState(() => selectedBrand = val!),
              decoration: InputDecoration(
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8)),
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              ),
            ),

            const SizedBox(height: 20),

            // Price Range
            const Text("Price Range",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            RangeSlider(
              inactiveColor: Colors.green,
              activeColor: Colors.black,
              values: priceRange,
              min: minPrice,
              max: maxPrice,
              divisions: 100 ,
              labels: RangeLabels(
                "\$${priceRange.start.round()}",
                "\$${priceRange.end.round()}",
              ),
              onChanged: (values) =>
                  setState(() => priceRange = values),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("\$${priceRange.start.round()}"),
                Text("\$${priceRange.end.round()}"),
              ],
            ),

            const SizedBox(height: 20),

            // Category
            const Text("Category",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            ...categories.map((c) => CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(c),
                  value: selectedCategories.contains(c),
                  onChanged: (val) {
                    setState(() {
                      if (val == true) {
                        selectedCategories.add(c);
                      } else {
                        selectedCategories.remove(c);
                      }
                    });
                  },
                )),

            const SizedBox(height: 20),

            // Sort By
            const Text("Sort By",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: selectedSort,
              items: sortOptions
                  .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                  .toList(),
              onChanged: (val) => setState(() => selectedSort = val!),
              decoration: InputDecoration(
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8)),
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              ),
            ),

            const SizedBox(height: 30),

            // Apply button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context, {
                    "brand": selectedBrand,
                    "priceRange": priceRange,
                    "categories": selectedCategories,
                    "sort": selectedSort,
                  });
                },
                child: const Text("Apply Filters"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
