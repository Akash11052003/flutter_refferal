import '../../data/models/login_request_model.dart';
import '../../data/models/login_response_model.dart';
import '../entities/user_entity.dart';

abstract class AuthRepository {
  Future<LoginResponseModel> login(LoginRequestModel request);
  Future<void> logout();
  Future<UserEntity?> getCurrentUser();
  Future<bool> isLoggedIn();
}
