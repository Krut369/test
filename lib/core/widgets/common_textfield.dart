import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CommonTextFormField extends StatelessWidget {
  const CommonTextFormField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.labelText,
    this.suffixIcon,
    this.enabled = true,
    this.keyboardType,
    this.inputFormatters,
    this.onChanged,
    this.focusNode,
    this.enablePadding = true,
  });

  final TextEditingController controller;
  final String hintText;
  final String labelText;
  final Widget? suffixIcon;
  final bool enabled;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String>? onChanged;
  final FocusNode? focusNode;
  final bool enablePadding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: enablePadding ? const EdgeInsets.symmetric(horizontal: 16.0) : EdgeInsets.zero,
      child: TextFormField(
        focusNode: focusNode,
        controller: controller,
        enabled: enabled,
        keyboardType: keyboardType,
        inputFormatters: inputFormatters,
        onChanged: onChanged,
        decoration: InputDecoration(
          hintText: hintText,
          labelText: labelText,
          suffixIcon: suffixIcon,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }
}
