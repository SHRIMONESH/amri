import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frontend/src/bloc/explore_bloc.dart';
import 'package:frontend/src/screens/explore_screen.dart';
import 'package:frontend/src/services/api_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // IMPORTANT: Replace with your Supabase URL and Anon Key
  // It's recommended to use flutter_dotenv to load these from a .env file
  await Supabase.initialize(
    url: 'YOUR_SUPABASE_URL', 
    anonKey: 'YOUR_SUPABASE_ANON_KEY',
  );

  runApp(const GramPulseApp());
}

class GramPulseApp extends StatelessWidget {
  const GramPulseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ExploreBloc(ApiService(SupabaseClient('YOUR_SUPABASE_URL', 'YOUR_SUPABASE_ANON_KEY')))..add(FetchPosts()),
      child: MaterialApp(
        title: 'GramPulse',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
          useMaterial3: true,
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.blueAccent,
            foregroundColor: Colors.white,
          ),
        ),
        home: const ExploreScreen(),
      ),
    );
  }
}
