import '../../modules/user/model/user_model.dart';

abstract class LoginInterface {
  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  });

  Future<UserModel> register({
    required String name,
    required String email,
    required String phone,
    required String token,
    required String birthDate,
  });
}
