import 'package:flutter/material.dart';

/// INPUT FIELD
Widget input(
  String label, {
  bool pass = false,
  TextEditingController? controller,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: const TextStyle(
          fontWeight: FontWeight.w500,
        ),
      ),
      const SizedBox(height: 8),
      TextField(
        controller: controller,
        obscureText: pass,
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    ],
  );
}

/// BUTTON
Widget button(
  String text,
  Color color,
  VoidCallback onPressed,
) {
  return SizedBox(
    width: double.infinity,
    height: 50,
    child: ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      onPressed: onPressed,
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 16,
          color: Colors.white,
        ),
      ),
    ),
  );
}

/// SOCIAL LOGIN ROW
Widget socialRow() {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      _socialItem('assets/icons/facebook.png'),
      const SizedBox(width: 16),
      _socialItem('assets/icons/google.png'),
      const SizedBox(width: 16),
      _socialItem('assets/icons/apple.png'),
    ],
  );
}

Widget _socialItem(String asset) {
  return Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey.shade300),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Image.asset(
      asset,
      width: 24,
      height: 24,
    ),
  );
}
