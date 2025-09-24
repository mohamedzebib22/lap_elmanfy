import 'package:flutter/material.dart';
import 'package:laptop_elmanfy/feature/showproduct/presentation/view/showproduct_view.dart';

void main() {
  runApp(const LabTopElmanfy());
}

class LabTopElmanfy extends StatelessWidget {
  const LabTopElmanfy({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        ShowProductPage.routeName: (context) =>  ShowProductPage(),
      
      },
      initialRoute: ShowProductPage.routeName,
    );
  }
}
