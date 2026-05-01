import 'package:flutter/material.dart';
import 'models/operation_model.dart'; // ✅ IMPORTANT

class OperationItem {
  final String title;
  final IconData icon;
  final OperationModel model;

  OperationItem({
    required this.title,
    required this.icon,
    required this.model,
  });
}