import 'package:fitkhao_refferal/core/utils/responsive_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/services.dart';
import '../providors/otp_provider.dart';
import 'package:fitkhao_refferal/features/invite&Earn/presentation/screens/invite_screens.dart';



class AuthScreen extends ConsumerStatefulWidget {
  const AuthScreen({super.key});

  @override
  ConsumerState<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends ConsumerState<AuthScreen> {
  final TextEditingController _phoneController = TextEditingController();

  final List<FocusNode> _focusNodes = List.generate(4, (index) => FocusNode());
  final List<TextEditingController> _controllers =
  List.generate(4, (index) => TextEditingController());

  @override
  void initState() {
    super.initState();
    _phoneController.text = ref.read(phoneNumberProvider);
  }

  @override
  void dispose() {
    _phoneController.dispose();
    for (var node in _focusNodes) {
      node.dispose();
    }
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }



  void _updateOtpState() {
    final otp = _controllers.map((c) => c.text).join();
    ref.read(otpProvider.notifier).state = otp;
  }

  void _onOtpChanged(String value, int index) {
    if (value.length == 1 && index < 3) {
      _focusNodes[index + 1].requestFocus();
    }
    if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }
    _updateOtpState();
  }

  @override
  Widget build(BuildContext context) {
    final responsive=context.responsive;

    ref.listen<String>(phoneNumberProvider, (previous, next) {
      if (_phoneController.text != next) {
        _phoneController.value = _phoneController.value.copyWith(
          text: next,
          selection: TextSelection.collapsed(offset: next.length),
        );
      }
    });


    final flow = ref.watch(authFlowProvider);

    final isPhoneValid = ref.watch(isPhoneValidProvider);
    final isOtpValid = ref.watch(isOtpValidProvider);

    final isButtonEnabled = flow == AuthFlow.login ? isPhoneValid : isOtpValid;

    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            SizedBox(height: responsive.rh(150),),
            _buildHeader(responsive),
            const SizedBox(height: 40),


            _buildPhoneNumberInput(responsive),
            const SizedBox(height: 8),


            Text(
              flow == AuthFlow.login ? 'Add 10 digits only' : 'Code is sent to your number',
              style: const TextStyle(
                fontSize: 13,
                color: Colors.black54,
                fontWeight: FontWeight.w500,
              ),
            ),


            if (flow == AuthFlow.otp) ...[
              const SizedBox(height: 40),
              const Text(
                'Code *',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 8),
              _buildOtpGrid(),
            ],

            const SizedBox(height: 40),


            _buildContinueButton(flow, isButtonEnabled),
          ],
        ),
      ),
    );
  }



  Widget _buildHeader(ResponsiveUtils responsive) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Row(
          children: [
            Image.asset(
              'assets/images/logo.png',
              height: responsive.rh(50),
              errorBuilder: (context,error,stackTrace){
                return Text(
                  'Fikhao',
                  style: TextStyle(
                    fontSize: responsive.fontSize(32),
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF6BAD6D),
                    fontFamily: 'lato',
                  ),
                );
              },
            ),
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
            )
          ],
        ),
        const SizedBox(height: 32),

        const Text(
          'Let\'s get you started!',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Please, enter a phone number to log in',
          style: TextStyle(
            fontSize: 16,
            color: Colors.black54,
          ),
        ),
      ],
    );
  }

  Widget _buildPhoneNumberInput(ResponsiveUtils responsive) {
    final flow = ref.watch(authFlowProvider);
    final isLoginMode = flow == AuthFlow.login;
    final isPhoneValid = ref.watch(isPhoneValidProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Phone Number *',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: Colors.green.shade700,
              width: 1.0,
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                decoration: BoxDecoration(
                  border: Border(
                    right: BorderSide(color: Colors.grey.shade300),
                  ),
                ),
                child: Row(
                  children: [
                    const Text('📞', style: TextStyle(fontSize: 18)),
                    const Icon(Icons.keyboard_arrow_down, size: 20),
                    const SizedBox(width: 8),
                    // Mock India Flag
                    Image.network(
                      'https://upload.wikimedia.org/wikipedia/en/thumb/4/41/Flag_of_India.svg/1200px-Flag_of_India.svg.png',
                      width: 24,
                      height: 16,
                      errorBuilder: (context, error, stackTrace) =>
                      const Text('🇮🇳', style: TextStyle(fontSize: 20)),
                    ),
                    const SizedBox(width: 8),
                  ],
                ),
              ),

              Expanded(
                child: TextField(
                  controller: _phoneController,
                  readOnly: !isLoginMode,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    hintText: isLoginMode ? 'Your Phone Number' : '',
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                    suffixIconConstraints:
                    const BoxConstraints(minWidth: 0, minHeight: 0),
                    suffixIcon: Padding(
                      padding: const EdgeInsets.only(right: 12.0),
                      child: Text(
                        isLoginMode
                            ? (isPhoneValid ? 'Verify' : '')
                            : 'Resend Again',
                        style: TextStyle(
                          color: isLoginMode
                              ? const Color(0xFF4CAF50)
                              : Colors.green,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                  inputFormatters: isLoginMode
                      ? [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(10),
                  ]
                      : null,
                  onChanged: (value) {
                    if (isLoginMode) {
                      ref.read(phoneNumberProvider.notifier).state = value;
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildOtpGrid() {
    final initialOtp = ref.watch(otpProvider);

    for (int i = 0; i < 4; i++) {
      if (_controllers[i].text != (i < initialOtp.length ? initialOtp[i] : '')) {
        _controllers[i].value = TextEditingValue(
          text: i < initialOtp.length ? initialOtp[i] : '',
          selection: TextSelection.collapsed(
              offset: i < initialOtp.length ? 1 : 0
          ),
        );
      }
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(4, (index) {
        return SizedBox(
          width: 70,
          child: TextField(
            controller: _controllers[index],
            focusNode: _focusNodes[index],
            keyboardType: TextInputType.number,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            maxLength: 1,
            decoration: InputDecoration(
              counterText: "",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Colors.green.shade700, width: 1.0),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: Color(0xFF4CAF50), width: 2.0),
              ),
              contentPadding: const EdgeInsets.symmetric(vertical: 12.0),
            ),
            onChanged: (value) => _onOtpChanged(value, index),
          ),
        );
      }),
    );
  }

  Widget _buildContinueButton(AuthFlow flow, bool isEnabled) {
    final buttonColor = ref.watch(continueButtonColorProvider);
    const buttonText = 'Continue';

    void handleTap() {
      if (!isEnabled) return;

      if (flow == AuthFlow.login) {

        ref.read(authFlowProvider.notifier).state = AuthFlow.otp;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Verification code sent! Switching to OTP screen.'),
            backgroundColor: Colors.blue,
          ),
        );
      } else if (flow == AuthFlow.otp) {

        final phoneNumber = ref.read(phoneNumberProvider);
        final otp = ref.read(otpProvider);
        // ScaffoldMessenger.of(context).showSnackBar(
        //   SnackBar(
        //     content:
        //     Text('Successfully verified! Phone: $phoneNumber, OTP: $otp'),
        //     backgroundColor: Colors.green,
        //   ),
        // );
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => const InviteAndEarnScreen(),
          )
        );
      }
    }

    return InkWell(
      onTap: handleTap,
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          color: buttonColor,
          borderRadius: BorderRadius.circular(8),
          boxShadow: isEnabled
              ? [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ]
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              buttonText,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 8),

            Icon(
              Icons.arrow_right_alt,
              color: isEnabled ? Colors.white : Colors.grey.shade600,
              size: 24,
            ),
          ],
        ),
      ),
    );
  }
}