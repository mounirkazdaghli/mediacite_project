import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/media_controller.dart';
import '../../controllers/user_controller.dart';
import '../../models/media.dart';
import '../../models/user.dart';

class MediaDetailView extends StatelessWidget {
  final Media media;

  const MediaDetailView({Key? key, required this.media}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final userController = context.watch<UserController>();
    final bool isAdmin = userController.currentUser?.role == UserRole.admin;

    return Scaffold(
      appBar: AppBar(
        title: Text(media.title),
        actions: [
          if (isAdmin)
            IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () => _showDeleteConfirmation(context),
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (media.coverUrl.isNotEmpty)
              Center(
                child: Image.network(
                  media.coverUrl,
                  height: 250,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.broken_image, size: 250),
                ),
              ),
            const SizedBox(height: 24),
            Text(
              media.title,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              'by ${media.author}',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.grey[700],
                  ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                const Icon(Icons.star, color: Colors.amber, size: 20),
                const SizedBox(width: 4),
                Text(media.rating.toStringAsFixed(1),
                    style: Theme.of(context).textTheme.titleMedium),
                const Spacer(),
                Chip(
                  label: Text(
                    media.available ? 'Disponible' : 'Emprunté',
                    style: const TextStyle(color: Colors.white),
                  ),
                  backgroundColor: media.available ? Colors.green : Colors.red,
                ),
              ],
            ),
            const Divider(height: 32),
            Text(
              'Résumé',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              media.summary,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 24),
            Center(
              child: ElevatedButton.icon(
                onPressed: media.available
                    ? () {
                        // TODO: Implement borrow functionality
                      }
                    : null,
                icon: const Icon(Icons.book_online),
                label: const Text('Réserver ou Emprunter'),
                style: ElevatedButton.styleFrom(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  textStyle: Theme.of(context).textTheme.titleMedium,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext ctx) {
        return AlertDialog(
          title: const Text('Confirmer la Suppression'),
          content: const Text('Êtes-vous sûr de vouloir supprimer ce média ? Cette action est irréversible.'),
          actions: <Widget>[
            TextButton(
              child: const Text('Annuler'),
              onPressed: () {
                Navigator.of(ctx).pop();
              },
            ),
            TextButton(
              child: const Text('Supprimer', style: TextStyle(color: Colors.red)),
              onPressed: () async {
                // Perform deletion
                await context.read<MediaController>().deleteMedia(media.id);
                Navigator.of(ctx).pop(); // Close dialog
                Navigator.of(context).pop(); // Go back from detail view
              },
            ),
          ],
        );
      },
    );
  }
}
