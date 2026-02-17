import 'package:flutter/material.dart';
import 'package:asint/core/theme/app_colors.dart';

class StepRadioList<T> extends StatelessWidget {
  final List<T> items;
  final String Function(T) itemLabel;
  final T? groupValue;
  final ValueChanged<T?> onChanged;

  const StepRadioList({
    super.key,
    required this.items,
    required this.itemLabel,
    required this.groupValue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      separatorBuilder: (_, index) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final item = items[index];
        
        return RadioListTile<T>(
          title: Text(
            itemLabel(item),
            style: const TextStyle(fontSize: 16),
          ),
          value: item,
          groupValue: groupValue,
          onChanged: onChanged,
          contentPadding: EdgeInsets.zero,
          activeColor: AppColors.accentBlue,
          // dense: true, // Optional: makes it tighter
        );
      },
    );
  }
}
