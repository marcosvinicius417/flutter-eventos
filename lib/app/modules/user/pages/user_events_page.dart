import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:flutter_modular/flutter_modular.dart';

import '../../../core/shared/widgets/app_bar_widget.dart';
import '../../event/controller/event_details_controller.dart';
import '../../home/widgets/event_card_widget.dart';
import '../controller/user_controller.dart';

class UserEventsPage extends StatefulWidget {
  const UserEventsPage({super.key});

  @override
  State<UserEventsPage> createState() => _UserEventsPageState();
}

class _UserEventsPageState extends State<UserEventsPage> {
  final UserController _controller = Modular.get<UserController>();
  final EventDetailsController eventController =
      Modular.get<EventDetailsController>();

  @override
  void initState() {
    super.initState();

    loadUserEvents();
  }

  Future<void> loadUserEvents() async {
    await _controller.getUserEvents(eventId: _controller.user.id!);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBarWidget(
          title: "Meus Eventos",
          leadingIcon: Icons.arrow_back,
          leadingOnTap: () => {Modular.to.pop()},
        ),
        body: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Observer(
            builder: (_) {
              if (_controller.loading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (_controller.events.isEmpty) {
                return RefreshIndicator(
                  onRefresh: loadUserEvents,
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
                onRefresh: loadUserEvents,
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
                            'alreadySubscribed': true,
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
