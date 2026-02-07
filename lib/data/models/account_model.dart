// Model class for Account
import 'dart:ui';

class Account {
  final String name;
  final String title;
  final String cardNumber;
  final double balance;
  final AccountType accountType;

  Account({
    required this.name,
    required this.title,
    required this.cardNumber,
    required this.balance,
    required this.accountType,
  });

  List<Color> get gradientColors => accountType.gradientColors;
  String get accountTypeDisplayName => accountType.displayName;

  factory Account.fromJson(Map<String, dynamic> json) {
    return Account(
      name: json['name'] as String,
      title: json['title'] as String,
      cardNumber: json['cardNumber'] as String,
      balance: (json['balance'] as num).toDouble(),
      accountType: AccountType.values.firstWhere(
        (e) => e.toString().split('.').last == json['accountType'] as String,
        orElse: () => AccountType.checking,
      ),
    );
  }
}

enum AccountType { checking, savings, business, investment, creditCard, moneyMarket, certificate, joint }

// Account type utilities
extension AccountTypeExtension on AccountType {
  String get displayName {
    switch (this) {
      case AccountType.checking:
        return 'Checking Account';
      case AccountType.savings:
        return 'Savings Account';
      case AccountType.business:
        return 'Business Account';
      case AccountType.investment:
        return 'Investment Account';
      case AccountType.creditCard:
        return 'Credit Card';
      case AccountType.moneyMarket:
        return 'Money Market';
      case AccountType.certificate:
        return 'Certificate of Deposit';
      case AccountType.joint:
        return 'Joint Account';
    }
  }

  List<Color> get gradientColors {
    switch (this) {
      case AccountType.checking:
        return [
          const Color(0xFF1A1F71),
          const Color(0xFF2952A3),
          const Color(0xFF3D7AC7),
          const Color(0xFF5B9BD5),
        ];
      case AccountType.savings:
        return [
          const Color(0xFF20B2AA),
          const Color(0xFF48CAE4),
          const Color(0xFF90E0EF),
          const Color(0xFFCAF0F8),
        ];
      case AccountType.business:
        return [
          const Color(0xFF6C757D),
          const Color(0xFF495057),
          const Color(0xFF343A40),
          const Color(0xFF212529),
        ];
      case AccountType.investment:
        return [
          const Color(0xFF28A745),
          const Color(0xFF20C997),
          const Color(0xFF17A2B8),
          const Color(0xFF007BFF),
        ];
      case AccountType.creditCard:
        return [
          const Color(0xFFEB001B),
          const Color(0xFFF79E1B),
          const Color(0xFFFF5F00),
          const Color(0xFFFFB347),
        ];
      case AccountType.moneyMarket:
        return [
          const Color(0xFF6F42C1),
          const Color(0xFF8E44AD),
          const Color(0xFFAB47BC),
          const Color(0xFFBA68C8),
        ];
      case AccountType.certificate:
        return [
          const Color(0xFFE67E22),
          const Color(0xFFF39C12),
          const Color(0xFFF1C40F),
          const Color(0xFFE8B923),
        ];
      case AccountType.joint:
        return [
          const Color(0xFFE21836),
          const Color(0xFFE8384F),
          const Color(0xFFED5A6B),
          const Color(0xFFF27A88),
        ];
    }
  }
}
