import 'package:fitkhao_refferal/core/utils/responsive_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../refferal_wallet/domain/entities/mockTransactions.dart';
import '../../domain/entities/refferal_entities.dart';

class ReferralHistoryScreen extends ConsumerStatefulWidget {
  const ReferralHistoryScreen({super.key});

  @override
  ConsumerState<ReferralHistoryScreen> createState() => _ReferralHistoryScreenState();
}

class _ReferralHistoryScreenState extends ConsumerState<ReferralHistoryScreen> {
  static const Color primaryGreen = Color(0xFF4CAF50);
  static const Color darkGreen = Color(0xFF388E3C);

  // final List<ReferralEntry> mockHistory = [
  //   ReferralEntry(
  //     name: 'Ronit Roy',
  //     timeAgo: '5 days ago',
  //     status: 'Successful',
  //   ),
  //   ReferralEntry(
  //     name: 'Suravi Das',
  //     timeAgo: '5 days ago',
  //     status: 'Successful',
  //   ),
  //   ReferralEntry(
  //     name: 'Rahul Sen',
  //     timeAgo: '5 days ago',
  //     status: 'Pending',
  //   ),
  // ];

  List<ReferralEntry> _getReferralHistory() {
    return mockTransactions
        .where((tx) => tx.title.startsWith('Referral Bonus'))
        .map((tx) {

      final name = tx.title.split(': ').length > 1 ? tx.title.split(': ')[1] : 'Unknown';


      final status = tx.status == 'Pending' ? 'Pending' : 'Successful';
      final timeAgo = tx.date;

      return ReferralEntry(
        name: name,
        timeAgo: timeAgo,
        status: status,
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final responsive=context.responsive;
    final referralHistory = _getReferralHistory();
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          children: [
            SizedBox(height: 30,),

            _buildHeaderLogo(responsive),

            _buildCustomHeader(context),
            ...referralHistory.map(_buildHistoryCard).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderLogo(ResponsiveUtils responsive){

    return Container(alignment: Alignment.topLeft,
      padding: EdgeInsets.only(left: 10,top: 10),
      child:RichText(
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
      ) ,
    );

  }


  Widget _buildCustomHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 16.0, 0, 24.0),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: Colors.black87),
            onPressed: () => Navigator.of(context).pop(),
          ),
          const SizedBox(width: 0),
          const Text(
            'Referral History',
            style: TextStyle(
              fontSize: 20,
              color: Colors.black54,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryCard(ReferralEntry entry) {
    Color statusColor;
    IconData statusIcon;
    switch (entry.status) {
      case 'Successful':
        statusColor = primaryGreen;
        statusIcon = Icons.check_circle_outline;
        break;
      case 'Pending':
        statusColor = Colors.grey.shade600;
        statusIcon = Icons.hourglass_empty;
        break;
      default:
        statusColor = Colors.grey;
        statusIcon = Icons.info_outline;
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
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                entry.name,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                entry.timeAgo,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey.shade500,
                  fontWeight: FontWeight.bold
                ),
              ),
            ],
          ),

          Row(
            children: [
              Icon(
                statusIcon,
                color: statusColor,
                size: 25,
              ),
              const SizedBox(width: 6),
              Text(
                entry.status,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: statusColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}