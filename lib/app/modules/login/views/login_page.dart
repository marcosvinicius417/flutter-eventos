import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:flutter_teste_plathanus/app/core/configs/theme_config.dart';

import '../../../core/shared/widgets/button_widget.dart';
import '../../../core/shared/widgets/input_widget.dart';
import '../../../core/themes/typography_theme.dart';
import '../controller/login_controller.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _controller = Modular.get<LoginController>();

  @override
  Widget build(BuildContext context) {
    final secondaryTextColor = Theme.of(context).colorScheme.secondaryText;

    return SafeArea(
      child: Scaffold(
        bottomNavigationBar: Observer(
          builder: (_) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ButtonWidget(
                  title: 'Entrar',
                  loading: _controller.loading,
                  onTap: () async {
                    final success = await _controller.login(
                      email: _emailController.text,
                      password: _passwordController.text,
                    );

                    if (success) {
                      Modular.to.navigate('/home');
                    }
                  },
                ),
              ],
            );
          },
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
            child: Observer(
              builder: (_) {
                if (_controller.loading) {
                  return SizedBox(
                    height: MediaQuery.of(context).size.height,
                    child: const Center(
                      child: SizedBox(
                        width: 30,
                        height: 30,
                        child: CircularProgressIndicator(),
                      ),
                    ),
                  );
                }

                return Form(
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Bem-vindo ao APP',
                        style: loginTitle.copyWith(
                          color: Theme.of(
                            context,
                          ).primaryTextTheme.bodyLarge?.color,
                        ),
                      ),
                      Text(
                        'Faça Login para continuar.',
                        style: h5.copyWith(
                          color: secondaryTextColor,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(height: 30),
                      InputWidget(
                        label: 'Email',
                        onChanged: _controller.setUser,
                        controller: _emailController,
                        textInputType: TextInputType.emailAddress,
                      ),
                      const SizedBox(height: 25),
                      InputWidget(
                        label: 'Senha',
                        onChanged: _controller.setPassword,
                        obscureText: _controller.showPassword,
                        controller: _passwordController,
                        suffixIcon: IconButton(
                          splashRadius: 25,
                          icon: Icon(
                            _controller.showPassword
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                          ),
                          onPressed: _controller.toggleShowPassword,
                          color: Theme.of(context).colorScheme.primaryIconColor,
                        ),
                      ),
                      const SizedBox(height: 30),
                      Center(
                        child: RichText(
                          text: TextSpan(
                            style: h5.copyWith(
                              color: secondaryTextColor,
                              fontWeight: FontWeight.w400,
                            ),
                            children: [
                              const TextSpan(text: "Não tem conta? "),
                              TextSpan(
                                text: "Cadastre aqui",
                                style: h5.copyWith(
                                  color: Theme.of(context).colorScheme.primary,
                                  fontWeight: FontWeight.bold,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    Modular.to.pushNamed("/login/register");
                                  },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
