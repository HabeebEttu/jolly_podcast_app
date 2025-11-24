import 'package:flutter/material.dart';
import 'package:jolly_podcast_app/models/episode.dart';
import 'package:jolly_podcast_app/models/podcast.dart';
import 'package:jolly_podcast_app/providers/auth_provider.dart';
import 'package:jolly_podcast_app/providers/player_provider.dart';
import 'package:jolly_podcast_app/providers/podcast_provider.dart';
import 'package:jolly_podcast_app/services/api_service.dart';
import 'package:jolly_podcast_app/services/auth_service.dart';
import 'package:jolly_podcast_app/services/storage_service.dart';
import 'package:jolly_podcast_app/themes/jolly_theme.dart';
import 'package:jolly_podcast_app/views/auth/login_screen.dart';
import 'package:jolly_podcast_app/views/home/podcasts_screen.dart';
import 'package:jolly_podcast_app/views/player/podcast_player_screen.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final ApiService apiService = ApiService();
  final StorageService storageService = StorageService();
  await storageService.init();
  final AuthService authService = AuthService(
    apiService: apiService,
    storageService: storageService,
  );
  await authService.getStoredToken();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthProvider(authService: authService),
        ),
        ChangeNotifierProvider(
          create: (_) => PodcastProvider(apiService: apiService),
        ),
        ChangeNotifierProvider(create: (_) => PlayerProvider()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    AuthProvider auth = Provider.of<AuthProvider>(context,listen: false);

    return MaterialApp(
      title: 'Jolly Podcast',
      theme: JollyTheme.lightTheme,
      home: auth.user==null?LoginScreen():PodcastsScreen(),
      routes: {
        "/home": (context)=>PodcastsScreen(),
      },
    );
  }
}

