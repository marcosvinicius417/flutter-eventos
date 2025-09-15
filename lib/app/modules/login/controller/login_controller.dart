import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:mobx/mobx.dart';

import '../../../core/models/response_model.dart';
import '../../../gateways/interfaces/login_interface.dart';
import '../../user/model/user_model.dart';
import '../model/login_model.dart';

part 'login_controller.g.dart';

class LoginController = LoginControllerBase with _$LoginController;

abstract class LoginControllerBase with Store {
  final LoginModel loginModel = Modular.get<LoginModel>();
  final UserModel userModel = Modular.get<UserModel>();
  final LoginInterface loginGateway = Modular.get<LoginInterface>();

  @observable
  String error = '';

  @observable
  bool loading = false;

  @observable
  bool showPassword = true;

  @observable
  String phone = '';

  final phoneMask = MaskTextInputFormatter(
    mask: '(##) #####-####',
    filter: {"#": RegExp(r'\d')},
  );

  @observable
  String birthDate = '';

  Future<void> pickBirthDate(
    BuildContext context,
    TextEditingController controller,
  ) async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime(2000, 1, 1),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      locale: const Locale('pt', 'BR'),
    );

    if (pickedDate != null) {
      final formattedDate =
          "${pickedDate.day.toString().padLeft(2, '0')}/"
          "${pickedDate.month.toString().padLeft(2, '0')}/"
          "${pickedDate.year}";

      controller.text = formattedDate;
      birthDate = formattedDate;
    }
  }

  void setUser(String value) => userModel.setEmail(value);

  void setPassword(String value) => userModel.setToken(value);

  void setName(String value) => userModel.setName(value);

  void setPhone(String value) => userModel.setPhone(value);

  void setBirthDate(String value) => userModel.setBirthDate(value);

  @action
  void toggleShowPassword() => showPassword = !showPassword;

  @action
  Future<bool> login({required String email, required String password}) async {
    try {
      loading = true;

      final response = await loginGateway.login(
        email: email,
        password: password,
      );

      userModel.fromJson(response);

      Fluttertoast.showToast(
        msg: "Bem-vindo!",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.TOP,
        backgroundColor: Colors.green,
        textColor: Colors.white,
      );
      return true;
    } on DioException catch (dioError) {
      final data = dioError.response?.data;
      ResponseModel responseModel;

      if (data != null && data is Map<String, dynamic>) {
        responseModel = ResponseModel.fromJson(data);
      } else {
        responseModel = ResponseModel(message: dioError.message);
      }

      if (responseModel.errors != null && responseModel.errors!.isNotEmpty) {
        for (var err in responseModel.errors!) {
          Fluttertoast.showToast(
            msg: "${err.field}: ${err.message}",
            toastLength: Toast.LENGTH_LONG,
            gravity: ToastGravity.TOP,
            backgroundColor: Colors.red,
            textColor: Colors.white,
          );
        }
      } else {
        Fluttertoast.showToast(
          msg: responseModel.message ?? 'Erro desconhecido',
          toastLength: Toast.LENGTH_LONG,
          gravity: ToastGravity.TOP,
          backgroundColor: Colors.red,
          textColor: Colors.white,
        );
      }

      return false;
    } catch (e) {
      Fluttertoast.showToast(
        msg: e.toString(),
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.TOP,
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
      return false;
    } finally {
      loading = false;
    }
  }

  @action
  Future<bool> register({
    required String email,
    required String phone,
    required String birthDate,
    required String name,
    required String password,
  }) async {
    try {
      loading = true;

      final response = await loginGateway.register(
        name: name,
        email: email,
        phone: phone,
        birthDate: birthDate,
        token: password,
      );

      userModel.fromJson(response.toJson());

      Fluttertoast.showToast(
        msg: "Cadastro realizado com sucesso!",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.TOP,
        backgroundColor: Colors.green,
        textColor: Colors.white,
      );

      return true;
    } on ResponseModel catch (e) {
      Fluttertoast.showToast(
        msg: "Erro: ${e.message}",
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.TOP,
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );

      return false;
    } finally {
      loading = false;
    }
  }
}
