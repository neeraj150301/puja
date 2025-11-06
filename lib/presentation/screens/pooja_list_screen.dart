import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:practice/presentation/providers/language_provider.dart';
import 'package:practice/utils/enum.dart';
import '../../domain/models/pooja.dart';
import '../../domain/repository/pooja_repository.dart';
import 'pooja_details_screen.dart';
import '../widgets/pooja_card.dart';

class PoojaListScreen extends ConsumerStatefulWidget {
  const PoojaListScreen({super.key});

  @override
  ConsumerState<PoojaListScreen> createState() => _PoojaListScreenState();
}

class _PoojaListScreenState extends ConsumerState<PoojaListScreen> {
  final repo = PoojaRepository();
  late Future<List<Pooja>> _future;
  String _query = '';
  int _hintIndex = 0;
  late final List<Map<String, String>> _hints;

  @override
  void initState() {
    super.initState();
    _future = repo.loadAll();
    _hints = [
      {'en': 'Satyanarayan', 'hi': 'सत्यनारायण'},
      {'en': 'Ganesh', 'hi': 'गणेश'},
      {'en': 'Navratri', 'hi': 'नवरात्रि'},
      {'en': 'Lakshmi Puja', 'hi': 'लक्ष्मी पूजा'},
      {'en': 'Hanuman Chalisa', 'hi': 'हनुमान चालीसा'},
    ];
    // Flip hint text every 3 seconds
    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 3));
      if (!mounted) return false;
      setState(() {
        _hintIndex = (_hintIndex + 1) % _hints.length;
      });
      return true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final language = ref.watch(languageProvider);
    String getText(String en, String hi) =>
        language == AppLanguage.en ? en : hi;

    final size = MediaQuery.of(context).size;
    final hint = language == AppLanguage.en
        ? 'Search puja, e.g. ${_hints[_hintIndex]['en']}…'
        : 'पूजा खोजें, जैसे ${_hints[_hintIndex]['hi']}…';

    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Stack(
        children: [
          // Gradient curved header
          Container(
            height: size.height * 0.30,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xffFF6B00), Color(0xffFFB74D)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(32),
                bottomRight: Radius.circular(32),
              ),
            ),
            padding: const EdgeInsets.only(top: 60, left: 20, right: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Row: title + language
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      getText('Find your Pooja', 'अपनी पूजा खोजें'),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    PopupMenuButton<AppLanguage>(
                      initialValue: language,
                      onSelected: (lang) =>
                          ref.read(languageProvider.notifier).state = lang,
                      itemBuilder: (_) => const [
                        PopupMenuItem(
                          value: AppLanguage.en,
                          child: Text('English'),
                        ),
                        PopupMenuItem(
                          value: AppLanguage.hi,
                          child: Text('हिन्दी'),
                        ),
                      ],
                      icon: const Icon(
                        Icons.language_rounded,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                // Glassmorphic search bar
                ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: hint,
                        hintStyle: const TextStyle(color: Colors.white70),
                        prefixIcon: const Icon(
                          Icons.search,
                          color: Colors.white,
                        ),
                        filled: true,
                        fillColor: Colors.white.withOpacity(0.1),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      style: const TextStyle(color: Colors.white),
                      onChanged: (v) => setState(() => _query = v.trim()),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Main Content
          Padding(
            padding: EdgeInsets.only(
              top: size.height * 0.29,
              left: 16,
              right: 16,
            ),
            child: FutureBuilder<List<Pooja>>(
              future: _future,
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final items = snapshot.data!;
                final filtered = _query.isEmpty
                    ? items
                    : items.where((p) {
                        final content = '${p.title.en} ${p.title.hi}'
                            .toLowerCase();
                        return content.contains(_query.toLowerCase());
                      }).toList();

                if (filtered.isEmpty) {
                  return Center(
                    child: Text(
                      getText('No matching puja found', 'कोई पूजा नहीं मिली'),
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  );
                }

                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListView.builder(
                    padding: const EdgeInsets.only(top: 20, bottom: 80),
                    itemCount: filtered.length,
                    itemBuilder: (context, i) {
                      final p = filtered[i];
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6.0),
                        child: Hero(
                          tag: p.id,
                          child: PoojaCard(
                            pooja: p,
                            onTap: () => Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => PoojaDetailsScreen(pooja: p),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
