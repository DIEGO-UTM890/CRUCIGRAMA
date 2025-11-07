import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'widgets/crossword_puzzle_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://macqorydhzdtueeyfsoj.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im1hY3FvcnlkaHpkdHVlZXlmc29qIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjE1ODE0MTcsImV4cCI6MjA3NzE1NzQxN30.iXZNDMfUeT--vAKiFcQijahK6VZ_Egb8HaTSAZNIblw',
  );

  runApp(
    ProviderScope(
      child: MaterialApp(
        title: 'Crossword Puzzle',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorSchemeSeed: Colors.blueGrey,
          brightness: Brightness.light,
        ),
        home: CrosswordPuzzleApp(),
      ),
    ),
  );
}
