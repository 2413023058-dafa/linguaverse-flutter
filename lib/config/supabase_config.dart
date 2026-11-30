/// Konfigurasi Kredensial Supabase menggunakan --dart-define
/// untuk menjamin keamanan tanpa melakukan hardcode API key di repositori.
class SupabaseConfig {
  static const String _envUrl = String.fromEnvironment('SUPABASE_URL');
  static const String _envAnonKey = String.fromEnvironment('SUPABASE_ANON_KEY');

  /// URL Project Supabase (fallback ke placeholder jika tidak diisi)
  static String get url =>
      _envUrl.trim().isNotEmpty ? _envUrl : 'https://placeholder.supabase.co';

  /// Anon Key publik Supabase (fallback ke placeholder jika tidak diisi)
  static String get anonKey =>
      _envAnonKey.trim().isNotEmpty ? _envAnonKey : 'placeholder-anon-key';

  /// Memeriksa apakah kredensial telah disetel dengan benar
  static bool get isConfigured {
    return url.isNotEmpty &&
        anonKey.isNotEmpty &&
        !url.contains('placeholder.supabase.co');
  }
}
