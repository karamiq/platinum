import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class TransactionsPage extends StatefulWidget {
  const TransactionsPage({super.key});

  @override
  State<TransactionsPage> createState() => _TransactionsPageState();
}

class _TransactionsPageState extends State<TransactionsPage> {
  // Mock transaction data
  final List<Transaction> _transactions = [
    Transaction(
      id: '1',
      type: TransactionType.transfer,
      amount: -150.00,
      description: 'Transfer to John Doe',
      date: DateTime.now().subtract(const Duration(hours: 2)),
      accountName: 'OverBridge Expert',
    ),
    Transaction(
      id: '2',
      type: TransactionType.deposit,
      amount: 2500.00,
      description: 'Salary Deposit',
      date: DateTime.now().subtract(const Duration(days: 1)),
      accountName: 'Checking Account',
    ),
    Transaction(
      id: '3',
      type: TransactionType.withdrawal,
      amount: -80.00,
      description: 'ATM Withdrawal',
      date: DateTime.now().subtract(const Duration(days: 2)),
      accountName: 'OverBridge Expert',
    ),
    Transaction(
      id: '4',
      type: TransactionType.purchase,
      amount: -45.67,
      description: 'Coffee Shop Purchase',
      date: DateTime.now().subtract(const Duration(days: 3)),
      accountName: 'Business Account',
    ),
    Transaction(
      id: '5',
      type: TransactionType.transfer,
      amount: -200.00,
      description: 'Bill Payment - Electric',
      date: DateTime.now().subtract(const Duration(days: 5)),
      accountName: 'Checking Account',
    ),
    Transaction(
      id: '6',
      type: TransactionType.deposit,
      amount: 1200.00,
      description: 'Freelance Payment',
      date: DateTime.now().subtract(const Duration(days: 7)),
      accountName: 'Business Account',
    ),
    Transaction(
      id: '7',
      type: TransactionType.withdrawal,
      amount: -120.00,
      description: 'ATM Withdrawal',
      date: DateTime.now().subtract(const Duration(days: 10)),
      accountName: 'Savings Account',
    ),
    Transaction(
      id: '8',
      type: TransactionType.purchase,
      amount: -89.99,
      description: 'Online Shopping',
      date: DateTime.now().subtract(const Duration(days: 12)),
      accountName: 'Credit Card',
    ),
  ];

  String _selectedFilter = 'All';
  final List<String> _filterOptions = ['All', 'Deposits', 'Withdrawals', 'Transfers', 'Purchases'];

  List<Transaction> get _filteredTransactions {
    switch (_selectedFilter) {
      case 'Deposits':
        return _transactions.where((t) => t.type == TransactionType.deposit).toList();
      case 'Withdrawals':
        return _transactions.where((t) => t.type == TransactionType.withdrawal).toList();
      case 'Transfers':
        return _transactions.where((t) => t.type == TransactionType.transfer).toList();
      case 'Purchases':
        return _transactions.where((t) => t.type == TransactionType.purchase).toList();
      default:
        return _transactions;
    }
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
          'Transactions',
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
                'Transaction History',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black87),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey[300]!),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _selectedFilter,
                    onChanged: (value) => setState(() => _selectedFilter = value!),
                    isExpanded: true,
                    icon: Icon(Icons.filter_list, color: Colors.grey[600]),
                    items: _filterOptions
                        .map(
                          (option) => DropdownMenuItem(
                            value: option,
                            child: Row(
                              children: [
                                Icon(
                                  Icons.account_balance_wallet,
                                  color: Theme.of(context).colorScheme.primary,
                                  size: 20,
                                ),
                                const SizedBox(width: 12),
                                Text(option),
                              ],
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: _filteredTransactions.isEmpty
                    ? const Center(
                        child: Text(
                          'No transactions found',
                          style: TextStyle(color: Colors.grey, fontSize: 16),
                        ),
                      )
                    : ListView.separated(
                        itemCount: _filteredTransactions.length,
                        separatorBuilder: (context, index) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final transaction = _filteredTransactions[index];
                          return _buildTransactionCard(transaction);
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTransactionCard(Transaction transaction) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: _getTransactionColor(transaction.type).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              _getTransactionIcon(transaction.type),
              color: _getTransactionColor(transaction.type),
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transaction.description,
                  style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                ),
                const SizedBox(height: 4),
                Text(transaction.accountName, style: TextStyle(color: Colors.grey[600], fontSize: 14)),
                const SizedBox(height: 4),
                Text(_formatDate(transaction.date), style: TextStyle(color: Colors.grey[500], fontSize: 12)),
              ],
            ),
          ),
          Text(
            '${transaction.amount >= 0 ? '+' : ''}\$${transaction.amount.abs().toStringAsFixed(2)}',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: transaction.amount >= 0 ? Colors.green : Colors.red,
            ),
          ),
        ],
      ),
    );
  }

  Color _getTransactionColor(TransactionType type) {
    switch (type) {
      case TransactionType.deposit:
        return Colors.green;
      case TransactionType.withdrawal:
        return Colors.red;
      case TransactionType.transfer:
        return const Color(0xFFFF6B9D);
      case TransactionType.purchase:
        return const Color(0xFF00BFFF);
    }
  }

  IconData _getTransactionIcon(TransactionType type) {
    switch (type) {
      case TransactionType.deposit:
        return Icons.arrow_downward;
      case TransactionType.withdrawal:
        return Icons.arrow_upward;
      case TransactionType.transfer:
        return Icons.compare_arrows;
      case TransactionType.purchase:
        return Icons.shopping_cart;
    }
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date).inDays;

    if (difference == 0) {
      return 'Today ${_formatTime(date)}';
    } else if (difference == 1) {
      return 'Yesterday ${_formatTime(date)}';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }

  String _formatTime(DateTime date) {
    final hour = date.hour > 12 ? date.hour - 12 : date.hour;
    final period = date.hour >= 12 ? 'PM' : 'AM';
    return '${hour == 0 ? 12 : hour}:${date.minute.toString().padLeft(2, '0')} $period';
  }
}

class Transaction {
  final String id;
  final TransactionType type;
  final double amount;
  final String description;
  final DateTime date;
  final String accountName;

  Transaction({
    required this.id,
    required this.type,
    required this.amount,
    required this.description,
    required this.date,
    required this.accountName,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      id: json['id'],
      type: TransactionType.values.firstWhere((e) => e.toString() == 'TransactionType.${json['type']}'),
      amount: json['amount'],
      description: json['description'],
      date: DateTime.parse(json['date']),
      accountName: json['accountName'],
    );
  }
}

enum TransactionType { deposit, withdrawal, transfer, purchase }
