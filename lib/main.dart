import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app_routes.dart';
import 'firebase_options.dart';
import 'providers/auth_provider.dart';
import 'providers/chat_provider.dart';
import 'providers/listings_provider.dart';
import 'services/auth_repository.dart';
import 'services/chat_repository.dart';
import 'services/firebase_auth_repository.dart';
import 'services/firestore_chat_repository.dart';
import 'services/firestore_listing_repository.dart';
import 'services/listing_repository.dart';
import 'theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(
    SouqApp(
      repository: FirestoreListingRepository(),
      authRepository: FirebaseAuthRepository(),
      chatRepository: FirestoreChatRepository(),
    ),
  );
}

class SouqApp extends StatelessWidget {
  const SouqApp({
    super.key,
    required this.repository,
    required this.authRepository,
    required this.chatRepository,
  });

  final ListingRepository repository;
  final AuthRepository authRepository;
  final ChatRepository chatRepository;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthProvider(authRepository)..loadSession(),
        ),
        ChangeNotifierProxyProvider<AuthProvider, ListingsProvider>(
          create: (_) => ListingsProvider(repository)..load(),
          update: (_, auth, listings) => listings!..setUser(auth.user?.id),
        ),
        ChangeNotifierProxyProvider<AuthProvider, ChatProvider>(
          create: (_) => ChatProvider(chatRepository),
          update: (_, auth, chat) => chat!..setUser(auth.user),
        ),
      ],
      child: MaterialApp(
        title: 'Souq',
        debugShowCheckedModeBanner: false,
        theme: souqTheme,
        initialRoute: AppRoutes.login,
        routes: AppRoutes.routes,
        builder: (context, child) {
          return Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFFDCE7E8),
                  Color(0xFFE8EFEF),
                  Color(0xFFD9E5DF),
                ],
              ),
            ),
            child: Container(
              constraints: const BoxConstraints(maxWidth: 450),
              decoration: BoxDecoration(
                color: SouqColors.background,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.7),
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: SouqColors.teal.withValues(alpha: 0.14),
                    blurRadius: 28,
                    spreadRadius: 2,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: child ?? const SizedBox.shrink(),
              ),
            ),
          );
        },
      ),
    );
  }
}