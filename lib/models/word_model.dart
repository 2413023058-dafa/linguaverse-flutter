/// Model Data Kosakata LINGUAVERSE
class WordModel {
  final String? id;
  final String word;
  final String translation;
  final String languageCode;
  final String category;
  final String partOfSpeech;
  final String definition;
  final String? exampleSentence;
  final bool isFavorite;
  final DateTime? createdAt;

  WordModel({
    this.id,
    required this.word,
    required this.translation,
    this.languageCode = 'en',
    required this.category,
    this.partOfSpeech = 'Nomina',
    required this.definition,
    this.exampleSentence,
    this.isFavorite = false,
    this.createdAt,
  });

  /// Konversi dari Map Supabase / JSON ke Objek WordModel
  factory WordModel.fromJson(Map<String, dynamic> json) {
    return WordModel(
      id: json['id'] as String?,
      word: json['word'] as String? ?? '',
      translation: json['translation'] as String? ?? '',
      languageCode: json['language_code'] as String? ?? 'en',
      category: json['category'] as String? ?? 'Umum',
      partOfSpeech: json['part_of_speech'] as String? ?? 'Nomina',
      definition: json['definition'] as String? ?? '',
      exampleSentence: json['example_sentence'] as String?,
      isFavorite: json['is_favorite'] as bool? ?? false,
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'] as String)
          : null,
    );
  }

  /// Konversi Objek WordModel ke Map untuk disimpan di Supabase
  Map<String, dynamic> toJson({bool includeId = false}) {
    final map = <String, dynamic>{
      'word': word,
      'translation': translation,
      'language_code': languageCode,
      'category': category,
      'part_of_speech': partOfSpeech,
      'definition': definition,
      'example_sentence': exampleSentence,
      'is_favorite': isFavorite,
    };
    if (includeId && id != null) {
      map['id'] = id;
    }
    return map;
  }

  /// Salin objek dengan beberapa atribut baru
  WordModel copyWith({
    String? id,
    String? word,
    String? translation,
    String? languageCode,
    String? category,
    String? partOfSpeech,
    String? definition,
    String? exampleSentence,
    bool? isFavorite,
    DateTime? createdAt,
  }) {
    return WordModel(
      id: id ?? this.id,
      word: word ?? this.word,
      translation: translation ?? this.translation,
      languageCode: languageCode ?? this.languageCode,
      category: category ?? this.category,
      partOfSpeech: partOfSpeech ?? this.partOfSpeech,
      definition: definition ?? this.definition,
      exampleSentence: exampleSentence ?? this.exampleSentence,
      isFavorite: isFavorite ?? this.isFavorite,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
