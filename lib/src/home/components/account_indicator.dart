import 'package:flutter/material.dart';
import 'package:platinum/data/models/account_model.dart';

class AccountIndicator extends StatelessWidget {
  final List<Account> accounts;
  final int currentIndex;
  final ValueChanged<int> onSelect;

  const AccountIndicator({
    super.key,
    required this.accounts,
    required this.currentIndex,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        accounts.length,
        (index) => GestureDetector(
          onTap: () => onSelect(index),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            margin: const EdgeInsets.symmetric(horizontal: 4),
            width: currentIndex == index ? 24 : 8,
            height: 8,
            decoration: BoxDecoration(
              color: currentIndex == index ? accounts[index].gradientColors[2] : Colors.grey[300],
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ),
      ),
    );
  }
}
