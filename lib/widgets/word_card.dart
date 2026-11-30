import 'package:flutter/material.dart';
import '../models/word_model.dart';

/// Kartu Kosakata Modern Material 3
class WordCardWidget extends StatelessWidget {
  final WordModel word;
  final VoidCallback onTap;
  final VoidCallback onToggleFavorite;
  final VoidCallback onDelete;

  const WordCardWidget({
    super.key,
    required this.word,
    required this.onTap,
    required this.onToggleFavorite,
    required this.onDelete,
  });

  Color _getCategoryBadgeColor(String category, BuildContext context) {
    switch (category) {
      case 'Umum':
        return Colors.blue.shade600;
      case 'Akademik':
        return Colors.deepPurple.shade600;
      case 'Sains':
        return Colors.teal.shade600;
      case 'Medis':
        return Colors.rose.shade600;
      case 'Teknologi':
        return Colors.indigo.shade600;
      default:
        return Colors.blueGrey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final badgeColor = _getCategoryBadgeColor(word.category, context);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: theme.colorScheme.outlineVariant.withOpacity(0.5)),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Baris Atas: Badge Kategori & Tombol Aksi
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Badge Kategori & Part of Speech
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: badgeColor.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.Border.all(color: badgeColor.withOpacity(0.3)),
                        ),
                        child: Text(
                          word.category,
                          style: TextStyle(
                            color: badgeColor,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surfaceVariant,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          word.partOfSpeech,
                          style: TextStyle(
                            color: theme.colorScheme.onSurfaceVariant,
                            fontSize: 11,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ),
                    ],
                  ),
                  // Tombol Bookmark & Hapus
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(
                          word.isFavorite ? Icons.bookmark : Icons.bookmark_border,
                          color: word.isFavorite ? Colors.amber.shade700 : theme.colorScheme.outline,
                          size: 22,
                        ),
                        tooltip: word.isFavorite ? 'Hapus dari Favorit' : 'Simpan ke Favorit',
                        onPressed: onToggleFavorite,
                      ),
                      IconButton(
                        icon: Icon(
                          Icons.delete_outline,
                          color: theme.colorScheme.error.withOpacity(0.7),
                          size: 20,
                        ),
                        tooltip: 'Hapus Kosakata',
                        onPressed: onDelete,
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // Kata Sumber & Terjemahan
              Text(
                word.word,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: theme.colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                word.translation,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: theme.colorScheme.primary,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 8),

              // Definisi Singkat
              Text(
                word.definition,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                  height: 1.3,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
