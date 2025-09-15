// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$UserController on UserControllerBase, Store {
  late final _$errorAtom = Atom(
    name: 'UserControllerBase.error',
    context: context,
  );

  @override
  String get error {
    _$errorAtom.reportRead();
    return super.error;
  }

  @override
  set error(String value) {
    _$errorAtom.reportWrite(value, super.error, () {
      super.error = value;
    });
  }

  late final _$loadingAtom = Atom(
    name: 'UserControllerBase.loading',
    context: context,
  );

  @override
  bool get loading {
    _$loadingAtom.reportRead();
    return super.loading;
  }

  @override
  set loading(bool value) {
    _$loadingAtom.reportWrite(value, super.loading, () {
      super.loading = value;
    });
  }

  late final _$eventsAtom = Atom(
    name: 'UserControllerBase.events',
    context: context,
  );

  @override
  ObservableList<EventModel> get events {
    _$eventsAtom.reportRead();
    return super.events;
  }

  @override
  set events(ObservableList<EventModel> value) {
    _$eventsAtom.reportWrite(value, super.events, () {
      super.events = value;
    });
  }

  late final _$getUserEventsAsyncAction = AsyncAction(
    'UserControllerBase.getUserEvents',
    context: context,
  );

  @override
  Future<bool> getUserEvents({required String eventId}) {
    return _$getUserEventsAsyncAction.run(
      () => super.getUserEvents(eventId: eventId),
    );
  }

  @override
  String toString() {
    return '''
error: ${error},
loading: ${loading},
events: ${events}
    ''';
  }
}
