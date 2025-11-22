import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../../data/models/login_request_model.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';
import 'auth_state.dart';

final authNotifierProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  final authRepository = ref.watch(authRepositoryProvider);
  return AuthNotifier(authRepository);
});

class AuthNotifier extends StateNotifier<AuthState> {
  final AuthRepository _authRepository;

  AuthNotifier(this._authRepository) : super(const AuthState.initial()) {
    _checkAuthStatus();
  }

  // Check if user is already logged in
  Future<void> _checkAuthStatus() async {
    try {
      final isLoggedIn = await _authRepository.isLoggedIn();
      if (isLoggedIn) {
        final user = await _authRepository.getCurrentUser();
        if (user != null) {
          state = AuthState.authenticated(user);
        } else {
          state = const AuthState.unauthenticated();
        }
      } else {
        state = const AuthState.unauthenticated();
      }
    } catch (e) {
      state = const AuthState.unauthenticated();
    }
  }

  // Login method
  Future<void> login(String email, String password) async {
    state = const AuthState.loading();

    try {
      final request = LoginRequestModel(
        email: email,
        password: password,
      );

      final response = await _authRepository.login(request);
      state = AuthState.authenticated(response.user.toEntity());
    } catch (e) {
      state = AuthState.error(e.toString());
      // Reset to unauthenticated after showing error
      Future.delayed(const Duration(milliseconds: 100), () {
        if (mounted) {
          state = const AuthState.unauthenticated();
        }
      });
    }
  }

  // Logout method
  Future<void> logout() async {
    state = const AuthState.loading();

    try {
      await _authRepository.logout();
      state = const AuthState.unauthenticated();
    } catch (e) {
      state = AuthState.error(e.toString());
      // Still logout locally even if remote logout fails
      Future.delayed(const Duration(milliseconds: 100), () {
        if (mounted) {
          state = const AuthState.unauthenticated();
        }
      });
    }
  }

  // Get current user
  Future<void> refreshUser() async {
    try {
      final user = await _authRepository.getCurrentUser();
      if (user != null) {
        state = AuthState.authenticated(user);
      } else {
        state = const AuthState.unauthenticated();
      }
    } catch (e) {
      state = const AuthState.unauthenticated();
    }
  }
}
