import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:mobx/mobx.dart';

import '../../../core/models/response_model.dart';
import '../../../gateways/interfaces/events_interface.dart';
import '../../event/controller/event_details_controller.dart';
import '../../event/models/event_model.dart';

part 'home_controller.g.dart';

class HomeController = HomeControllerBase with _$HomeController;

abstract class HomeControllerBase with Store {
  final EventDetailsController eventDetailsController =
      Modular.get<EventDetailsController>();
  final EventModel eventModel = Modular.get<EventModel>();

  final EventsInterface eventGateway = Modular.get<EventsInterface>();

  @observable
  String error = '';

  @observable
  bool loading = false;

  @observable
  ObservableList<EventModel> events = ObservableList<EventModel>();

  @action
  Future<bool> getEvents() async {
    try {
      loading = true;

      final response = await eventGateway.getEvents();

      events.clear();
      events.addAll(response);

      return true;
    } on ResponseModel catch (e) {
      Fluttertoast.showToast(
        msg: "Erro: ${e.message ?? 'Erro desconhecido'}",
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.TOP,
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );

      return false;
    } catch (e) {
      Fluttertoast.showToast(
        msg: "Erro inesperado: $e",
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
