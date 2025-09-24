// feature/showproduct/presentation/widget/card_of_lab.dart
import 'package:flutter/material.dart';
import 'package:laptop_elmanfy/feature/showproduct/data/model/laptop_model.dart';

class CardOfLab extends StatelessWidget {
  final LaptopModel laptop;
  const CardOfLab({super.key, required this.laptop});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Container(
      margin:
          EdgeInsets.symmetric(vertical: width * 0.02, horizontal: width * 0.02),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey, width: 1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(16)),
            child: AspectRatio(
              aspectRatio: 16 / 9,
              child: Image.asset(laptop.image, fit: BoxFit.cover),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(width * 0.04),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(laptop.name,
                    style: TextStyle(
                        fontSize: width * 0.05, fontWeight: FontWeight.bold)),
                Text("Price: ${laptop.price} EGP",
                    style: TextStyle(
                        fontSize: width * 0.04, color: Colors.grey[700])),
                Text("CPU: ${laptop.cpu}",
                    style: TextStyle(
                        fontSize: width * 0.04, color: Colors.grey[700])),
                Text("RAM: ${laptop.ram}",
                    style: TextStyle(
                        fontSize: width * 0.04, color: Colors.grey[700])),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {},
                    child: const Text("View All Details"),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
