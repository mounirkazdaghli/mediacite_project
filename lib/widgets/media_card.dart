import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/media.dart';
import '../controllers/user_controller.dart';
import '../views/catalog/media_detail_view.dart';

class MediaCard extends StatelessWidget {
  final Media media;

  const MediaCard({Key? key, required this.media}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Using a Consumer to ensure the favorite icon rebuilds when the user changes.
    return Consumer<UserController>(
      builder: (context, userController, child) {
        final bool isFavorite = userController.currentUser?.favoriteMediaIds.contains(media.id) ?? false;

        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: ListTile(
            leading: media.coverUrl.isNotEmpty
                ? Image.network(media.coverUrl, width: 48, height: 64, fit: BoxFit.cover)
                : Container(width: 48, height: 64, color: Colors.grey.shade200),
            title: Text(media.title),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${media.author} - ${media.category}'),
                Text('Note: ${media.rating}/5'),
                if (media.tags.isNotEmpty) Text('Tags: ${media.tags.join(', ')}'),
              ],
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  media.available ? Icons.check_circle : Icons.remove_circle,
                  color: media.available ? Colors.green : Colors.red,
                ),
                if (userController.currentUser != null)
                  IconButton(
                    icon: Icon(
                      isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: Colors.red,
                    ),
                    onPressed: () {
                      if (isFavorite) {
                        userController.removeFromFavorites(media.id);
                      } else {
                        userController.addToFavorites(media.id);
                      }
                    },
                  ),
              ],
            ),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => MediaDetailView(media: media),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
