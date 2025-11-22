import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/dio_client.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../data_sources/auth_local_data_source.dart';
import '../data_sources/auth_remote_data_source.dart';
import '../models/login_request_model.dart';
import '../models/login_response_model.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final remoteDataSource = ref.watch(authRemoteDataSourceProvider);
  final localDataSource = ref.watch(authLocalDataSourceProvider);
  final dioClient = ref.watch(dioClientProvider);
  return AuthRepositoryImpl(remoteDataSource, localDataSource, dioClient);
});

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final AuthLocalDataSource _localDataSource;
  final DioClient _dioClient;

  AuthRepositoryImpl(
    this._remoteDataSource,
    this._localDataSource,
    this._dioClient,
  );

  @override
  Future<LoginResponseModel> login(LoginRequestModel request) async {
    final response = await _remoteDataSource.login(request);

    // Save tokens and user data locally
    await _localDataSource.saveAccessToken(response.accessToken);
    if (response.refreshToken != null) {
      await _localDataSource.saveRefreshToken(response.refreshToken!);
    }
    await _localDataSource.saveUserData(response.user);

    // Set auth token in dio client
    _dioClient.setAuthToken(response.accessToken);

    return response;
  }

  @override
  Future<void> logout() async {
    try {
      await _remoteDataSource.logout();
    } catch (e) {
      // Continue with local logout even if remote logout fails
    } finally {
      await _localDataSource.clearAuthData();
      _dioClient.clearAuthToken();
    }
  }

  @override
  Future<UserEntity?> getCurrentUser() async {
    final userModel = await _localDataSource.getUserData();
    return userModel?.toEntity();
  }

  @override
  Future<bool> isLoggedIn() async {
    return await _localDataSource.isLoggedIn();
  }
}
