import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'controllers/media_controller.dart';
import 'controllers/event_controller.dart';
import 'controllers/user_controller.dart';
import 'controllers/borrowing_controller.dart';
import 'services/auth_service.dart';
import 'views/auth/login_view.dart';
import 'views/auth/register_view.dart';
import 'views/catalog/borrow_screen.dart';
import 'views/events/events_view.dart';
import 'utils/app_colors.dart';
import 'utils/app_routes.dart';
import 'views/auth/auth_wrapper.dart';
import 'views/home_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MediaciteApp());
}

class MediaciteApp extends StatelessWidget {
  const MediaciteApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<AuthService>(create: (_) => AuthService()),
        StreamProvider<User?>(
          create: (context) => context.read<AuthService>().userChanges,
          initialData: null,
        ),
        ChangeNotifierProvider(create: (_) => MediaController()),
        ChangeNotifierProvider(create: (_) => EventController()),
        ChangeNotifierProvider(create: (_) => UserController()),
        ChangeNotifierProvider(create: (_) => BorrowingController()),
      ],
      child: MaterialApp(
        title: 'Mediacite',
        theme: ThemeData(
          primarySwatch: AppColors.primarySwatch,
        ),
        home: const AuthWrapper(),
        routes: {
          Routes.borrow: (_) => BorrowScreen(),
          Routes.events: (_) => EventsView(),
          Routes.login: (_) => LoginView(),
          Routes.register: (_) => RegisterView(),
          Routes.home: (_) => HomeView(),
        },
      ),
    );
  }
}
