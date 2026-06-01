import 'package:flutter/material.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    required this.controller,
    required this.label,
    required this.icon,
    required this.onSubmitted,
    this.keyboardType,
  });

  final TextEditingController controller;
  final String label;
  final IconData icon;
  final ValueChanged<String> onSubmitted;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      textInputAction: TextInputAction.search,
      onSubmitted: onSubmitted,
      decoration: appInputDecoration(context, label: label, icon: icon),
    );
  }
}

InputDecoration appInputDecoration(
  BuildContext context, {
  required String label,
  required IconData icon,
}) {
  return InputDecoration(
    filled: true,
    fillColor: Theme.of(context).colorScheme.surface,
    labelText: label,
    prefixIcon: Icon(icon),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide.none,
    ),
    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
  );
}
