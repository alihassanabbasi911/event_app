import 'package:event_app/features/events/models/event_model.dart';
import 'package:event_app/features/events/providers/events_provider.dart';
import 'package:event_app/features/organizer/widgets/event_form_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_routes.dart';

class EditEventScreen extends ConsumerWidget {
  const EditEventScreen({super.key, required this.eventId});

  final String eventId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final events = ref.watch(eventsProvider);
    final event = events.firstWhere(
      (e) => e.id == eventId,
      orElse: () => MockData.events.first,
    );

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.go(AppRoutes.organizerDashboard),
        ),
        title: const Text('Edit Event'),
      ),
      body: EventFormWidget(
        existingEvent: event,
        onSubmit: (updatedEvent) {
          ref.read(eventsProvider.notifier).updateEvent(updatedEvent);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${updatedEvent.title} updated successfully!'),
              backgroundColor: const Color(0xFF00B894),
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          );
          context.go(AppRoutes.organizerDashboard);
        },
      ),
    );
  }
}
