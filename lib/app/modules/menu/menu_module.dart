import 'package:flutter_modular/flutter_modular.dart';

import '../app_module.dart';
import 'controller/menu_controller.dart';
import 'views/menu_page.dart';

class MenuModule extends Module {
  @override
  List<Module> get imports => [AppModule()];

  @override
  void binds(i) {
    i.add(MenuAppController.new);
  }

  @override
  void routes(r) {
    r.child('/', child: (context) => const MenuPage());
  }
}
