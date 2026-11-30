import 'package:flutter/material.dart';
import '../models/word_model.dart';
import '../services/supabase_service.dart';

/// Layar Form Tambah Kosakata Baru (Create)
class AddWordScreen extends StatefulWidget {
  const AddWordScreen({super.key});

  @override
  State<AddWordScreen> createState() => _AddWordScreenState();
}

class _AddWordScreenState extends State<AddWordScreen> {
  final _formKey = GlobalKey<FormState>();

  final _wordController = TextEditingController();
  final _translationController = TextEditingController();
  final _definitionController = TextEditingController();
  final _exampleController = TextEditingController();

  String _selectedCategory = 'Umum';
  String _selectedPartOfSpeech = 'Nomina';
  bool _isFavorite = false;
  bool _isSubmitting = false;

  final List<String> _categories = [
    'Umum',
    'Akademik',
    'Sains',
    'Medis',
    'Teknologi',
  ];

  final List<String> _partsOfSpeech = [
    'Nomina',
    'Verba',
    'Adjektiva',
    'Adverbia',
    'Pronomina',
    'Idiom / Frasa',
  ];

  @override
  void dispose() {
    _wordController.dispose();
    _translationController.dispose();
    _definitionController.dispose();
    _exampleController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSubmitting = true);

    try {
      final newWord = WordModel(
        word: _wordController.text.trim(),
        translation: _translationController.text.trim(),
        category: _selectedCategory,
        partOfSpeech: _selectedPartOfSpeech,
        definition: _definitionController.text.trim(),
        exampleSentence: _exampleController.text.trim().isNotEmpty
            ? _exampleController.text.trim()
            : null,
        isFavorite: _isFavorite,
      );

      await SupabaseService.addWord(newWord);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Kosakata baru berhasil disimpan ke Supabase!'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pop(context, true); // Berikan sinyal sukses kembali
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Gagal menyimpan kata: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Kosakata Baru'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Input Kata Sumber
              TextFormField(
                controller: _wordController,
                decoration: InputDecoration(
                  labelText: 'Kata / Istilah Asli *',
                  hintText: 'Contoh: Serendipity, Algorithm',
                  prefixIcon: const Icon(Icons.text_fields),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (val) {
                  if (val == null || val.trim().isEmpty) {
                    return 'Kata asli wajib diisi';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Input Terjemahan Indonesia
              TextFormField(
                controller: _translationController,
                decoration: InputDecoration(
                  labelText: 'Arti / Terjemahan (Indonesia) *',
                  hintText: 'Contoh: Keberuntungan tak terduga',
                  prefixIcon: const Icon(Icons.translate),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (val) {
                  if (val == null || val.trim().isEmpty) {
                    return 'Terjemahan kata wajib diisi';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Baris Kategori & Jenis Kata
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: _selectedCategory,
                      decoration: InputDecoration(
                        labelText: 'Kategori *',
                        prefixIcon: const Icon(Icons.category),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      items: _categories.map((cat) {
                        return DropdownMenuItem(value: cat, child: Text(cat));
                      }).toList(),
                      onChanged: (val) {
                        if (val != null) setState(() => _selectedCategory = val);
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: _selectedPartOfSpeech,
                      decoration: InputDecoration(
                        labelText: 'Jenis Kata *',
                        prefixIcon: const Icon(Icons.class_),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      items: _partsOfSpeech.map((pos) {
                        return DropdownMenuItem(value: pos, child: Text(pos));
                      }).toList(),
                      onChanged: (val) {
                        if (val != null) setState(() => _selectedPartOfSpeech = val);
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Definisi Lengkap
              TextFormField(
                controller: _definitionController,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: 'Definisi / Pengertian *',
                  hintText: 'Tuliskan makna terperinci mengenai kosakata ini...',
                  alignLabelWithHint: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (val) {
                  if (val == null || val.trim().isEmpty) {
                    return 'Definisi kata wajib diisi';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Contoh Kalimat (Opsional)
              TextFormField(
                controller: _exampleController,
                maxLines: 2,
                decoration: InputDecoration(
                  labelText: 'Contoh Penggunaan dalam Kalimat (Opsional)',
                  hintText: 'Contoh: Finding this solution was pure serendipity.',
                  alignLabelWithHint: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Tandai sebagai Favorit
              SwitchListTile(
                title: const Text('Tandai sebagai Kosakata Favorit'),
                subtitle: const Text('Langsung masukkan ke daftar bookmark'),
                secondary: Icon(
                  _isFavorite ? Icons.bookmark : Icons.bookmark_border,
                  color: _isFavorite ? Colors.amber.shade700 : null,
                ),
                value: _isFavorite,
                onChanged: (val) => setState(() => _isFavorite = val),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(
                    color: Theme.of(context).colorScheme.outlineVariant,
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Tombol Simpan
              SizedBox(
                width: double.infinity,
                height: 50,
                child: FilledButton.icon(
                  onPressed: _isSubmitting ? null : _submitForm,
                  icon: _isSubmitting
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(Icons.save),
                  label: Text(
                    _isSubmitting ? 'Menyimpan...' : 'Simpan Kosakata ke Supabase',
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
