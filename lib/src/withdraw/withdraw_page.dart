import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:platinum/utils/widgets/form_fields/custom_text_form_field.dart';

class WithdrawPage extends StatefulWidget {
  const WithdrawPage({super.key});

  @override
  State<WithdrawPage> createState() => _WithdrawPageState();
}

class _WithdrawPageState extends State<WithdrawPage> {
  final _amountController = TextEditingController();
  String _selectedAccount = 'OverBridge Expert (••9018)';
  String _withdrawalMethod = 'ATM Withdrawal';

  final List<String> _accounts = [
    'OverBridge Expert (••9018)',
    'Business Account (••7821)',
    'Savings Account (••4532)',
    'Investment Account (••1234)',
  ];

  final List<String> _withdrawalMethods = ['ATM Withdrawal', 'Bank Counter', 'Mobile Withdrawal'];

  final List<Map<String, dynamic>> _nearbyATMs = [
    {
      'name': 'Main Street ATM',
      'distance': '0.2 km',
      'address': '123 Main Street',
      'available': true,
      'fees': '\$0',
    },
    {
      'name': 'Shopping Mall ATM',
      'distance': '0.8 km',
      'address': 'Central Shopping Mall',
      'available': true,
      'fees': '\$2.50',
    },
    {
      'name': 'Gas Station ATM',
      'distance': '1.1 km',
      'address': 'Shell Gas Station',
      'available': false,
      'fees': '\$3.00',
    },
  ];

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => context.pop(),
        ),
        title: const Text(
          'Withdraw Cash',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w600, fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Withdrawal Details',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black87),
              ),
              const SizedBox(height: 24),

              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // From Account
                      _buildSectionTitle('From Account'),
                      _buildDropdownField(
                        value: _selectedAccount,
                        items: _accounts,
                        onChanged: (value) => setState(() => _selectedAccount = value!),
                        icon: Icons.account_balance_wallet,
                      ),
                      const SizedBox(height: 20),

                      // Withdrawal Method
                      _buildSectionTitle('Withdrawal Method'),
                      _buildDropdownField(
                        value: _withdrawalMethod,
                        items: _withdrawalMethods,
                        onChanged: (value) => setState(() => _withdrawalMethod = value!),
                        icon: Icons.atm,
                      ),
                      const SizedBox(height: 20),
                      _buildSectionTitle('Amount'),
                      CustomTextFormField(
                        controller: _amountController,
                        hintText: 'Enter withdrawal amount',
                        prefixIcon: Icon(Icons.attach_money, color: Theme.of(context).colorScheme.primary),
                        keyboardType: TextInputType.number,
                      ),
                      const SizedBox(height: 20),

                      // Quick Amount Buttons
                      _buildSectionTitle('Quick Amounts'),
                      Row(
                        children: [
                          _buildQuickAmountButton('\$20'),
                          const SizedBox(width: 12),
                          _buildQuickAmountButton('\$50'),
                          const SizedBox(width: 12),
                          _buildQuickAmountButton('\$100'),
                          const SizedBox(width: 12),
                          _buildQuickAmountButton('\$200'),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Withdraw Button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: _processWithdrawal,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 2,
                  ),
                  child: const Text(
                    'Withdraw Cash',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black87),
      ),
    );
  }

  Widget _buildDropdownField({
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          onChanged: onChanged,
          isExpanded: true,
          icon: Icon(Icons.keyboard_arrow_down, color: Colors.grey[600]),
          items: items
              .map(
                (item) => DropdownMenuItem(
                  value: item,
                  child: Row(
                    children: [
                      Icon(icon, color: Theme.of(context).colorScheme.primary, size: 20),
                      const SizedBox(width: 12),
                      Text(item),
                    ],
                  ),
                ),
              )
              .toList(),
        ),
      ),
    );
  }

  Widget _buildQuickAmountButton(String amount) {
    return Expanded(
      child: Material(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          onTap: () {
            _amountController.text = amount.replaceAll('\$', '');
          },
          borderRadius: BorderRadius.circular(12),
          child: Container(
            height: 45,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey[300]!),
            ),
            child: Center(
              child: Text(
                amount,
                style: TextStyle(color: Colors.grey[700], fontWeight: FontWeight.w500),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _processWithdrawal() {
    if (_amountController.text.isEmpty) {
      _showErrorDialog('Please enter a withdrawal amount.');
      return;
    }

    final amount = double.tryParse(_amountController.text);
    if (amount == null || amount <= 0) {
      _showErrorDialog('Please enter a valid amount.');
      return;
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Withdrawal Confirmation'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('From: $_selectedAccount'),
            Text('Amount: \$${_amountController.text}'),
            Text('Method: $_withdrawalMethod'),
            const SizedBox(height: 12),
            const Text(
              'Please confirm your withdrawal request.',
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _showSuccessDialog();
            },
            child: const Text('Confirm'),
          ),
        ],
      ),
    );
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Error'),
        content: Text(message),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))],
      ),
    );
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Withdrawal Successful'),
        content: const Text(
          'Your withdrawal request has been processed. '
          'Please collect your cash from the selected ATM or location.',
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              context.pop(); // Return to home page
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}
