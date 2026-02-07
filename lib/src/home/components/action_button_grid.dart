import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:platinum/src/home/components/action_button.dart';
import 'package:platinum/router/app_router.dart';

class ActionButtonsGrid extends StatelessWidget {
  const ActionButtonsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _row([
          ActionButton(
            icon: Icons.account_balance_wallet,
            label: 'Accounts',
            color: Theme.of(context).colorScheme.primary,
            onTap: () => context.push(RoutesDocument.account),
          ),
          ActionButton(
            icon: Icons.compare_arrows,
            label: 'Transfer',
            color: Theme.of(context).colorScheme.primary,
            onTap: () => context.push(RoutesDocument.transfer),
          ),
          ActionButton(
            icon: Icons.atm,
            label: 'Withdraw',
            color: Theme.of(context).colorScheme.primary,
            onTap: () => context.push(RoutesDocument.withdraw),
          ),
        ]),
        const SizedBox(height: 16),
        _row([
          ActionButton(
            icon: Icons.receipt_long,
            label: 'Transactions',
            color: Theme.of(context).colorScheme.primary,
            onTap: () => context.push(RoutesDocument.transactions),
          ),
        ]),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _row(List<Widget> children) {
    return Row(
      children: children
          .map(
            (e) => Expanded(
              child: Padding(padding: const EdgeInsets.symmetric(horizontal: 8), child: e),
            ),
          )
          .toList(),
    );
  }
}
