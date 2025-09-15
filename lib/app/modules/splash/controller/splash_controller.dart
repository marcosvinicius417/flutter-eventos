import 'package:flutter_modular/flutter_modular.dart';
import 'package:mobx/mobx.dart';

part 'splash_controller.g.dart';

class SplashController = SplashControllerBase with _$SplashController;

abstract class SplashControllerBase with Store {
  @observable
  String test = '';

  @action
  Future<void> goToLogin() async {
    await Future.delayed(const Duration(seconds: 3));
    Modular.to.navigate('/login/');
  }
}
