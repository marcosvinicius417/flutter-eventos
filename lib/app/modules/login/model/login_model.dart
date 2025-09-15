class LoginModel {
  late String email;
  late String password;

  LoginModel({String? email, String? password})
    : email = email ?? '',
      password = password ?? '';

  factory LoginModel.fromJson(Map<String, dynamic> json) {
    return LoginModel(
      email: json['email']?.toString() ?? '',
      password: json['password']?.toString() ?? '',
    );
  }

  bool isValidPassword() => password.isNotEmpty;

  bool isValidUserEmail() => email.isNotEmpty;

  void setEmail(String value) => email = value;
  void setPassword(String value) => password = value;

  String? validatePassword(String? _) {
    if (!isValidPassword()) {
      return "O campo senha é obrigatório";
    }
    return null;
  }

  String? validateEmail(String? _) {
    if (!isValidUserEmail()) {
      return "O campo e-mail é obrigatório";
    }
    return null;
  }

  Map<String, dynamic> toJson() {
    if (!isValidUserEmail() || !isValidPassword()) {
      throw const FormatException(
        'O campo e-mail e senha devem estar preenchidos',
      );
    }
    return {'email': email, 'password': password};
  }
}
