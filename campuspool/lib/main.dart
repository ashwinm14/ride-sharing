import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:campuspool/theme/index.dart';
import 'package:campuspool/providers/index.dart';
import 'package:campuspool/screens/index.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const CampusPoolApp());
}

class CampusPoolApp extends StatelessWidget {
  const CampusPoolApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => RideProvider()),
        ChangeNotifierProvider(
            create: (_) => RequestProvider()),
        ChangeNotifierProvider(
            create: (_) => RatingProvider()),
      ],
      child: MaterialApp(
        title: 'CampusPool',
        theme: AppTheme.darkTheme,
        debugShowCheckedModeBanner: false,
        home: const _HomePage(),
        routes: {
          '/login': (_) => const LoginScreen(),
          '/signup': (_) => const SignupScreen(),
          '/home': (_) => const HomeScreen(),
          '/create-ride': (_) => const CreateRideScreen(),
          '/ride-details': (context) {
            final rideId = ModalRoute.of(context)
                ?.settings
                .arguments as String;
            return RideDetailsScreen(rideId: rideId);
          },
          '/request-ride': (context) {
            final rideId = ModalRoute.of(context)
                ?.settings
                .arguments as String;
            return RequestRideScreen(rideId: rideId);
          },
          '/rating': (context) {
            final args = ModalRoute.of(context)
                ?.settings
                .arguments as Map<String, String>;
            return RatingScreen(
              rideId: args['rideId'] ?? '',
              ratedUserId: args['ratedUserId'] ?? '',
              userName: args['userName'] ?? '',
            );
          },
        },
      ),
    );
  }
}

class _HomePage extends StatelessWidget {
  const _HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<AuthProvider>(
        builder: (context, authProvider, _) {
          // Check auth state on app start
          Future.microtask(
            () => authProvider.getCurrentUser(),
          );

          if (authProvider.isAuthenticated) {
            return const HomeScreen();
          } else {
            return const LoginScreen();
          }
        },
      ),
    );
  }
}
