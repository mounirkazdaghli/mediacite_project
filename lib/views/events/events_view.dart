import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../controllers/event_controller.dart';
import '../../controllers/user_controller.dart';
import '../../models/user.dart';
import 'add_event_view.dart';

class EventsView extends StatelessWidget {
  const EventsView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final userController = context.watch<UserController>();
    final bool isAdmin = userController.currentUser?.role == UserRole.admin;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Événements Culturels'),
      ),
      body: Consumer<EventController>(
        builder: (context, controller, child) {
          if (controller.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (controller.events.isEmpty) {
            return const Center(child: Text('Aucun événement à venir.'));
          }
          return ListView.builder(
            itemCount: controller.events.length,
            itemBuilder: (context, index) {
              final event = controller.events[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  title: Text(event.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(event.location),
                      Text(DateFormat('EEEE, d MMMM y').format(event.date)),
                    ],
                  ),
                  onTap: () {
                    // TODO: Navigate to event detail view
                  },
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: isAdmin
          ? FloatingActionButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => const AddEventView()),
                );
              },
              child: const Icon(Icons.add),
            )
          : null,
    );
  }
}
