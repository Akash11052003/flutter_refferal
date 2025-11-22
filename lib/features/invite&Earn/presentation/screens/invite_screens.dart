import 'package:fitkhao_refferal/core/utils/responsive_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../refferal_history/presentation/screens/refferal_history_screens.dart';
import '../../../refferal_wallet/domain/entities/mockTransactions.dart';
import '../../../refferal_wallet/presentation/screens/refferal_wallet.dart';

class InviteAndEarnScreen extends StatelessWidget {
  const InviteAndEarnScreen({super.key});

  // Base colors
  static const Color primaryGreen = Color(0xFF4CAF50);
  static const Color darkGreen = Color(0xFF388E3C);
  static const Color lightGreenBg = Color(0xFFE8F5E9);

  int _calculateTotalEarnings() {
    int total = 0;
    for (final entry in mockTransactions) {
      // Only count successful credits (Referral Bonuses) as total earning
      if (entry.isCredit && entry.status != 'Pending') {
        // Safely parse the numeric value, removing non-digit characters
        final amountValue = int.tryParse(entry.amount.replaceAll(RegExp(r'[^\d]'), '')) ?? 0;
        total += amountValue;
      }
    }
    return total;
  }

  // Helper function to calculate total successful referrals
  int _calculateTotalReferrals() {
    int count = 0;
    for (final entry in mockTransactions) {
      // Assuming a 'Referral Bonus' transaction that is not Pending equals one successful referral
      if (entry.title.contains('Referral Bonus') && entry.status != 'Pending') {
        count++;
      }
    }
    return count;
  }

  @override
  Widget build(BuildContext context) {
    final responsive=context.responsive;
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            SizedBox(height: responsive.rh(30),),
            RichText(
              text: TextSpan(
                  text: 'fit',
                  style: TextStyle(
                      color: Colors.black,
                      fontSize: responsive.fontSize(25),
                      decoration: TextDecoration.underline,
                      fontWeight: FontWeight.w300
                  ),
                  children: <TextSpan>[
                    TextSpan(
                        text: 'Khao',
                        style: TextStyle(
                            fontWeight: FontWeight.w700,
                            decoration: TextDecoration.none,
                            color: const Color(0xFF5D9E40),
                            fontSize: responsive.fontSize(25)
                        )
                    )
                  ]
              ),
            ),
            SizedBox(height: responsive.rh(10),),
            const Text(
              'Invite & Earn',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 24),

            _buildMetricsCard(responsive),
            const SizedBox(height: 32),

            Center(
              child: const Text(
                'Invite Friends',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Share your unique code and earn rewards when anyone subscribe to any FitKhao plan.',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade600,
                fontWeight: FontWeight.bold,

              ),
            ),
            const SizedBox(height: 16),


            _buildReferralCode(context),
            const SizedBox(height: 12),


            _buildOrDivider(),
            const SizedBox(height: 12),


            _buildShareLinkButton(context),
            const SizedBox(height: 40),

            _buildActionButton(
              icon: Icons.history,
              title: 'Referral History',
              onTap: () {
                // ScaffoldMessenger.of(context).showSnackBar(
                //   const SnackBar(content: Text('Navigating to Referral History...')),
                // );
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => const ReferralHistoryScreen(),
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
            _buildActionButton(
              icon: Icons.account_balance_wallet_outlined,
              title: 'Referral Wallet',
              onTap: () {
                // ScaffoldMessenger.of(context).showSnackBar(
                //   const SnackBar(content: Text('Navigating to Referral Wallet...')),
                // );
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => const ReferralWalletScreen(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricsCard(ResponsiveUtils responsive) {
    final totalEarnings = _calculateTotalEarnings();
    final totalReferrals = _calculateTotalReferrals();

    Widget metricItem({required String title, required String value}) {
      return Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade700,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: primaryGreen,
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(22.0),
      decoration: BoxDecoration(
        color: lightGreenBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: primaryGreen.withOpacity(0.3), width: 1),
        boxShadow: [
          BoxShadow(
            color: primaryGreen.withOpacity(0.1),
            spreadRadius: 2,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          metricItem(title: 'Total Earning', value: '₹$totalEarnings'),
          SizedBox(width: 130,),
          // Vertical Divider
          // Container(
          //   height: 60,
          //   width: 1,
          //   color: Colors.grey.shade300,
          // ),
          metricItem(title: 'Total Referrals', value: '$totalReferrals'),
        ],
      ),
    );
  }

  Widget _buildReferralCode(BuildContext context) {
    const String referralCode = 'HCMKGVY';

    // Function to simulate copying to clipboard
    void copyToClipboard() {
      Clipboard.setData(const ClipboardData(text: referralCode));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Copied referral code: $referralCode'),
          backgroundColor: primaryGreen,
        ),
      );
    }

    return Container(padding: EdgeInsets.only(top: 0),
      // height: 55,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.green.shade600,width: 1.5),
      ),
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
              child: Text(
                referralCode,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ),
          ),
          InkWell(
            onTap: copyToClipboard,
            child: Container(width: 90,
              margin: EdgeInsets.only(right: 8,top: 5,bottom: 4),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              decoration: const BoxDecoration(
                color: primaryGreen,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(25),
                  topLeft:Radius.circular(25) ,
                  bottomRight: Radius.circular(25),
                  bottomLeft:  Radius.circular(25),
                ),
              ),
              child: Center(
                child: const Text(
                  'COPY',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrDivider() {
    return Row(mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Expanded(child: Divider(color: Colors.grey.shade300)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Text(
            'OR',
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w600,
              fontSize: 25
            ),
          ),
        ),
        // Expanded(child: Divider(color: Colors.grey.shade300)),
      ],
    );
  }

  Widget _buildShareLinkButton(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Simulating sharing referral link...'),
            backgroundColor: Colors.blueGrey,
          ),
        );
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryGreen,
        minimumSize: const Size(double.infinity, 50),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        elevation: 3,
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.share, color: Colors.white),
          SizedBox(width: 8),
          Text(
            'Share Referral Link',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({required IconData icon, required String title, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.green.shade200, width: 1),
        ),
        child: Row(
          children: [
            Icon(icon, color: darkGreen, size: 24),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ),
            const Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 16),
          ],
        ),
      ),
    );
  }
}