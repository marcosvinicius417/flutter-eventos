import 'package:dio/dio.dart';
import 'package:flutter_modular/flutter_modular.dart';

import '../core/interfaces/http_interface.dart';
import '../gateways/events/events_gateway.dart';
import '../gateways/http/http.dart';
import '../gateways/interfaces/events_interface.dart';
import '../gateways/interfaces/login_interface.dart';
import '../gateways/login/login_gateway.dart';
import 'event/event_details_module.dart';
import 'event/models/event_model.dart';
import 'home/home_module.dart';
import 'login/login_module.dart';
import 'menu/menu_module.dart';
import 'splash/splash_module.dart';
import 'user/model/user_model.dart';
import 'user/user_module.dart';

class AppModule extends Module {
  @override
  @override
  void exportedBinds(i) {
    i.addSingleton(UserModel.new);
    i.add(() => Dio());
    i.add<HttpInterface>(Http.new);
    i.add<LoginInterface>(LoginGateway.new);
    i.add<EventsInterface>(EventGateway.new);
    i.add(EventModel.new);
  }

  @override
  void routes(r) {
    r.module('', module: SplashModule());
    r.module('/user', module: UserModule());
    r.module('/login', module: LoginModule());
    r.module('/home', module: HomeModule());
    r.module('/menu', module: MenuModule());
    r.module('/event', module: EventsDetailsModule());
  }
}
