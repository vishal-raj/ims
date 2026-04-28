import 'package:flutter/material.dart';

class SortDropdown extends StatelessWidget {
  final String value;
  final Function(String) onChanged;

  const SortDropdown({super.key, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(10),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          items: const [
            'Newest',
            'Oldest',
            'Price Low',
            'Price High',
            'Qty Low',
            'Qty High',
          ].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
          onChanged: (val) => onChanged(val!),
        ),
      ),
    );
  }
}
