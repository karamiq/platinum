import 'package:platinum/src/auth/login_page.dart';
import 'package:platinum/src/auth/register_page.dart';
import 'package:platinum/src/home/home_page.dart';
import 'package:platinum/src/account/account_page.dart';
import 'package:platinum/src/account/add_new_card_page.dart';
import 'package:platinum/src/transfer/transfer_page.dart';
import 'package:platinum/src/withdraw/withdraw_page.dart';
import 'package:platinum/src/profile/user_profile_page.dart';
import 'package:platinum/src/transactions/transactions_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final Provider<GoRouter> routerProvider = Provider((ref) => router);

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

final router = GoRouter(
  debugLogDiagnostics: true,
  initialLocation: RoutesDocument.home,
  navigatorKey: _rootNavigatorKey,
  routes: [
    GoRoute(
      parentNavigatorKey: _rootNavigatorKey,
      path: RoutesDocument.home,
      builder: (context, state) => const HomePage(),
    ),
    GoRoute(path: RoutesDocument.login, builder: (context, state) => const LoginPage()),
    GoRoute(path: RoutesDocument.register, builder: (context, state) => const RegisterPage()),
    GoRoute(
      parentNavigatorKey: _rootNavigatorKey,
      path: RoutesDocument.account,
      builder: (context, state) => const AccountPage(),
    ),
    GoRoute(
      parentNavigatorKey: _rootNavigatorKey,
      path: RoutesDocument.addNewCard,
      builder: (context, state) => const AddNewCardPage(),
    ),
    GoRoute(
      parentNavigatorKey: _rootNavigatorKey,
      path: RoutesDocument.transfer,
      builder: (context, state) => const TransferPage(),
    ),
    GoRoute(
      parentNavigatorKey: _rootNavigatorKey,
      path: RoutesDocument.withdraw,
      builder: (context, state) => const WithdrawPage(),
    ),
    GoRoute(
      parentNavigatorKey: _rootNavigatorKey,
      path: RoutesDocument.profile,
      builder: (context, state) => const UserProfilePage(),
    ),
    GoRoute(
      parentNavigatorKey: _rootNavigatorKey,
      path: RoutesDocument.transactions,
      builder: (context, state) => const TransactionsPage(),
    ),
  ],
);

class RoutesDocument {
  const RoutesDocument._();
  static const String home = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String account = '/account';
  static const String addNewCard = '/add-new-card';
  static const String transfer = '/transfer';
  static const String withdraw = '/withdraw';
  static const String profile = '/profile';
  static const String transactions = '/transactions';
}
