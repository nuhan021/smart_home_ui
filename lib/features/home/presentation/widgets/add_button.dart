import 'package:flutter/material.dart';

class AddButton extends StatelessWidget {
  const AddButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.white,
          border: Border.all(color: Colors.black.withOpacity(0.1)),
        ),

        child: const Center(
          child: Icon(
            Icons.add_circle_outline,
            size: 80,
            color: Colors.grey,
          ),
        ),
      ),
    );
  }
}
