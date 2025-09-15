import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:flutter_modular/flutter_modular.dart';

import '../../../core/configs/theme_config.dart';
import '../../../core/shared/widgets/app_bar_widget.dart';
import '../controller/home_controller.dart';
import '../widgets/event_card_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final HomeController _controller = Modular.get<HomeController>();

  @override
  void initState() {
    super.initState();

    loadEvents();
  }

  Future<void> loadEvents() async {
    await _controller.getEvents();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBarWidget(
          title: "Eventos",
          leadingIcon: Icons.menu,
          leadingOnTap: () => {Modular.to.pushNamed('/menu/')},
          trailingIcon: Icons.notifications,
          trailingOnTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Pagina em Desenvolvimento")),
            );
          },
        ),
        body: Container(
          color: Theme.of(context).colorScheme.homeBackground,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Observer(
            builder: (_) {
              if (_controller.loading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (_controller.events.isEmpty) {
                return RefreshIndicator(
                  onRefresh: loadEvents,
                  child: ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    children: const [
                      SizedBox(
                        height: 400,
                        child: Center(
                          child: Text(
                            'Nenhum evento disponível',
                            style: TextStyle(fontSize: 16),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }

              return RefreshIndicator(
                onRefresh: loadEvents,
                child: ListView.builder(
                  itemCount: _controller.events.length,
                  itemBuilder: (context, index) {
                    final event = _controller.events[index];

                    return EventCardWidget(
                      event: event,
                      onTap: () {
                        Modular.to.pushNamed(
                          '/event/',
                          arguments: {
                            'event': event,
                            'alreadySubscribed': false,
                          },
                        );
                      },
                      controller: _controller.eventDetailsController,
                    );
                  },
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
