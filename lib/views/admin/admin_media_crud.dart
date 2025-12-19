import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/media_controller.dart';

class AdminMediaCrud extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final ctrl = Provider.of<MediaController>(context);
    return Scaffold(
      appBar: AppBar(title: Text('Admin - Médias')),
      body: ListView.builder(
        itemCount: ctrl.medias.length,
        itemBuilder: (_, i) {
          final m = ctrl.medias[i];
          return ListTile(
            title: Text(m.title),
            subtitle: Text(m.author),
            trailing: Row(mainAxisSize: MainAxisSize.min, children: [
              IconButton(
                icon: Icon(Icons.edit),
                onPressed: () {
                  // TODO: edit
                },
              ),
              IconButton(
                icon: Icon(Icons.delete),
                onPressed: () => ctrl.deleteMedia(m.id),
              ),
            ]),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // open create media form
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
