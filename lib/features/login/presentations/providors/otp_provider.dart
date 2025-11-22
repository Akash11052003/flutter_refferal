

// Enum to manage the flow state (Login vs. OTP)
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:flutter/material.dart';
enum AuthFlow { login, otp }

// StateProvider to track the current authentication step
final authFlowProvider = StateProvider<AuthFlow>((ref) => AuthFlow.login);

// StateProvider to hold the current phone number input (as a string).
final phoneNumberProvider = StateProvider<String>((ref) => '');

// StateProvider to hold the 4-digit OTP input.
final otpProvider = StateProvider<String>((ref) => '');

// Provider (Computed Value) to determine if the phone input is valid (10 digits).
final isPhoneValidProvider = Provider<bool>((ref) {
final number = ref.watch(phoneNumberProvider);
return number.length == 10;
});

// Provider (Computed Value) to determine if the OTP input is valid (4 digits).
final isOtpValidProvider = Provider<bool>((ref) {
final otp = ref.watch(otpProvider);
return otp.length == 4;
});

// Provider to determine the button's background color dynamically based on the current step.
final continueButtonColorProvider = Provider<Color>((ref) {
final flow = ref.watch(authFlowProvider);
final isLoginValid = ref.watch(isPhoneValidProvider);
final isOtpValid = ref.watch(isOtpValidProvider);

final isValid = flow == AuthFlow.login ? isLoginValid : isOtpValid;
// Using a soft green for enabled, and a lighter grey for disabled.
return isValid ? const Color(0xFF9CCC65) : Colors.green.shade100;
});

// --- 2. MAIN APPLICATION SETUP ---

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
//         visualDensity: VisualDensity.adaptivePlatformDensity,
//         fontFamily: 'Inter',
//       ),
//       home: const AuthScreen(),
//     );
//   }
// }

// --- 3. AUTH SCREEN (Manages Flow and UI via _build methods) ---

// Changed to ConsumerStatefulWidget to hold OTP input state (FocusNodes/Controllers)