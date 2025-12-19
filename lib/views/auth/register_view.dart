import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../services/auth_service.dart';
import '../../utils/app_routes.dart';

class RegisterView extends StatefulWidget {
  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  final _form = GlobalKey<FormState>();
  String email = '';
  String password = '';
  String name = '';
  bool loading = false;
  String error = '';

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthService>(context, listen: false);
    return Scaffold(
      appBar: AppBar(title: Text('Inscription')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _form,
          child: Column(
            children: [
              TextFormField(
                decoration: InputDecoration(labelText: 'Nom'),
                validator: (val) => val!.isEmpty ? 'Entrez un nom' : null,
                onSaved: (val) => name = val!,
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'Email'),
                onSaved: (v) => email = v ?? '',
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'Mot de passe'),
                obscureText: true,
                onSaved: (v) => password = v ?? '',
              ),
              SizedBox(height: 16),
              if (error.isNotEmpty) Text(error, style: TextStyle(color: Colors.red)),
              ElevatedButton(
                onPressed: loading ? null : () async {
                  _form.currentState?.save();
                  setState(() { loading = true; error = ''; });
                  try {
                    await auth.register(email, password, name);
                    Navigator.pushReplacementNamed(context, Routes.home);
                  } catch (e) {
                    setState(() { error = e.toString(); loading = false; });
                  }
                },
                child: loading ? CircularProgressIndicator() : Text('S\'inscrire'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
