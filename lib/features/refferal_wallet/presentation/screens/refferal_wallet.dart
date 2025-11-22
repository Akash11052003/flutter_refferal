import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/mockTransactions.dart';
import '../../domain/entities/refferal_wallet_entities.dart';


class ReferralWalletScreen extends ConsumerStatefulWidget {
  const ReferralWalletScreen({super.key});

  @override
  ConsumerState<ReferralWalletScreen> createState() => _ReferralWalletScreenState();
}

class _ReferralWalletScreenState extends ConsumerState<ReferralWalletScreen> {
  static const Color primaryGreen = Color(0xFF4CAF50);
  static const Color darkGreen = Color(0xFF388E3C);
  static const Color lightGreenBg = Color(0xFFE8F5E9);

  // Mock Data for Transaction History



  int _calculateBalance() {
    int balance = 0;
    for (final entry in mockTransactions) {
      if (entry.status == 'Pending') {
        continue;
      }
      final amountValue = int.tryParse(entry.amount.replaceAll(RegExp(r'[^\d]'), '')) ?? 0;

      if (entry.isCredit) {
        balance += amountValue;
      } else {
        balance -= amountValue;
      }
    }
    return balance;
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildCustomHeader(context),

            _buildBalanceCard(),

            const Text(
              'Transaction History',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 16),

            ...mockTransactions.map(_buildTransactionItem).toList(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomHeader(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(0, 16.0, 0, 24.0),
        child: Row(
          children: [
            IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.black87),
              onPressed: () => Navigator.of(context).pop(),
            ),
            const SizedBox(width: 8),
            const Text(
              'Referral Wallet',
              style: TextStyle(
                fontSize: 20,
                color: Colors.black54,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBalanceCard() {
    final currentBalance = _calculateBalance();

    return Container(width: 500,
      padding: const EdgeInsets.all(24.0),
      margin: const EdgeInsets.only(bottom: 24.0),
      decoration: BoxDecoration(
        color: lightGreenBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: primaryGreen.withOpacity(0.5), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Remaining Balance',
            style: TextStyle(
              fontSize: 16,
              color: Colors.black87,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '₹$currentBalance',
            style: const TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.bold,
              color: primaryGreen,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Available to use for subscriptions',
            style: TextStyle(
              fontSize: 14,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionItem(TransactionEntry entry) {
    Color amountColor = entry.isCredit ? primaryGreen : Colors.red.shade600;
    IconData iconData = entry.isCredit ? Icons.trending_up : Icons.trending_down;
    Color iconBackgroundColor = entry.isCredit ? primaryGreen.withOpacity(0.1) : Colors.red.withOpacity(0.1);
    Color iconColor = entry.isCredit ? primaryGreen : Colors.red.shade600;

    if (entry.status == 'Pending') {
      amountColor = Colors.orange.shade700;
      iconData = Icons.access_time_filled;
      iconBackgroundColor = Colors.orange.withOpacity(0.1);
      iconColor = Colors.orange.shade700;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Icon
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: iconBackgroundColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              iconData,
              color: iconColor,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  entry.title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  entry.date,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade500,
                  ),
                ),
              ],
            ),
          ),

          // Amount and Status
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                entry.amount,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: amountColor,
                ),
              ),
              if (entry.status.isNotEmpty) ...[
                const SizedBox(height: 4),
                Text(
                  entry.status,
                  style: TextStyle(
                    fontSize: 14,
                    color: amountColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}