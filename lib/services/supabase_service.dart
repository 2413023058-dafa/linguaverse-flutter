import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/word_model.dart';
import '../config/supabase_config.dart';

/// Service untuk menangani seluruh operasi CRUD database Supabase
class SupabaseService {
  /// Mengambil instance SupabaseClient setelah memvalidasi konfigurasi
  static SupabaseClient get _client {
    if (!SupabaseConfig.isConfigured) {
      throw Exception(
        SupabaseConfig.configurationError ??
            'Konfigurasi Supabase belum diatur.',
      );
    }
    return Supabase.instance.client;
  }

  /// Memformat pesan error agar informatif bagi pengguna
  static Exception _formatError(String action, Object error) {
    final msg = error.toString();

    if (!SupabaseConfig.isConfigured) {
      return Exception(
        SupabaseConfig.configurationError ??
            'Konfigurasi Supabase belum diatur.',
      );
    }

    if (error is PostgrestException) {
      if (error.code == '42P01' || msg.contains('does not exist')) {
        return Exception(
          '$action: Tabel "${SupabaseConfig.tableWords}" belum tersedia di database Supabase. Pastikan skema SQL sudah dijalankan.',
        );
      }
      if (error.code == '42501' || msg.toLowerCase().contains('policy')) {
        return Exception(
          '$action: Akses ditolak oleh kebijakan Row Level Security (RLS) pada tabel "${SupabaseConfig.tableWords}".',
        );
      }
      return Exception('$action: ${error.message}');
    }

    if (msg.contains('SocketException') ||
        msg.contains('Failed host lookup') ||
        msg.contains('ClientException')) {
      return Exception(
        '$action: Tidak dapat terhubung ke server Supabase. Periksa koneksi internet Anda atau pastikan SUPABASE_URL sudah benar.',
      );
    }

    final cleanMsg = msg.replaceFirst('Exception: ', '');
    return Exception('$action: $cleanMsg');
  }

  /// Membaca data kosakata dengan filter pencarian real-time dan kategori
  static Future<List<WordModel>> getWords({
    String query = '',
    String category = 'Semua',
  }) async {
    try {
      var queryBuilder = _client.from(SupabaseConfig.tableWords).select();

      // Filter kategori jika bukan 'Semua'
      if (category != 'Semua' && category.isNotEmpty) {
        queryBuilder = queryBuilder.eq('category', category);
      }

      // Filter pencarian teks (kata sumber, terjemahan, atau definisi)
      if (query.isNotEmpty) {
        queryBuilder = queryBuilder.or(
          'word.ilike.%$query%,translation.ilike.%$query%,definition.ilike.%$query%',
        );
      }

      // Urutkan berdasarkan waktu pembuatan terbaru
      final response = await queryBuilder.order('created_at', ascending: false);

      final List<dynamic> data = response as List<dynamic>;
      return data
          .map((item) => WordModel.fromJson(item as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw _formatError('Gagal memuat data kosakata', e);
    }
  }

  /// Membaca daftar kata favorit (Bookmark)
  static Future<List<WordModel>> getFavoriteWords() async {
    try {
      final response = await _client
          .from(SupabaseConfig.tableWords)
          .select()
          .eq('is_favorite', true)
          .order('created_at', ascending: false);

      final List<dynamic> data = response as List<dynamic>;
      return data
          .map((item) => WordModel.fromJson(item as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw _formatError('Gagal memuat daftar kata favorit', e);
    }
  }

  /// Menambahkan kosakata baru ke Supabase (Create)
  static Future<WordModel> addWord(WordModel word) async {
    try {
      final response = await _client
          .from(SupabaseConfig.tableWords)
          .insert(word.toJson())
          .select()
          .single();

      return WordModel.fromJson(response);
    } catch (e) {
      throw _formatError('Gagal menambahkan kosakata baru', e);
    }
  }

  /// Memperbarui status bookmark / favorit kata (Update)
  static Future<void> toggleFavorite(String id, bool newStatus) async {
    try {
      await _client
          .from(SupabaseConfig.tableWords)
          .update({'is_favorite': newStatus})
          .eq('id', id);
    } catch (e) {
      throw _formatError('Gagal memperbarui status favorit', e);
    }
  }

  /// Menghapus kosakata dari Supabase (Delete)
  static Future<void> deleteWord(String id) async {
    try {
      await _client
          .from(SupabaseConfig.tableWords)
          .delete()
          .eq('id', id);
    } catch (e) {
      throw _formatError('Gagal menghapus kosakata', e);
    }
  }
}
