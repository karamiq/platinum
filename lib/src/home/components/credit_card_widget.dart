import 'package:flutter/material.dart';
import 'package:platinum/data/models/account_model.dart';

class CreditCardWidget extends StatelessWidget {
  final Account account;
  final int currentIndex;

  final VoidCallback onSwipeLeft;
  final VoidCallback onSwipeRight;

  const CreditCardWidget({
    super.key,
    required this.account,
    required this.currentIndex,
    required this.onSwipeLeft,
    required this.onSwipeRight,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onHorizontalDragEnd: (details) {
        if (details.primaryVelocity == null) return;

        if (details.primaryVelocity! < 0) {
          onSwipeLeft();
        } else if (details.primaryVelocity! > 0) {
          onSwipeRight();
        }
      },
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        transitionBuilder: (child, animation) {
          return FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position: Tween<Offset>(begin: const Offset(0.1, 0), end: Offset.zero).animate(animation),
              child: child,
            ),
          );
        },
        child: Material(
          key: ValueKey(currentIndex),
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          child: InkWell(
            borderRadius: BorderRadius.circular(20),
            splashColor: Colors.white.withOpacity(0.3),
            highlightColor: Colors.white.withOpacity(0.1),
            child: Ink(
              width: double.infinity, // 🔥 FULL WIDTH FIX
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: account.gradientColors,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Stack(
                children: [
                  _DecorativeCircles(account: account),
                  _CardContent(account: account),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DecorativeCircles extends StatelessWidget {
  final Account account;

  const _DecorativeCircles({required this.account});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          right: -30,
          top: -30,
          child: Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
              color: account.gradientColors.last.withOpacity(0.5),
              shape: BoxShape.circle,
            ),
          ),
        ),
        Positioned(
          right: 60,
          top: 40,
          child: Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: account.gradientColors[account.gradientColors.length - 2].withOpacity(0.4),
              shape: BoxShape.circle,
            ),
          ),
        ),
      ],
    );
  }
}

class _CardContent extends StatelessWidget {
  final Account account;

  const _CardContent({required this.account});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    account.title,
                    style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 8),
                ],
              ),
              Text(
                account.accountTypeDisplayName,
                style: const TextStyle(color: Colors.white70, fontSize: 14, fontWeight: FontWeight.w500),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    account.cardNumber,
                    style: const TextStyle(color: Colors.white, fontSize: 16, letterSpacing: 1.5),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '\$${account.balance.toStringAsFixed(2)}',
                    style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              Text(
                account.name,
                style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
