import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/auth_notifier.dart';
import '../providers/auth_state.dart';
import '../../../../core/utils/responsive_utils.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../core/routing/route_names.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _locationIdController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isPasswordVisible = false;
  bool _isAgreedToTerms = false;
  bool _isFormValid = false;

  @override
  void initState() {
    super.initState();
    // Add listeners to text controllers to check form validity
    _locationIdController.addListener(_checkFormValidity);
    _passwordController.addListener(_checkFormValidity);
  }

  @override
  void dispose() {
    _locationIdController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // Check if form is valid to enable/disable button
  void _checkFormValidity() {
    final locationId = _locationIdController.text;
    final password = _passwordController.text;

    final isLocationValid = locationId.isNotEmpty;
    final isPasswordValid =
        password.length == 10 && RegExp(r'^[0-9]+$').hasMatch(password);

    setState(() {
      _isFormValid = isLocationValid && isPasswordValid && _isAgreedToTerms;
    });
  }

  String? _validateLocationId(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter Kitchen Location ID';
    }
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter password';
    }
    if (value.length != 10) {
      return 'Password must be exactly 10 digits';
    }
    // Check if it contains only digits
    if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
      return 'Password must contain only numbers';
    }
    return null;
  }

  void _handleLogin() {
    if (!_isAgreedToTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please agree to the Terms and Conditions'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (_formKey.currentState!.validate()) {
      // TODO: Call API login when provided
      // ref.read(authNotifierProvider.notifier).login(
      //       _locationIdController.text.trim(),
      //       _passwordController.text,
      //     );

      // For now, navigate directly to orders screen
      // After API integration, navigation will happen on successful login
      AppRouter.navigateAndRemoveUntil(
        context,
        RouteNames.orders,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authNotifierProvider);
    final responsive = context.responsive;

    // Listen to auth state changes
    ref.listen<AuthState>(authNotifierProvider, (previous, next) {
      next.when(
        initial: () {},
        loading: () {},
        authenticated: (user) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Welcome back, ${user.name}!'),
              backgroundColor: Colors.green,
            ),
          );
        },
        unauthenticated: () {},
        error: (message) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(message),
              backgroundColor: Colors.red,
            ),
          );
        },
      );
    });

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: responsive.rw(24)),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: responsive.rh(60)),

                  // Logo Section
                  Row(
                    children: [
                      Image.asset(
                        'assets/images/logo.png',
                        height: responsive.rh(50),
                        errorBuilder: (context, error, stackTrace) {
                          // Fallback if image not found - show fitkhao text
                          return Text(
                            'fitkhao',
                            style: TextStyle(
                              fontSize: responsive.fontSize(32),
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF6BAD6D),
                              fontFamily: 'Lato',
                            ),
                          );
                        },
                      ),
                      RichText(
                        text: TextSpan(
                          text: 'fit',
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: responsive.fontSize(25),
                            decoration: TextDecoration.underline,
                            fontWeight: FontWeight.w300,
                          ),
                          children: <TextSpan>[
                            TextSpan(
                              text: 'Khao',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                decoration: TextDecoration.none,
                                color: const Color(0xFF5D9E40),
                                fontSize: responsive.fontSize(25),
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),

                  SizedBox(height: responsive.rh(20)),

                  // Title
                  Text(
                    "Let's get you started!",
                    style: TextStyle(
                      fontSize: responsive.fontSize(28),
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF2D2D2D),
                    ),
                  ),
                  SizedBox(height: responsive.rh(8)),

                  // Subtitle
                  Text(
                    'Please, enter a Kitchen Location to log in',
                    style: TextStyle(
                      fontSize: responsive.fontSize(16),
                      color: const Color(0xFF757575),
                    ),
                  ),
                  SizedBox(height: responsive.rh(40)),

                  // Kitchen Location ID Field
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RichText(
                        text: TextSpan(
                          text: 'Kitchen Location ID ',
                          style: TextStyle(
                            fontSize: responsive.fontSize(16),
                            color: const Color(0xFF2D2D2D),
                            fontWeight: FontWeight.w500,
                          ),
                          children: const [
                            TextSpan(
                              text: '*',
                              style: TextStyle(
                                color: Colors.red,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: responsive.rh(8)),
                      TextFormField(
                        controller: _locationIdController,
                        keyboardType: TextInputType.text,
                        textInputAction: TextInputAction.next,
                        validator: _validateLocationId,
                        style: TextStyle(fontSize: responsive.fontSize(16)),
                        decoration: InputDecoration(
                          hintText: 'Location ID',
                          hintStyle: TextStyle(
                            color: Colors.grey.shade400,
                            fontSize: responsive.fontSize(16),
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: responsive.rw(16),
                            vertical: responsive.rh(16),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(responsive.rw(8)),
                            borderSide: BorderSide(
                              color: Colors.grey.shade300,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(responsive.rw(8)),
                            borderSide: BorderSide(
                              color: Colors.grey.shade300,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(responsive.rw(8)),
                            borderSide: BorderSide(
                              color: const Color(0xFF6BAD6D),
                              width: responsive.rw(2),
                            ),
                          ),
                          errorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(responsive.rw(8)),
                            borderSide: const BorderSide(
                              color: Colors.red,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: responsive.rh(24)),

                  // Password Field
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RichText(
                        text: TextSpan(
                          text: 'Password ',
                          style: TextStyle(
                            fontSize: responsive.fontSize(16),
                            color: const Color(0xFF2D2D2D),
                            fontWeight: FontWeight.w500,
                          ),
                          children: const [
                            TextSpan(
                              text: '*',
                              style: TextStyle(
                                color: Colors.red,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: responsive.rh(8)),
                      TextFormField(
                        controller: _passwordController,
                        obscureText: !_isPasswordVisible,
                        keyboardType: TextInputType.number,
                        textInputAction: TextInputAction.done,
                        maxLength: 10,
                        validator: _validatePassword,
                        onFieldSubmitted: (_) => _handleLogin(),
                        style: TextStyle(fontSize: responsive.fontSize(16)),
                        decoration: InputDecoration(
                          hintText: 'Password',
                          hintStyle: TextStyle(
                            color: Colors.grey.shade400,
                            fontSize: responsive.fontSize(16),
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          counterText: '',
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: responsive.rw(16),
                            vertical: responsive.rh(16),
                          ),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _isPasswordVisible
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                              color: Colors.grey.shade600,
                              size: responsive.rw(20),
                            ),
                            onPressed: () {
                              setState(() {
                                _isPasswordVisible = !_isPasswordVisible;
                              });
                            },
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(responsive.rw(8)),
                            borderSide: BorderSide(
                              color: Colors.grey.shade300,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(responsive.rw(8)),
                            borderSide: BorderSide(
                              color: Colors.grey.shade300,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(responsive.rw(8)),
                            borderSide: BorderSide(
                              color: const Color(0xFF6BAD6D),
                              width: responsive.rw(2),
                            ),
                          ),
                          errorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(responsive.rw(8)),
                            borderSide: const BorderSide(
                              color: Colors.red,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: responsive.rh(8)),
                      Text(
                        'Add 10 digits only',
                        style: TextStyle(
                          fontSize: responsive.fontSize(14),
                          color: const Color(0xFF757575),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: responsive.rh(32)),

                  // Login Button
                  authState.maybeWhen(
                    loading: () => Center(
                      child: SizedBox(
                        width: responsive.rw(40),
                        height: responsive.rw(40),
                        child: const CircularProgressIndicator(
                          color: Color(0xFF6BAD6D),
                        ),
                      ),
                    ),
                    orElse: () => SizedBox(
                      width: double.infinity,
                      height: responsive.rh(56),
                      child: ElevatedButton(
                        onPressed: _isFormValid ? _handleLogin : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _isFormValid
                              ? const Color(0xFF6BAD6D) // Deep green when valid
                              : const Color(0xFFA0D488), // Light gray when disabled
                          foregroundColor: _isFormValid
                              ? Colors.white
                              : Color(0xFFA0D488),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(responsive.rw(8)),
                          ),
                          elevation: 0,
                          disabledBackgroundColor: Color(0xFFA0D488),
                          disabledForegroundColor: Colors.white,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Login',
                              style: TextStyle(
                                fontSize: responsive.fontSize(16),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(width: responsive.rw(8)),
                            Icon(
                              Icons.arrow_forward,
                              size: responsive.rw(20),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: responsive.rh(40)),

                  // Terms and Conditions Checkbox
                  Container(
                    padding: EdgeInsets.all(responsive.rw(16)),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: const Color(0xFF6BAD6D),
                        width: responsive.rw(2),
                      ),
                      borderRadius: BorderRadius.circular(responsive.rw(8)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: responsive.rw(24),
                              height: responsive.rw(24),
                              child: Checkbox(
                                value: _isAgreedToTerms,
                                onChanged: (value) {
                                  setState(() {
                                    _isAgreedToTerms = value ?? false;
                                  });
                                  _checkFormValidity();
                                },
                                activeColor: const Color(0xFF6BAD6D),
                                side: BorderSide(
                                  color: Colors.grey.shade400,
                                  width: responsive.rw(2),
                                ),
                              ),
                            ),
                            SizedBox(width: responsive.rw(12)),
                            Expanded(
                              child: RichText(
                                text: TextSpan(
                                  text: 'Please Agree to the ',
                                  style: TextStyle(
                                    fontSize: responsive.fontSize(14),
                                    color: const Color(0xFF2D2D2D),
                                    fontFamily: 'Lato',
                                  ),
                                  children: const [
                                    TextSpan(
                                      text: 'Term and Conditions',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: responsive.rh(8)),
                        Padding(
                          padding: EdgeInsets.only(left: responsive.rw(36)),
                          child: GestureDetector(
                            onTap: () {
                              // TODO: Open terms and conditions
                            },
                            child: Text(
                              'Read here',
                              style: TextStyle(
                                fontSize: responsive.fontSize(14),
                                color: const Color(0xFF6BAD6D),
                                fontWeight: FontWeight.w600,
                                decoration: TextDecoration.underline,
                                decorationColor: const Color(0xFF6BAD6D),
                                fontFamily: 'Lato',
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: responsive.rh(40)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
