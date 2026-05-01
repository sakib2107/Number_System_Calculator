import 'package:flutter/material.dart';
Widget buildInput(
    TextEditingController controller,
    String hint,
    Function(String) onChanged,
    VoidCallback onClear,
    ) {
  return TextField(
    controller: controller,
    onChanged: onChanged,
    style: const TextStyle(fontSize: 16),
    decoration: InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(color: Colors.grey.shade500),
      filled: true,
      fillColor: const Color(0xFFF2F3F7),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 14,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.blue, width: 1),
      ),
      suffixIcon: controller.text.isNotEmpty
          ? IconButton(
        icon: const Icon(Icons.close),
        onPressed: onClear,
      )
          : null,
    ),
  );
}