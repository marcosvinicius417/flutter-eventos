import 'package:dio/dio.dart';

import '../../core/interfaces/http_interface.dart';
import '../../core/models/response_model.dart';
import '../../modules/user/model/user_model.dart';
import '../interfaces/login_interface.dart';

class LoginGateway implements LoginInterface {
  late final HttpInterface http;

  LoginGateway({required this.http});

  @override
  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await http.post(
        '/api/login',
        data: {'email': email, 'password': password},
      );

      return response.data;
    } on DioException catch (e) {
      if (e.response?.data != null &&
          e.response!.data is Map<String, dynamic>) {
        throw ResponseModel.fromJson(e.response!.data as Map<String, dynamic>);
      } else {
        throw ResponseModel(code: 'NETWORK_ERROR', message: e.message);
      }
    }
  }

  @override
  Future<UserModel> register({
    required String name,
    required String email,
    required String phone,
    required String token,
    required String birthDate,
  }) async {
    try {
      final parts = birthDate.split('/');
      final apiBirthDate = '${parts[2]}-${parts[1]}-${parts[0]}';

      final phoneOnlyNumbers = phone.replaceAll(RegExp(r'\D'), '');

      final response = await http.post(
        '/api/users',
        data: {
          'email': email,
          'token': token,
          'name': name,
          'phone': phoneOnlyNumbers,
          'birthDate': apiBirthDate,
        },
      );

      final user = UserModel();
      user.fromJson(response.data as Map<String, dynamic>);
      return user;
    } catch (e) {
      dynamic data;

      if (e is DioException && e.response != null) {
        data = e.response!.data;
      }

      String errorMessage = 'Erro desconhecido';

      if (data != null) {
        if (data['errors'] != null && data['errors'] is List) {
          errorMessage = (data['errors'] as List)
              .map((err) => err['message'])
              .join('\n');
        } else if (data['message'] != null) {
          errorMessage = data['message'];
        }
      }

      throw ResponseModel(message: errorMessage, code: data?['code'] ?? '');
    }
  }
}
