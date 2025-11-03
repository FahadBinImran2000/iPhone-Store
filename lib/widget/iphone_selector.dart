import 'package:flutter/material.dart';

class IPhoneSelector extends StatelessWidget {
  final List<Map<String, dynamic>> models;
  final int selectedIndex;
  final ValueChanged<int> onSelect;

  const IPhoneSelector({
    super.key,
    required this.models,
    required this.selectedIndex,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(models.length, (index) {
        final isSelected = selectedIndex == index;
        return GestureDetector(
          onTap: () => onSelect(index),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            margin: const EdgeInsets.symmetric(horizontal: 8),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: isSelected
                  ? Colors.black.withOpacity(0.25)
                  : Colors.white.withOpacity(0.2),
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white,
                width: isSelected ? 2 : 1,
              ),
            ),
            child: Image.asset(
              models[index]["image"],
              height: 40,
            ),
          ),
        );
      }),
    );
  }
}
