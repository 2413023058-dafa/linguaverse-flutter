import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'config/supabase_config.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inisialisasi Supabase hanya jika kredensial --dart-define sudah dikonfigurasi
  // agar aplikasi tidak crash saat startup ketika kredensial belum disetel.
  if (SupabaseConfig.isConfigured) {
    try {
      await Supabase.initialize(
        url: SupabaseConfig.url.trim(),
        anonKey: SupabaseConfig.anonKey.trim(),
      );
    } catch (e) {
      debugPrint('Gagal inisialisasi Supabase: $e');
    }
  } else {
    debugPrint(
      'Peringatan Konfigurasi Supabase: ${SupabaseConfig.configurationError}',
    );
  }

  runApp(const LinguaverseApp());
}

class LinguaverseApp extends StatelessWidget {
  const LinguaverseApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Skema warna Navy & Sky Blue sesuai identitas visual LINGUAVERSE
    const primaryNavy = Color(0xFF0F172A);
    const accentSky = Color(0xFF0284C7);

    final colorScheme = ColorScheme.fromSeed(
      seedColor: accentSky,
      primary: primaryNavy,
      secondary: accentSky,
      brightness: Brightness.light,
    );

    return MaterialApp(
      title: 'LINGUAVERSE',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: colorScheme,
        textTheme: GoogleFonts.plusJakartaSansTextTheme(
          Theme.of(context).textTheme,
        ),
        appBarTheme: AppBarTheme(
          centerTitle: false,
          elevation: 0,
          backgroundColor: colorScheme.surface,
          foregroundColor: colorScheme.onSurface,
          titleTextStyle: GoogleFonts.plusJakartaSans(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: colorScheme.onSurface,
          ),
        ),
        cardTheme: CardThemeData(
          elevation: 1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: colorScheme.surfaceVariant.withOpacity(0.3),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: colorScheme.outlineVariant),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: colorScheme.primary, width: 2),
          ),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
