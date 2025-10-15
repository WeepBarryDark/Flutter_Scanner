import 'package:flutter/material.dart';

class PrintTemplate extends StatelessWidget {
  const PrintTemplate({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text("Print template"),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}