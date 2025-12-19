import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AdminUsers extends StatelessWidget {
  final _users = FirebaseFirestore.instance.collection('users');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Admin - Utilisateurs')),
      body: StreamBuilder(
        stream: _users.snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return Center(child: CircularProgressIndicator());
          final docs = snapshot.data!.docs;
          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (_, i) {
              final d = docs[i];
              return ListTile(
                title: Text(d['email'] ?? '—'),
                subtitle: Text('Role: ${d['role'] ?? 'user'}'),
                trailing: TextButton(
                  child: Text('Changer rôle'),
                  onPressed: () {
                    // TODO: role management
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
