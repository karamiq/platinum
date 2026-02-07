import 'package:flutter/material.dart';
import 'package:platinum/data/providers/transfer_provider.dart';
import 'package:platinum/common_lib.dart';

class TransferPage extends ConsumerStatefulWidget {
  const TransferPage({super.key});

  @override
  ConsumerState<TransferPage> createState() => _TransferPageState();
}

class _TransferPageState extends ConsumerState<TransferPage> {
  final _amountController = TextEditingController();
  final _accountIdController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  String _selectedAccount = 'OverBridge Expert (••9018)';

  final List<String> _accounts = [
    'OverBridge Expert (••9018)',
    'Business Account (••7821)',
    'Savings Account (••4532)',
    'Investment Account (••1234)',
  ];

  @override
  void dispose() {
    _amountController.dispose();
    _accountIdController.dispose();
    super.dispose();
  }

  Future<void> _processTransfer() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    final amount = double.tryParse(_amountController.text);

    try {
      final transferData = {
        'fromAccount': _selectedAccount,
        'toAccount': _accountIdController.text,
        'amount': amount,
      };

      await ref.read(transferProvider.notifier).executeTransfer(transferData);
    } catch (error) {}
  }

  @override
  Widget build(BuildContext context) {
    final transferState = ref.watch(transferProvider);
    final isLoading = transferState.isLoading;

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
          'Transfer Money',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w600, fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Transfer Details',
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

                        // Account ID
                        _buildSectionTitle('Account ID'),
                        CustomTextFormField(
                          controller: _accountIdController,
                          hintText: 'Enter recipient account ID',
                          prefixIcon: Icon(
                            Icons.account_circle,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter recipient account ID';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 20),

                        // Amount
                        _buildSectionTitle('Amount'),
                        CustomTextFormField(
                          controller: _amountController,
                          hintText: 'Enter amount',
                          prefixIcon: Icon(Icons.attach_money, color: Theme.of(context).colorScheme.primary),
                          keyboardType: TextInputType.number,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter amount';
                            }
                            final amount = double.tryParse(value);
                            if (amount == null || amount <= 0) {
                              return 'Please enter a valid amount';
                            }
                            return null;
                          },
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Transfer Button
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: isLoading ? null : _processTransfer,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      elevation: 2,
                    ),
                    child: isLoading
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                            ),
                          )
                        : const Text(
                            'Transfer Now',
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                          ),
                  ),
                ),
              ],
            ),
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
        borderRadius: BorderRadius.circular(16),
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

  void _showSuccessDialog(String transactionId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Transfer Successful'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Your transfer has been processed successfully.'),
            const SizedBox(height: 8),
            Text(
              'Transaction ID: $transactionId',
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
            ),
          ],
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
