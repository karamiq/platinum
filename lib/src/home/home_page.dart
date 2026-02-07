import 'package:flutter/material.dart';
import 'package:platinum/data/models/account_model.dart';
import 'package:platinum/src/home/components/account_indicator.dart';
import 'package:platinum/src/home/components/action_button_grid.dart';
import 'package:platinum/src/home/components/account_toolbar.dart';
import 'package:platinum/src/home/components/credit_card_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentAccountIndex = 0;

  final List<Account> _accounts = [
    Account(
      name: 'Gega Smith',
      title: 'OverBridge Expert',
      cardNumber: '4756 •••• •••• 9018',
      balance: 3469.52,
      accountType: AccountType.checking,
    ),
    Account(
      name: 'Gega Smith',
      title: 'Business Account',
      cardNumber: '5234 •••• •••• 7821',
      balance: 12845.30,
      accountType: AccountType.business,
    ),
    Account(
      name: 'Gega Smith',
      title: 'Savings Account',
      cardNumber: '6011 •••• •••• 4532',
      balance: 8234.67,
      accountType: AccountType.savings,
    ),
    Account(
      name: 'Gega Smith',
      title: 'Investment Account',
      cardNumber: '3782 •••• •••• 1234',
      balance: 25678.90,
      accountType: AccountType.investment,
    ),
  ];

  void _switchToNextAccount() {
    setState(() {
      _currentAccountIndex = (_currentAccountIndex + 1) % _accounts.length;
    });
  }

  void _switchToPreviousAccount() {
    setState(() {
      _currentAccountIndex = (_currentAccountIndex - 1 + _accounts.length) % _accounts.length;
    });
  }

  void _switchToAccount(int index) {
    setState(() {
      _currentAccountIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AccountToolbar(
                  accounts: _accounts,
                  currentAccountIndex: _currentAccountIndex,
                  onAccountChanged: _switchToAccount,
                ),
                const SizedBox(height: 8),

                CreditCardWidget(
                  account: _accounts[_currentAccountIndex],
                  currentIndex: _currentAccountIndex,
                  onSwipeLeft: _switchToNextAccount,
                  onSwipeRight: _switchToPreviousAccount,
                ),

                const SizedBox(height: 16),

                AccountIndicator(
                  accounts: _accounts,
                  currentIndex: _currentAccountIndex,
                  onSelect: _switchToAccount,
                ),

                const SizedBox(height: 32),
                const ActionButtonsGrid(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
