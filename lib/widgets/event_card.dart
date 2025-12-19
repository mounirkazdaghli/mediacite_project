import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/event.dart';
import '../controllers/user_controller.dart';
import 'package:intl/intl.dart';

class EventCard extends StatelessWidget {
  final EventModel event;

  EventCard({required this.event});

  @override
  Widget build(BuildContext context) {
    final userController = Provider.of<UserController>(context);
    final date = DateFormat.yMMMd().add_Hm().format(event.date);
    final isRegistered = userController.currentUser?.registeredEventIds.contains(event.id) ?? false;

    return Card(
      margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        title: Text(event.title),
        subtitle: Text('$date — ${event.description}\n${event.location}'),
        trailing: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('${event.attendees}/${event.capacity}'),
            if (userController.currentUser != null)
              ElevatedButton(
                onPressed: isRegistered
                    ? () => userController.unregisterFromEvent(event.id)
                    : () => userController.registerForEvent(event.id),
                child: Text(isRegistered ? 'Annuler' : 'S\'inscrire'),
              ),
          ],
        ),
      ),
    );
  }
}
