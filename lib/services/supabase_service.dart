import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/word_model.dart';
import '../config/supabase_config.dart';

/// Service untuk menangani seluruh operasi CRUD database Supabase
class SupabaseService {
  static final SupabaseClient _client = Supabase.instance.client;

  /// Membaca data kosakata dengan filter pencarian real-time dan kategori
  static Future<List<WordModel>> getWords({
    String query = '',
    String category = 'Semua',
  }) async {
    try {
      var queryBuilder = _client.from('words').select();

      // Filter kategori jika bukan 'Semua'
      if (category != 'Semua' && category.isNotEmpty) {
        queryBuilder = queryBuilder.eq('category', category);
      }

      // Filter pencarian teks (kata sumber atau terjemahan)
      if (query.isNotEmpty) {
        queryBuilder = queryBuilder.or(
          'word.ilike.%$query%,translation.ilike.%$query%,definition.ilike.%$query%',
        );
      }

      // Urutkan berdasarkan waktu pembuatan terbaru
      final response = await queryBuilder.order('created_at', ascending: false);

      final List<dynamic> data = response as List<dynamic>;
      return data.map((item) => WordModel.fromJson(item as Map<String, dynamic>)).toList();
    } catch (e) {
      // Jika terjadi kendala koneksi atau konfigurasi
      throw Exception('Gagal memuat data kosakata dari Supabase: $e');
    }
  }

  /// Membaca daftar kata favorit (Bookmark)
  static Future<List<WordModel>> getFavoriteWords() async {
    try {
      final response = await _client
          .from('words')
          .select()
          .eq('is_favorite', true)
          .order('created_at', ascending: false);

      final List<dynamic> data = response as List<dynamic>;
      return data.map((item) => WordModel.fromJson(item as Map<String, dynamic>)).toList();
    } catch (e) {
      throw Exception('Gagal memuat daftar kata favorit: $e');
    }
  }

  /// Menambahkan kosakata baru ke Supabase (Create)
  static Future<WordModel> addWord(WordModel word) async {
    try {
      final response = await _client
          .from('words')
          .insert(word.toJson())
          .select()
          .single();

      return WordModel.fromJson(response);
    } catch (e) {
      throw Exception('Gagal menambahkan kosakata baru: $e');
    }
  }

  /// Memperbarui status bookmark / favorit kata (Update)
  static Future<void> toggleFavorite(String id, bool newStatus) async {
    try {
      await _client
          .from('words')
          .update({'is_favorite': newStatus})
          .eq('id', id);
    } catch (e) {
      throw Exception('Gagal memperbarui status favorit: $e');
    }
  }

  /// Menghapus kosakata dari Supabase (Delete)
  static Future<void> deleteWord(String id) async {
    try {
      await _client.from('words').delete().eq('id', id);
    } catch (e) {
      throw Exception('Gagal menghapus kosakata: $e');
    }
  }
}
