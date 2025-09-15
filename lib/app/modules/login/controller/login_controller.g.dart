// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$LoginController on LoginControllerBase, Store {
  late final _$errorAtom = Atom(
    name: 'LoginControllerBase.error',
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
    name: 'LoginControllerBase.loading',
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

  late final _$showPasswordAtom = Atom(
    name: 'LoginControllerBase.showPassword',
    context: context,
  );

  @override
  bool get showPassword {
    _$showPasswordAtom.reportRead();
    return super.showPassword;
  }

  @override
  set showPassword(bool value) {
    _$showPasswordAtom.reportWrite(value, super.showPassword, () {
      super.showPassword = value;
    });
  }

  late final _$phoneAtom = Atom(
    name: 'LoginControllerBase.phone',
    context: context,
  );

  @override
  String get phone {
    _$phoneAtom.reportRead();
    return super.phone;
  }

  @override
  set phone(String value) {
    _$phoneAtom.reportWrite(value, super.phone, () {
      super.phone = value;
    });
  }

  late final _$birthDateAtom = Atom(
    name: 'LoginControllerBase.birthDate',
    context: context,
  );

  @override
  String get birthDate {
    _$birthDateAtom.reportRead();
    return super.birthDate;
  }

  @override
  set birthDate(String value) {
    _$birthDateAtom.reportWrite(value, super.birthDate, () {
      super.birthDate = value;
    });
  }

  late final _$loginAsyncAction = AsyncAction(
    'LoginControllerBase.login',
    context: context,
  );

  @override
  Future<bool> login({required String email, required String password}) {
    return _$loginAsyncAction.run(
      () => super.login(email: email, password: password),
    );
  }

  late final _$registerAsyncAction = AsyncAction(
    'LoginControllerBase.register',
    context: context,
  );

  @override
  Future<bool> register({
    required String email,
    required String phone,
    required String birthDate,
    required String name,
    required String password,
  }) {
    return _$registerAsyncAction.run(
      () => super.register(
        email: email,
        phone: phone,
        birthDate: birthDate,
        name: name,
        password: password,
      ),
    );
  }

  late final _$LoginControllerBaseActionController = ActionController(
    name: 'LoginControllerBase',
    context: context,
  );

  @override
  void toggleShowPassword() {
    final _$actionInfo = _$LoginControllerBaseActionController.startAction(
      name: 'LoginControllerBase.toggleShowPassword',
    );
    try {
      return super.toggleShowPassword();
    } finally {
      _$LoginControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
error: ${error},
loading: ${loading},
showPassword: ${showPassword},
phone: ${phone},
birthDate: ${birthDate}
    ''';
  }
}
