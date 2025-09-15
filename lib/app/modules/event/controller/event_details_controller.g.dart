// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_details_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$EventDetailsController on EventDetailsControllerBase, Store {
  late final _$errorAtom = Atom(
    name: 'EventDetailsControllerBase.error',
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
    name: 'EventDetailsControllerBase.loading',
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

  late final _$eventRegisterAsyncAction = AsyncAction(
    'EventDetailsControllerBase.eventRegister',
    context: context,
  );

  @override
  Future<bool> eventRegister({required String eventId}) {
    return _$eventRegisterAsyncAction.run(
      () => super.eventRegister(eventId: eventId),
    );
  }

  @override
  String toString() {
    return '''
error: ${error},
loading: ${loading}
    ''';
  }
}
