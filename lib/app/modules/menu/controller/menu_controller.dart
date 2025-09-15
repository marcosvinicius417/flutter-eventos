import 'package:flutter_modular/flutter_modular.dart';
import 'package:mobx/mobx.dart';

import '../../user/model/user_model.dart';

part 'menu_controller.g.dart';

class MenuAppController = MenuAppControllerBase with _$MenuAppController;

abstract class MenuAppControllerBase with Store {
  final user = Modular.get<UserModel>();

  void logout() {
    user.clear();
    Modular.to.pushReplacementNamed('/login');
  }
}
