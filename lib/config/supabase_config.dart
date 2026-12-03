/// Konfigurasi Kredensial Supabase menggunakan --dart-define
/// untuk menjamin keamanan tanpa melakukan hardcode API key di repositori.
///
/// Cara build dengan kredensial:
/// flutter build apk --release \
///   --dart-define=SUPABASE_URL=https://xxxx.supabase.co \
///   --dart-define=SUPABASE_ANON_KEY=eyJhbGci...
class SupabaseConfig {
  /// URL Project Supabase yang dibaca saat compile-time melalui --dart-define
  static const String url = String.fromEnvironment('SUPABASE_URL');

  /// Anon Key publik Supabase yang dibaca saat compile-time melalui --dart-define
  static const String anonKey = String.fromEnvironment('SUPABASE_ANON_KEY');

  /// Nama tabel utama kosakata di Supabase PostgreSQL
  static const String tableWords = 'words';

  /// Memeriksa apakah kredensial Supabase telah disetel dengan format yang valid
  static bool get isConfigured {
    final trimmedUrl = url.trim();
    final trimmedKey = anonKey.trim();
    return trimmedUrl.isNotEmpty &&
        trimmedKey.isNotEmpty &&
        trimmedUrl.startsWith('https://');
  }

  /// Pesan diagnostik apabila konfigurasi belum lengkap atau tidak valid
  static String? get configurationError {
    final trimmedUrl = url.trim();
    final trimmedKey = anonKey.trim();

    if (trimmedUrl.isEmpty && trimmedKey.isEmpty) {
      return 'SUPABASE_URL dan SUPABASE_ANON_KEY belum diisi saat build (--dart-define atau GitHub Secrets).';
    }
    if (trimmedUrl.isEmpty) {
      return 'SUPABASE_URL belum diisi saat build (--dart-define atau GitHub Secrets).';
    }
    if (trimmedKey.isEmpty) {
      return 'SUPABASE_ANON_KEY belum diisi saat build (--dart-define atau GitHub Secrets).';
    }
    if (!trimmedUrl.startsWith('https://')) {
      return 'Format SUPABASE_URL tidak valid. Harus diawali dengan https://';
    }
    return null;
  }
}
