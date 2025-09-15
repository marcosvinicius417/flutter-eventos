import 'package:flutter_modular/flutter_modular.dart';

import '../app_module.dart';
import 'controller/login_controller.dart';
import 'model/login_model.dart';
import 'views/login_page.dart';
import 'views/register_page.dart';

class LoginModule extends Module {
  @override
  List<Module> get imports => [AppModule()];

  @override
  void binds(i) {
    i.add(LoginController.new);
    i.addSingleton(LoginModel.new);
  }

  @override
  void routes(r) {
    r.child('/', child: (context) => const LoginPage());
    r.child('/register', child: (context) => const RegisterPage());
  }
}
