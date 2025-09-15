import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';

import '../controller/splash_controller.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  final SplashController _controller = Modular.get<SplashController>();

  var textController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _controller.goToLogin();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return SafeArea(
      child: Scaffold(
        backgroundColor: Theme.of(context).primaryColor,
        body: SizedBox(
          width: width,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 100,
                margin: const EdgeInsets.only(top: 10),
                child: LinearProgressIndicator(
                  color: Theme.of(context).splashColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
