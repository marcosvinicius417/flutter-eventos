import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';

import '../../../core/shared/widgets/app_bar_widget.dart';
import '../../../core/shared/widgets/button_widget.dart';
import '../../../core/themes/typography_theme.dart';
import '../controller/event_details_controller.dart';
import '../models/event_model.dart';

class EventDetailsPage extends StatefulWidget {
  final EventModel event;
  final bool alreadySubscribed;

  const EventDetailsPage({
    super.key,
    required this.event,
    this.alreadySubscribed = false,
  });

  @override
  State<EventDetailsPage> createState() => _EventDetailsPageState();
}

class _EventDetailsPageState extends State<EventDetailsPage> {
  final EventDetailsController _controller =
      Modular.get<EventDetailsController>();

  @override
  Widget build(BuildContext context) {
    final bool isActive = widget.event.status!.toLowerCase() == "ativo";
    final bool canSubscribe = isActive && !widget.alreadySubscribed;

    return SafeArea(
      child: Scaffold(
        appBar: AppBarWidget(
          title: "Detalhes do Evento",
          leadingIcon: Icons.arrow_back,
          leadingOnTap: () => {Modular.to.pop()},
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),

              Align(
                alignment: Alignment.centerRight,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: _controller
                        .getStatusColor(widget.event)
                        .withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    widget.event.status!,
                    style: TextStyle(
                      color: _controller.getStatusColor(widget.event),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              Center(child: Text(widget.event.title!, style: h2)),

              const SizedBox(height: 15),

              Text(
                "Descrição",
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 8),

              Text(
                widget.event.description!,
                style: Theme.of(context).textTheme.bodyMedium,
              ),

              const SizedBox(height: 20),

              Row(
                children: [
                  Icon(
                    Icons.calendar_today,
                    size: 20,
                    color: Theme.of(context).expansionTileTheme.iconColor,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    widget.event.date!,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ],
              ),

              const SizedBox(height: 12),

              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.location_on,
                    size: 20,
                    color: Theme.of(context).expansionTileTheme.iconColor,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      widget.event.location!,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              Row(
                children: [
                  Icon(
                    Icons.category,
                    size: 20,
                    color: Theme.of(context).expansionTileTheme.iconColor,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    widget.event.category!,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ],
              ),

              const SizedBox(height: 20),

              Text(
                "Valor do ingresso",
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              Text(
                "R\$ ${widget.event.price}",
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ],
          ),
        ),

        bottomNavigationBar: SafeArea(
          child: SizedBox(
            width: double.infinity,
            child: ButtonWidget(
              title: widget.alreadySubscribed
                  ? "Você já está inscrito"
                  : (isActive ? "Inscrever-se" : "Indisponível"),
              disabled: !canSubscribe,
              onTap: () async {
                await _controller.eventRegister(eventId: widget.event.id!);
              },
            ),
          ),
        ),
      ),
    );
  }
}
