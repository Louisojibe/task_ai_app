import 'package:shared_preferences/shared_preferences.dart';

// LOCAL DATA SOURCE
abstract class AuthLocalDataSource {
  Future<void> saveToken(String token);
  Future<String?> getToken();
  Future<void> clearToken();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final SharedPreferences sharedPreferences;

  AuthLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<void> saveToken(String token) async {
    await sharedPreferences.setString('session_token', token);
  }

  @override
  Future<String?> getToken() async {
    return sharedPreferences.getString('session_token');
  }

  @override
  Future<void> clearToken() async {
    await sharedPreferences.remove('session_token');
  }
}

// REMOTE DATA SOURCE (MOCK)
abstract class AuthRemoteDataSource {
  Future<String> login(String email, String password);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  @override
  Future<String> login(String email, String password) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    // Simulate basic validation
    if (email == 'test@example.com' && password == 'password') {
      // Return a mock JWT-like token
      return 'fake_jwt_token_for_user_123';
    } else {
      throw Exception('Invalid credentials');
    }
  }
}