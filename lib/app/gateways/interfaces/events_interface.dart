import '../../modules/event/models/event_model.dart';

abstract class EventsInterface {
  Future<List<EventModel>> getEvents();

  Future<List<EventModel>> getUserEvents({required String userId});

  Future<Map<String, dynamic>> eventRegister({
    required String userId,
    required String eventId,
  });
}
