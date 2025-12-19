import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/media_controller.dart';
import '../../controllers/user_controller.dart';
import '../../models/user.dart';
import '../../utils/app_routes.dart';
import '../../widgets/media_card.dart';
import 'add_media_view.dart'; // We will create this next

class CatalogView extends StatelessWidget {
  const CatalogView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final userController = Provider.of<UserController>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Catalogue'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => _showSearchDialog(context, context.read<MediaController>()),
          ),
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () => _showFilterDialog(context, context.read<MediaController>()),
          ),
        ],
      ),
      body: Consumer<MediaController>(
        builder: (context, controller, child) {
          if (controller.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (controller.filteredMedias.isEmpty) {
            return const Center(child: Text('Aucun média trouvé.'));
          }
          return ListView.builder(
            itemCount: controller.filteredMedias.length,
            itemBuilder: (_, i) => MediaCard(media: controller.filteredMedias[i]),
          );
        },
      ),
      // TEMP: Show Add button for all users for easy testing
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => const AddMediaView()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showSearchDialog(BuildContext context, MediaController controller) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Rechercher'),
        content: TextField(
          onChanged: (value) => controller.setSearchQuery(value),
          decoration: const InputDecoration(hintText: 'Titre, auteur, tags...'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Fermer'),
          ),
        ],
      ),
    );
  }

  void _showFilterDialog(BuildContext context, MediaController controller) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Filtres'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownButton<String>(
              value: controller.selectedCategory.isEmpty ? null : controller.selectedCategory,
              hint: const Text('Catégorie'),
              items: controller.getCategories().map((cat) => DropdownMenuItem(value: cat, child: Text(cat))).toList(),
              onChanged: (value) => controller.setCategory(value ?? ''),
            ),
            CheckboxListTile(
              title: const Text('Disponible seulement'),
              value: controller.showAvailableOnly,
              onChanged: (value) => controller.setShowAvailableOnly(value ?? false),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Appliquer'),
          ),
        ],
      ),
    );
  }
}
