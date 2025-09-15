import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';

import '../../../core/shared/widgets/app_bar_widget.dart';
import '../controller/menu_controller.dart';
import '../widgets/menu_item_widget.dart';

class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  final MenuAppController _controller = Modular.get<MenuAppController>();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBarWidget(
          title: _controller.user.name ?? "",
          iconSize: 20,
          trailingIcon: Icons.close,
          leadingIcon: Icons.logout,
          leadingOnTap: () => _controller.logout(),
        ),
        body: SingleChildScrollView(
          child: Container(
            height: MediaQuery.of(context).size.height,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.max,
              children: [
                MenuItensComponents(
                  title: 'Eventos Inscritos',
                  onTap: () => Modular.to.pushNamed('/user/events'),
                ),
                MenuItensComponents(
                  title: 'Perfil',
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Pagina em Desenvolvimento"),
                      ),
                    );
                  },
                ),
                MenuItensComponents(
                  title: 'Configuração',
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Pagina em Desenvolvimento"),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 25),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
