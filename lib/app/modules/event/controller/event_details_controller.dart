import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:mobx/mobx.dart';
import '../../../core/models/response_model.dart';
import '../../../gateways/interfaces/events_interface.dart';
import '../../user/model/user_model.dart';
import '../models/event_model.dart';

part 'event_details_controller.g.dart';

class EventDetailsController = EventDetailsControllerBase
    with _$EventDetailsController;

abstract class EventDetailsControllerBase with Store {
  final EventsInterface eventGateway = Modular.get<EventsInterface>();
  final user = Modular.get<UserModel>();

  @observable
  String error = '';

  @observable
  bool loading = false;

  Color getStatusColor(EventModel event) {
    switch (event.status!.toLowerCase()) {
      case "ativo":
        return Colors.green;
      case "cancelado":
        return Colors.red;
      case "esgotado":
        return Colors.orange;
      case "encerrado":
        return Colors.grey;
      default:
        return Colors.blue;
    }
  }

  @action
  Future<bool> eventRegister({required String eventId}) async {
    try {
      loading = true;

      await eventGateway.eventRegister(eventId: eventId, userId: user.id!);

      Fluttertoast.showToast(
        msg: "Inscrição realizada com sucesso!",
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
