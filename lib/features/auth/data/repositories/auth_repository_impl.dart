import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  @override
  Future<User?> login(String username, String password) async {
    await Future.delayed(const Duration(milliseconds: 300));
    if (username.isNotEmpty && password.isNotEmpty) {
      return User(
        id: 'USR001',
        name: username.isNotEmpty ? username : 'Admin',
        email: '${username.toLowerCase()}@jamaath.org',
      );
    }
    return null;
  }

  @override
  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 100));
  }
}
