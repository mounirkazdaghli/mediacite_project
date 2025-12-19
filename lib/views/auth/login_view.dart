import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../services/auth_service.dart';
import '../../utils/app_routes.dart';

class LoginView extends StatefulWidget {
  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _form = GlobalKey<FormState>();
  String email = '';
  String password = '';
  bool loading = false;
  String error = '';

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthService>(context, listen: false);
    return Scaffold(
      appBar: AppBar(title: Text('Connexion')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _form,
          child: Column(
            children: [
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
                    await auth.signIn(email, password);
                  } catch (e) {
                    setState(() { error = e.toString(); loading = false; });
                  }
                },
                child: loading ? CircularProgressIndicator() : Text('Se connecter'),
              ),
              TextButton(
                onPressed: () => Navigator.pushNamed(context, Routes.register),
                child: Text('Créer un compte')
              )
            ],
          ),
        ),
      ),
    );
  }
}
