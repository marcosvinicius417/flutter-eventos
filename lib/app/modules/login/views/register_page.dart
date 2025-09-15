import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:flutter_teste_plathanus/app/core/configs/theme_config.dart';

import '../../../core/shared/widgets/button_widget.dart';
import '../../../core/shared/widgets/input_widget.dart';
import '../../../core/shared/widgets/secondary_button_widget.dart';
import '../../../core/themes/typography_theme.dart';
import '../controller/login_controller.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _birthDateController = TextEditingController();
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
                  title: 'Registrar',
                  loading: _controller.loading,
                  verticalMargin: 0,
                  onTap: () async {
                    final response = await _controller.register(
                      name: _nameController.text,
                      email: _emailController.text,
                      phone: _phoneController.text,
                      birthDate: _birthDateController.text,
                      password: _passwordController.text,
                    );

                    if (response) {
                      Modular.to.navigate('/login');
                    }
                  },
                ),
                SecondaryButtonWidget(
                  title: 'Voltar',
                  verticalMargin: 15,
                  onTap: () {
                    Modular.to.navigate('/login');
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
                return Form(
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Crie sua conta',
                        style: loginTitle.copyWith(
                          color: Theme.of(
                            context,
                          ).primaryTextTheme.bodyLarge?.color,
                        ),
                      ),
                      Text(
                        'Preencha os campos para se registrar.',
                        style: h5.copyWith(
                          color: secondaryTextColor,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(height: 30),
                      InputWidget(
                        label: 'Nome',
                        controller: _nameController,
                        onChanged: _controller.setName,
                      ),
                      const SizedBox(height: 20),
                      InputWidget(
                        label: 'Email',
                        controller: _emailController,
                        onChanged: _controller.setUser,
                        textInputType: TextInputType.emailAddress,
                      ),
                      const SizedBox(height: 20),
                      InputWidget(
                        label: 'Telefone',
                        controller: _phoneController,
                        onChanged: _controller.setPhone,
                        textInputType: TextInputType.phone,
                        inputFormatters: [_controller.phoneMask],
                      ),
                      const SizedBox(height: 20),
                      InputWidget(
                        label: 'Data de Nascimento',
                        controller: _birthDateController,
                        readOnly: true,
                        onTap: () => _controller.pickBirthDate(
                          context,
                          _birthDateController,
                        ),
                      ),

                      const SizedBox(height: 20),
                      InputWidget(
                        label: 'Senha',
                        controller: _passwordController,
                        onChanged: _controller.setPassword,
                        obscureText: _controller.showPassword,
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
