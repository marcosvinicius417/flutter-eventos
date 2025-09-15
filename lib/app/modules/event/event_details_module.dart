import 'package:flutter_modular/flutter_modular.dart';

import '../app_module.dart';
import 'controller/event_details_controller.dart';
import 'models/event_model.dart';
import 'views/event_details_page.dart';

class EventsDetailsModule extends Module {
  @override
  List<Module> get imports => [AppModule()];

  @override
  void binds(i) {
    i.add(EventDetailsController.new);
  }

  @override
  void routes(r) {
    r.child(
      '/',
      child: (context) => EventDetailsPage(
        event: r.args.data['event'] as EventModel,
        alreadySubscribed: r.args.data['alreadySubscribed'],
      ),
    );
  }
}
