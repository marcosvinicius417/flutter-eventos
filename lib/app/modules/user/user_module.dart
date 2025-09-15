import 'package:flutter_modular/flutter_modular.dart';

import '../app_module.dart';
import '../event/controller/event_details_controller.dart';
import 'controller/user_controller.dart';
import 'pages/user_events_page.dart';

class UserModule extends Module {
  @override
  List<Module> get imports => [AppModule()];

  @override
  void binds(i) {
    i.add(UserController.new);
    i.addSingleton(EventDetailsController.new);
  }

  @override
  void routes(r) {
    r.child('/events', child: (context) => const UserEventsPage());
  }
}
