import 'package:dio/dio.dart';

import '../../core/interfaces/http_interface.dart';
import '../../core/models/response_model.dart';
import '../../modules/event/models/event_model.dart';
import '../interfaces/events_interface.dart';

class EventGateway implements EventsInterface {
  final HttpInterface http;

  EventGateway({required this.http});

  @override
  Future<List<EventModel>> getEvents() async {
    try {
      final response = await http.get('/api/events', queryParameters: {});
      final data = response.data as List;

      return data.map((e) => EventModel.fromJson(e)).toList();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<List<EventModel>> getUserEvents({required String userId}) async {
    try {
      final response = await http.get(
        '/api/users/$userId/events',
        queryParameters: {},
      );
      final data = response.data as List;

      return data.map((e) => EventModel.fromJson(e)).toList();
    } on DioException catch (e) {
      if (e.response?.data != null &&
          e.response!.data is Map<String, dynamic>) {
        throw ResponseModel.fromJson(e.response!.data as Map<String, dynamic>);
      } else {
        throw ResponseModel(code: 'NETWORK_ERROR', message: e.message);
      }
    }
  }

  @override
  Future<Map<String, dynamic>> eventRegister({
    required String userId,
    required String eventId,
  }) async {
    try {
      final response = await http.post(
        '/api/users/$userId/events/$eventId',
        data: {},
      );

      return response.data;
    } on DioException catch (e) {
      if (e.response?.data != null &&
          e.response!.data is Map<String, dynamic>) {
        throw ResponseModel.fromJson(e.response!.data as Map<String, dynamic>);
      } else {
        throw ResponseModel(code: 'NETWORK_ERROR', message: e.message);
      }
    }
  }
}
