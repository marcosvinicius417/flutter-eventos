import 'package:dio/dio.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:flutter_teste_plathanus/app/modules/app_module.dart';

import '../../core/interfaces/http_interface.dart';
import '../../gateways/events/events_gateway.dart';
import '../../gateways/http/http.dart';
import '../../gateways/interfaces/events_interface.dart';
import '../event/controller/event_details_controller.dart';
import '../event/models/event_model.dart';
import 'controller/home_controller.dart';
import 'views/home_page.dart';

class HomeModule extends Module {
  @override
  List<Module> get imports => [AppModule()];

  @override
  void binds(i) {
    i.add(() => Dio());
    i.add<HttpInterface>(Http.new);
    i.add<EventsInterface>(EventGateway.new);
    i.add(HomeController.new);
    i.add(EventModel.new);
    i.add(EventDetailsController.new);
  }

  @override
  void routes(r) {
    r.child('/', child: (context) => const HomePage());
  }
}
