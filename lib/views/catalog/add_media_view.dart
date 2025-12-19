import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/media_controller.dart';
import '../../models/media.dart';

class AddMediaView extends StatefulWidget {
  const AddMediaView({Key? key}) : super(key: key);

  @override
  State<AddMediaView> createState() => _AddMediaViewState();
}

class _AddMediaViewState extends State<AddMediaView> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _authorController = TextEditingController();
  final _summaryController = TextEditingController();
  final _coverUrlController = TextEditingController();
  String _selectedCategory = 'Livre'; // Default category

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ajouter un Média')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'Titre'),
                validator: (value) => value == null || value.isEmpty ? 'Veuillez entrer un titre' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _authorController,
                decoration: const InputDecoration(labelText: 'Auteur / Réalisateur'),
                validator: (value) => value == null || value.isEmpty ? 'Veuillez entrer un nom' : null,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _selectedCategory,
                decoration: const InputDecoration(labelText: 'Catégorie'),
                items: ['Livre', 'Magazine', 'Film']
                    .map((label) => DropdownMenuItem(value: label, child: Text(label)))
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _selectedCategory = value);
                  }
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _summaryController,
                decoration: const InputDecoration(labelText: 'Résumé'),
                maxLines: 4,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _coverUrlController,
                decoration: const InputDecoration(labelText: 'URL de la Couverture (Image)'),
                keyboardType: TextInputType.url,
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: _submitForm,
                child: const Text('Ajouter le Média'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _submitForm() async {
    if (_formKey.currentState?.validate() ?? false) {
      final newMedia = Media(
        id: '', // Firestore will generate this
        title: _titleController.text,
        author: _authorController.text,
        category: _selectedCategory,
        summary: _summaryController.text,
        coverUrl: _coverUrlController.text,
        // Default values for other fields
        available: true,
        rating: 0,
        tags: [],
        barcode: '', // Can be added later
        pages: 0,
        genre: '',
        addedDate: DateTime.now(),
      );

      // Use context.read to call the method without listening
      await context.read<MediaController>().addMedia(newMedia);

      // Check if the widget is still in the tree before popping
      if (mounted) {
        Navigator.of(context).pop();
      }
    }
  }
}
