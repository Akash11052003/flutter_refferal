// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter/services.dart'; // For TextInputFormatter
//
// // NOTE: The UI below mimics the appearance of the popular 'intl_phone_field' package.
//
// // --- 1. RIVERPOD STATE MANAGEMENT ---
//
// // StateProvider to hold the current phone number input (as a string).
// final phoneNumberProvider = StateProvider<String>((ref) => '');
//
// // Provider (Computed Value) to determine if the phone input is valid (10 digits).
// final isPhoneValidProvider = Provider<bool>((ref) {
//   final number = ref.watch(phoneNumberProvider);
//   // Assuming the user must enter 10 digits for the main number input.
//   return number.length == 10;
// });
//
// // Provider to determine the button's background color dynamically.
// final continueButtonColorProvider = Provider<Color>((ref) {
//   final isLoginValid = ref.watch(isPhoneValidProvider);
//   // Using a soft green for enabled, and a lighter grey for disabled.
//   return isLoginValid ? const Color(0xFF9CCC65) : Colors.grey.shade300;
// });
//
// // --- 2. GLOBAL DATA MODELS AND MOCK DATA (Centralized) ---
//
// // Data model for a single transaction entry
// class TransactionEntry {
//   final String title;
//   final String date;
//   final String amount;
//   final bool isCredit;
//   final String status; // Used for "Pending" on credits
//
//   TransactionEntry({
//     required this.title,
//     required this.date,
//     required this.amount,
//     this.isCredit = true,
//     this.status = '',
//   });
// }
//
// // Global Mock Data for Transaction History (Used by Invite & Earn and Wallet Screens)
// final List<TransactionEntry> mockTransactions = [
//   TransactionEntry(
//     title: 'Referral Bonus: Ronit Roy',
//     date: '20 Oct 2025',
//     amount: '+250',
//   ),
//   TransactionEntry(
//     title: 'Used for FitKhao Food Delivery',
//     date: '20 Oct 2025',
//     amount: '-500',
//     isCredit: false,
//   ),
//   TransactionEntry(
//     title: 'Referral Bonus: Suravi Das',
//     date: '20 Oct 2025',
//     amount: '+250',
//   ),
//   // This one is pending, so it won't count towards current balance or total successful referrals/earnings
//   TransactionEntry(
//     title: 'Referral Bonus: Rahul Sen',
//     date: '20 Oct 2025',
//     amount: '+250',
//     status: 'Pending',
//   ),
//   // Another successful referral
//   TransactionEntry(
//     title: 'Referral Bonus: Anjali Varma',
//     date: '15 Oct 2025',
//     amount: '+500',
//   ),
// ];
//
//
// // --- 3. MAIN APPLICATION SETUP ---
//
// void main() {
//   // All Riverpod apps must be wrapped in a ProviderScope
//   runApp(const ProviderScope(child: FitKhaoApp()));
// }
//
// class FitKhaoApp extends StatelessWidget {
//   const FitKhaoApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'FitKhao Login',
//       theme: ThemeData(
//         primarySwatch: Colors.green,
//         visualDensity: VisualDensity.adaptivePlatformVersion,
//         fontFamily: 'Inter',
//       ),
//       // Start on the AuthScreen
//       home: const AuthScreen(),
//     );
//   }
// }
//
// // --- 4. AUTH SCREEN (Initial Phone Input) ---
//
// class AuthScreen extends ConsumerStatefulWidget {
//   const AuthScreen({super.key});
//
//   @override
//   ConsumerState<AuthScreen> createState() => _AuthScreenState();
// }
//
// class _AuthScreenState extends ConsumerState<AuthScreen> {
//   // --- Persistent Controller for Phone Number Input ---
//   final TextEditingController _phoneController = TextEditingController();
//
//   @override
//   void initState() {
//     super.initState();
//     // Initialize the phone controller text once from the Riverpod state
//     _phoneController.text = ref.read(phoneNumberProvider);
//   }
//
//   @override
//   void dispose() {
//     _phoneController.dispose();
//     super.dispose();
//   }
//
//   // --- UI Build Methods ---
//
//   Widget _buildHeader() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         // Logo and App Name
//         Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Icon(
//               Icons.check_circle_outline,
//               color: const Color(0xFF4CAF50),
//               size: 32,
//             ),
//             const SizedBox(width: 8),
//             const Text(
//               'fitkhao',
//               style: TextStyle(
//                 fontSize: 24,
//                 fontWeight: FontWeight.bold,
//                 color: Color(0xFF388E3C),
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(height: 32),
//         // Main Text Content
//         const Text(
//           'Let\'s get you started!',
//           style: TextStyle(
//             fontSize: 26,
//             fontWeight: FontWeight.bold,
//             color: Colors.black87,
//           ),
//         ),
//         const SizedBox(height: 8),
//         const Text(
//           'Please, enter a phone number to log in',
//           style: TextStyle(
//             fontSize: 16,
//             color: Colors.black54,
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildPhoneNumberInput() {
//     final isPhoneValid = ref.watch(isPhoneValidProvider);
//
//     // Dynamic Suffix Text
//     final suffixText = isPhoneValid ? 'Verify' : null;
//
//     final suffixColor = const Color(0xFF4CAF50);
//
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           'Phone Number *',
//           style: TextStyle(
//             fontSize: 14,
//             fontWeight: FontWeight.w600,
//             color: Colors.black,
//           ),
//         ),
//         const SizedBox(height: 8),
//
//         // --- Phone Number Field (Designed to look like IntlPhoneField) ---
//         TextField(
//           controller: _phoneController,
//           keyboardType: TextInputType.phone,
//           style: const TextStyle(fontSize: 16),
//           decoration: InputDecoration(
//             hintText: 'Your Phone Number',
//             // --- Prefix (Simulating Country Code Picker) ---
//             prefixIcon: Container(
//               padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
//               decoration: BoxDecoration(
//                 border: Border(
//                   right: BorderSide(color: Colors.grey.shade300, width: 1.0),
//                 ),
//               ),
//               child: Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   const Text('+91', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)), // Changed to +91
//                   const Icon(Icons.keyboard_arrow_down, size: 20),
//                   const SizedBox(width: 4),
//                   // Mock India Flag
//                   Image.network(
//                     'https://upload.wikimedia.org/wikipedia/en/thumb/4/41/Flag_of_India.svg/1200px-Flag_of_India.svg.png',
//                     width: 24,
//                     height: 16,
//                     errorBuilder: (context, error, stackTrace) =>
//                     const Text('🇮🇳', style: TextStyle(fontSize: 20)),
//                   ),
//                   const SizedBox(width: 8),
//                 ],
//               ),
//             ),
//             prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
//
//             // --- Suffix (Verify) ---
//             suffixIcon: suffixText != null
//                 ? Padding(
//               padding: const EdgeInsets.only(right: 12.0),
//               child: Center(
//                 widthFactor: 1.0,
//                 child: Text(
//                   suffixText,
//                   style: TextStyle(
//                     color: suffixColor,
//                     fontWeight: FontWeight.bold,
//                     fontSize: 14,
//                   ),
//                 ),
//               ),
//             )
//                 : null,
//             suffixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
//
//             // --- Borders ---
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(8),
//               borderSide: BorderSide(color: Colors.grey.shade400, width: 1.0),
//             ),
//             enabledBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(8),
//               borderSide: BorderSide(color: Colors.grey.shade400, width: 1.0),
//             ),
//             focusedBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(8),
//               borderSide: const BorderSide(color: Color(0xFF4CAF50), width: 2.0),
//             ),
//             contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
//           ),
//           inputFormatters: [
//             FilteringTextInputFormatter.digitsOnly,
//             LengthLimitingTextInputFormatter(10),
//           ],
//           onChanged: (value) {
//             // Update the Riverpod state based on user input
//             ref.read(phoneNumberProvider.notifier).state = value;
//           },
//         ),
//       ],
//     );
//   }
//
//   Widget _buildContinueButton(bool isEnabled) {
//     final buttonColor = ref.watch(continueButtonColorProvider);
//     const buttonText = 'Continue';
//
//     void handleTap() {
//       if (!isEnabled) return;
//
//       // Navigate directly to the InviteAndEarnScreen upon successful phone validation
//       Navigator.of(context).pushReplacement(
//         MaterialPageRoute(
//           builder: (context) => const InviteAndEarnScreen(),
//         ),
//       );
//     }
//
//     return InkWell(
//       onTap: handleTap,
//       child: Container(
//         height: 50,
//         decoration: BoxDecoration(
//           color: buttonColor,
//           borderRadius: BorderRadius.circular(8),
//           boxShadow: isEnabled
//               ? [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.1),
//               spreadRadius: 1,
//               blurRadius: 5,
//               offset: const Offset(0, 3),
//             ),
//           ]
//               : null,
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Text(
//               buttonText,
//               style: TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.w600,
//                 color: Colors.white,
//               ),
//             ),
//             const SizedBox(width: 8),
//             // Arrow Icon
//             Icon(
//               Icons.arrow_right_alt,
//               color: isEnabled ? Colors.white : Colors.grey.shade600,
//               size: 24,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   // --- Main Build Method ---
//
//   @override
//   Widget build(BuildContext context) {
//     // Watchers for enabling buttons and updating UI elements
//     final isPhoneValid = ref.watch(isPhoneValidProvider);
//
//     return Scaffold(
//       // Removed AppBar
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: <Widget>[
//             // --- Common Header (Logo and Title) ---
//             _buildHeader(),
//             const SizedBox(height: 40),
//
//             // --- Phone Number Field ---
//             _buildPhoneNumberInput(),
//             const SizedBox(height: 8),
//
//             // --- Helper Text (Contextual) ---
//             const Text(
//               'Add 10 digits only',
//               style: TextStyle(
//                 fontSize: 13,
//                 color: Colors.black54,
//               ),
//             ),
//
//             const SizedBox(height: 40),
//
//             // --- Continue Button ---
//             _buildContinueButton(isPhoneValid),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
//
// // --- 5. INVITE & EARN SCREEN (The primary screen after login) ---
//
// class InviteAndEarnScreen extends StatelessWidget {
//   const InviteAndEarnScreen({super.key});
//
//   // Base colors
//   static const Color primaryGreen = Color(0xFF4CAF50); // Match Verify button/focused border
//   static const Color darkGreen = Color(0xFF388E3C); // Match logo
//   static const Color lightGreenBg = Color(0xFFE8F5E9); // Light background for the card
//
//   // Helper function to calculate total successful earnings
//   int _calculateTotalEarnings() {
//     int total = 0;
//     for (final entry in globalMockTransactions) {
//       // Only count successful credits (Referral Bonuses) as total earning
//       if (entry.isCredit && entry.status != 'Pending') {
//         // Safely parse the numeric value, removing non-digit characters
//         final amountValue = int.tryParse(entry.amount.replaceAll(RegExp(r'[^\d]'), '')) ?? 0;
//         total += amountValue;
//       }
//     }
//     return total;
//   }
//
//   // Helper function to calculate total successful referrals
//   int _calculateTotalReferrals() {
//     int count = 0;
//     for (final entry in globalMockTransactions) {
//       // Assuming a 'Referral Bonus' transaction that is not Pending equals one successful referral
//       if (entry.title.contains('Referral Bonus') && entry.status != 'Pending') {
//         count++;
//       }
//     }
//     return count;
//   }
//
//   Widget _buildCustomHeader(BuildContext context) {
//     // Adding SafeArea to respect device notches/status bar, now that AppBar is gone
//     return SafeArea(
//       bottom: false,
//       child: Padding(
//         padding: const EdgeInsets.only(top: 16.0, bottom: 24.0),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             // Logo text (was in AppBar)
//             const Text(
//               'fitkhao',
//               style: TextStyle(
//                 fontSize: 24,
//                 color: darkGreen,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             // Placeholder for any actions, like a profile icon
//             IconButton(
//               icon: const Icon(Icons.person_outline, color: darkGreen),
//               onPressed: () {
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   const SnackBar(content: Text('Profile button tapped!')),
//                 );
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       // Removed AppBar
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.symmetric(horizontal: 24.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: <Widget>[
//             // Custom Header replacing AppBar
//             _buildCustomHeader(context),
//
//             const Text(
//               'Invite & Earn',
//               style: TextStyle(
//                 fontSize: 28,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.black87,
//               ),
//             ),
//             const SizedBox(height: 24),
//
//             // --- Metrics Card (Now Dynamic) ---
//             _buildMetricsCard(),
//             const SizedBox(height: 32),
//
//             // --- Invite Friends Section ---
//             const Text(
//               'Invite Friends',
//               style: TextStyle(
//                 fontSize: 20,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.black87,
//               ),
//             ),
//             const SizedBox(height: 8),
//             Text(
//               'Share your unique code and earn rewards when anyone subscribe to any FitKhao plan.',
//               style: TextStyle(
//                 fontSize: 14,
//                 color: Colors.grey.shade600,
//               ),
//             ),
//             const SizedBox(height: 16),
//
//             // --- Referral Code Input & Copy Button ---
//             _buildReferralCode(context),
//             const SizedBox(height: 24),
//
//             // --- OR Divider ---
//             _buildOrDivider(),
//             const SizedBox(height: 24),
//
//             // --- Share Referral Link Button ---
//             _buildShareLinkButton(context),
//             const SizedBox(height: 40),
//
//             // --- Action Buttons (History & Wallet) ---
//             _buildActionButton(
//               icon: Icons.history,
//               title: 'Referral History',
//               onTap: () {
//                 // Navigate to the new Referral History Screen
//                 Navigator.of(context).push(
//                   MaterialPageRoute(
//                     builder: (context) => const ReferralHistoryScreen(),
//                   ),
//                 );
//               },
//             ),
//             const SizedBox(height: 16),
//             _buildActionButton(
//               icon: Icons.account_balance_wallet_outlined,
//               title: 'Referral Wallet',
//               onTap: () {
//                 // Navigate to the new Referral Wallet Screen
//                 Navigator.of(context).push(
//                   MaterialPageRoute(
//                     builder: (context) => const ReferralWalletScreen(),
//                   ),
//                 );
//               },
//             ),
//             const SizedBox(height: 24), // Add padding to the bottom
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildMetricsCard() {
//     final totalEarnings = _calculateTotalEarnings();
//     final totalReferrals = _calculateTotalReferrals();
//
//     // Helper widget for the metric items
//     Widget metricItem({required String title, required String value}) {
//       return Expanded(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             Text(
//               title,
//               style: TextStyle(
//                 fontSize: 16,
//                 color: Colors.grey.shade700,
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//             const SizedBox(height: 8),
//             Text(
//               value,
//               style: const TextStyle(
//                 fontSize: 32,
//                 fontWeight: FontWeight.bold,
//                 color: primaryGreen,
//               ),
//             ),
//           ],
//         ),
//       );
//     }
//
//     return Container(
//       padding: const EdgeInsets.all(24.0),
//       decoration: BoxDecoration(
//         color: lightGreenBg,
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: primaryGreen.withOpacity(0.3), width: 1),
//         boxShadow: [
//           BoxShadow(
//             color: primaryGreen.withOpacity(0.1),
//             spreadRadius: 2,
//             blurRadius: 8,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceAround,
//         children: [
//           // Dynamic Total Earning
//           metricItem(title: 'Total Earning', value: '₹$totalEarnings'),
//           // Vertical Divider
//           Container(
//             height: 60,
//             width: 1,
//             color: Colors.grey.shade300,
//           ),
//           // Dynamic Total Referrals
//           metricItem(title: 'Total Referrals', value: '$totalReferrals'),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildReferralCode(BuildContext context) {
//     const String referralCode = 'HCMKGVY';
//
//     // Function to simulate copying to clipboard
//     void copyToClipboard() {
//       Clipboard.setData(const ClipboardData(text: referralCode));
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Copied referral code: $referralCode'),
//           backgroundColor: primaryGreen,
//         ),
//       );
//     }
//
//     return Container(
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(8),
//         border: Border.all(color: Colors.grey.shade400),
//       ),
//       child: Row(
//         children: [
//           Expanded(
//             child: Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
//               child: Text(
//                 referralCode,
//                 style: const TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.w600,
//                   color: Colors.black87,
//                 ),
//               ),
//             ),
//           ),
//           InkWell(
//             onTap: copyToClipboard,
//             child: Container(
//               padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
//               decoration: const BoxDecoration(
//                 color: primaryGreen,
//                 borderRadius: BorderRadius.only(
//                   topRight: Radius.circular(7),
//                   bottomRight: Radius.circular(7),
//                 ),
//               ),
//               child: const Text(
//                 'COPY',
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontWeight: FontWeight.bold,
//                   fontSize: 14,
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildOrDivider() {
//     return Row(
//       children: [
//         Expanded(child: Divider(color: Colors.grey.shade300)),
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16.0),
//           child: Text(
//             'OR',
//             style: TextStyle(
//               color: Colors.grey.shade500,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//         ),
//         Expanded(child: Divider(color: Colors.grey.shade300)),
//       ],
//     );
//   }
//
//   Widget _buildShareLinkButton(BuildContext context) {
//     return ElevatedButton(
//       onPressed: () {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//             content: Text('Simulating sharing referral link...'),
//             backgroundColor: Colors.blueGrey,
//           ),
//         );
//       },
//       style: ElevatedButton.styleFrom(
//         backgroundColor: primaryGreen,
//         minimumSize: const Size(double.infinity, 50),
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(8),
//         ),
//         elevation: 3,
//       ),
//       child: const Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(Icons.share, color: Colors.white),
//           SizedBox(width: 8),
//           Text(
//             'Share Referral Link',
//             style: TextStyle(
//               fontSize: 16,
//               fontWeight: FontWeight.w600,
//               color: Colors.white,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildActionButton({required IconData icon, required String title, required VoidCallback onTap}) {
//     return InkWell(
//       onTap: onTap,
//       borderRadius: BorderRadius.circular(10),
//       child: Container(
//         padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(10),
//           border: Border.all(color: Colors.grey.shade300, width: 1),
//         ),
//         child: Row(
//           children: [
//             Icon(icon, color: darkGreen, size: 24),
//             const SizedBox(width: 16),
//             Expanded(
//               child: Text(
//                 title,
//                 style: const TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.w600,
//                   color: Colors.black87,
//                 ),
//               ),
//             ),
//             const Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 16),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// // --- 6. REFERRAL HISTORY SCREEN ---
//
// // Data model for a single referral entry (used in history and wallet for transactions)
// class ReferralEntry {
//   final String name;
//   final String timeAgo;
//   final String status; // e.g., 'Successful', 'Pending'
//
//   ReferralEntry({
//     required this.name,
//     required this.timeAgo,
//     required this.status,
//   });
// }
//
// // CONVERTED TO CONSUMERSTATEFULWIDGET
// class ReferralHistoryScreen extends ConsumerStatefulWidget {
//   const ReferralHistoryScreen({super.key});
//
//   @override
//   ConsumerState<ReferralHistoryScreen> createState() => _ReferralHistoryScreenState();
// }
//
// class _ReferralHistoryScreenState extends ConsumerState<ReferralHistoryScreen> {
//   static const Color primaryGreen = Color(0xFF4CAF50);
//   static const Color darkGreen = Color(0xFF388E3C);
//
//   // Mock Data is based on global transactions (simplified for this screen)
//   final List<ReferralEntry> mockHistory = const [
//     ReferralEntry(
//       name: 'Ronit Roy',
//       timeAgo: '5 days ago',
//       status: 'Successful',
//     ),
//     ReferralEntry(
//       name: 'Suravi Das',
//       timeAgo: '5 days ago',
//       status: 'Successful',
//     ),
//     ReferralEntry(
//       name: 'Rahul Sen',
//       timeAgo: '5 days ago',
//       status: 'Pending',
//     ),
//   ];
//
//   Widget _buildCustomHeader(BuildContext context) {
//     // Adding SafeArea to respect device notches/status bar, now that AppBar is gone
//     return SafeArea(
//       bottom: false,
//       child: Padding(
//         padding: const EdgeInsets.fromLTRB(0, 16.0, 0, 24.0),
//         child: Row(
//           children: [
//             // Back Button
//             IconButton(
//               icon: const Icon(Icons.arrow_back_ios, color: Colors.black87),
//               onPressed: () => Navigator.of(context).pop(),
//             ),
//             const SizedBox(width: 8),
//             // Title
//             const Text(
//               'Referral History',
//               style: TextStyle(
//                 fontSize: 24,
//                 color: Colors.black87,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildHistoryCard(ReferralEntry entry) {
//     // Determine status color and icon
//     Color statusColor;
//     IconData statusIcon;
//     switch (entry.status) {
//       case 'Successful':
//         statusColor = primaryGreen;
//         statusIcon = Icons.check_circle_outline;
//         break;
//       case 'Pending':
//         statusColor = Colors.orange.shade700;
//         statusIcon = Icons.hourglass_empty;
//         break;
//       default:
//         statusColor = Colors.grey;
//         statusIcon = Icons.info_outline;
//     }
//
//     return Container(
//       margin: const EdgeInsets.only(bottom: 16),
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: Colors.grey.shade200, width: 1),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.05),
//             spreadRadius: 1,
//             blurRadius: 5,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           // Left side: Name and Time
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 entry.name,
//                 style: const TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.w600,
//                   color: Colors.black87,
//                 ),
//               ),
//               const SizedBox(height: 4),
//               Text(
//                 entry.timeAgo,
//                 style: TextStyle(
//                   fontSize: 14,
//                   color: Colors.grey.shade500,
//                 ),
//               ),
//             ],
//           ),
//
//           // Right side: Status
//           Row(
//             children: [
//               Icon(
//                 statusIcon,
//                 color: statusColor,
//                 size: 20,
//               ),
//               const SizedBox(width: 6),
//               Text(
//                 entry.status,
//                 style: TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.bold,
//                   color: statusColor,
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     // The ref object is automatically available in ConsumerState
//     return Scaffold(
//       backgroundColor: Colors.grey.shade50, // Slightly off-white background
//       // Removed AppBar
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.symmetric(horizontal: 20.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start, // Ensure header aligns left
//           children: [
//             // Custom Header replacing AppBar
//             _buildCustomHeader(context),
//             ...mockHistory.map(_buildHistoryCard).toList(),
//             const SizedBox(height: 20), // Padding at the bottom
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// // --- 7. REFERRAL WALLET SCREEN (New UI) ---
//
//
// class ReferralWalletScreen extends ConsumerStatefulWidget {
//   const ReferralWalletScreen({super.key});
//
//   @override
//   ConsumerState<ReferralWalletScreen> createState() => _ReferralWalletScreenState();
// }
//
// class _ReferralWalletScreenState extends ConsumerState<ReferralWalletScreen> {
//   static const Color primaryGreen = Color(0xFF4CAF50);
//   static const Color darkGreen = Color(0xFF388E3C);
//   static const Color lightGreenBg = Color(0xFFE8F5E9);
//
//   // Function to calculate the dynamic balance from the mock transactions
//   int _calculateBalance() {
//     int balance = 0;
//     for (final entry in globalMockTransactions) {
//       // Pending credits are not yet available in the balance.
//       if (entry.status == 'Pending') {
//         continue;
//       }
//
//       // Safely parse the numeric value, removing any leading non-digit characters (+, -)
//       // Note: This relies on the 'isCredit' flag for the actual calculation.
//       final amountValue = int.tryParse(entry.amount.replaceAll(RegExp(r'[^\d]'), '')) ?? 0;
//
//       // Apply the amount based on whether it is a credit or debit
//       if (entry.isCredit) {
//         balance += amountValue;
//       } else {
//         balance -= amountValue;
//       }
//     }
//     return balance;
//   }
//
//   Widget _buildCustomHeader(BuildContext context) {
//     return SafeArea(
//       bottom: false,
//       child: Padding(
//         padding: const EdgeInsets.fromLTRB(0, 16.0, 0, 24.0),
//         child: Row(
//           children: [
//             // Back Button
//             IconButton(
//               icon: const Icon(Icons.arrow_back, color: Colors.black87),
//               onPressed: () => Navigator.of(context).pop(),
//             ),
//             const SizedBox(width: 8),
//             // Title
//             const Text(
//               'Referral Wallet',
//               style: TextStyle(
//                 fontSize: 24,
//                 color: Colors.black87,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildBalanceCard() {
//     // Get the dynamically calculated balance
//     final currentBalance = _calculateBalance();
//
//     return Container(
//       padding: const EdgeInsets.all(24.0),
//       margin: const EdgeInsets.only(bottom: 24.0),
//       decoration: BoxDecoration(
//         color: lightGreenBg,
//         // Increased radius to 16 for a softer, more rounded look
//         borderRadius: BorderRadius.circular(16),
//         // Adjusted border to match the subtle outline in the reference image
//         border: Border.all(color: primaryGreen.withOpacity(0.5), width: 1),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             'Remaining Balance',
//             style: TextStyle(
//               fontSize: 16,
//               // Increased text contrast slightly
//               color: Colors.black87,
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//           const SizedBox(height: 4),
//           Text(
//             '₹$currentBalance', // Dynamically use the calculated balance
//             style: const TextStyle(
//               fontSize: 36,
//               fontWeight: FontWeight.bold,
//               color: primaryGreen,
//             ),
//           ),
//           const SizedBox(height: 8),
//           const Text(
//             'Available to use for subscriptions',
//             style: TextStyle(
//               fontSize: 14,
//               // Adjusted color for better contrast while keeping the light gray look
//               color: Colors.black54,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildTransactionItem(TransactionEntry entry) {
//     // Determine colors and icons based on credit/debit and status
//     Color amountColor = entry.isCredit ? primaryGreen : Colors.red.shade600;
//     IconData iconData = entry.isCredit ? Icons.trending_up : Icons.trending_down;
//     Color iconBackgroundColor = entry.isCredit ? primaryGreen.withOpacity(0.1) : Colors.red.withOpacity(0.1);
//     Color iconColor = entry.isCredit ? primaryGreen : Colors.red.shade600;
//
//     if (entry.status == 'Pending') {
//       amountColor = Colors.orange.shade700;
//       iconData = Icons.access_time_filled;
//       iconBackgroundColor = Colors.orange.withOpacity(0.1);
//       iconColor = Colors.orange.shade700;
//     }
//
//     return Container(
//       margin: const EdgeInsets.only(bottom: 16),
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: Colors.grey.shade200, width: 1),
//       ),
//       child: Row(
//         children: [
//           // Icon
//           Container(
//             padding: const EdgeInsets.all(10),
//             decoration: BoxDecoration(
//               color: iconBackgroundColor,
//               borderRadius: BorderRadius.circular(8),
//             ),
//             child: Icon(
//               iconData,
//               color: iconColor,
//               size: 24,
//             ),
//           ),
//           const SizedBox(width: 16),
//
//           // Details (Title & Date)
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   entry.title,
//                   style: const TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w600,
//                     color: Colors.black87,
//                   ),
//                   overflow: TextOverflow.ellipsis,
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   entry.date,
//                   style: TextStyle(
//                     fontSize: 14,
//                     color: Colors.grey.shade500,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//
//           // Amount and Status
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.end,
//             children: [
//               Text(
//                 entry.amount,
//                 style: TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.bold,
//                   color: amountColor,
//                 ),
//               ),
//               if (entry.status.isNotEmpty) ...[
//                 const SizedBox(height: 4),
//                 Text(
//                   entry.status,
//                   style: TextStyle(
//                     fontSize: 14,
//                     color: amountColor,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//               ],
//             ],
//           ),
//         ],
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey.shade50,
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.symmetric(horizontal: 20.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Header
//             _buildCustomHeader(context),
//
//             // Balance Card (now dynamic)
//             _buildBalanceCard(),
//
//             // Transaction History Title
//             const Text(
//               'Transaction History',
//               style: TextStyle(
//                 fontSize: 20,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.black87,
//               ),
//             ),
//             const SizedBox(height: 16),
//
//             // Transaction List
//             ...globalMockTransactions.map(_buildTransactionItem).toList(),
//             const SizedBox(height: 20), // Padding at the bottom
//           ],
//         ),
//       ),
//     );
//   }
// }