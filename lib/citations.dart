import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum QuoteCategory {
  motivation,
  citation,
  proverbe,
  africain,
  amour,
  vie,
  amitie,
}

extension QuoteCategoryX on QuoteCategory {
  String get label => switch (this) {
        QuoteCategory.motivation => 'Motivation',
        QuoteCategory.citation => 'Citations',
        QuoteCategory.proverbe => 'Proverbes',
        QuoteCategory.africain => 'Afrique',
        QuoteCategory.amour => 'Amour',
        QuoteCategory.vie => 'Vie',
        QuoteCategory.amitie => 'Amitie',
      };

  String get badge => switch (this) {
        QuoteCategory.motivation => 'MOTIVATION',
        QuoteCategory.citation => 'CITATION',
        QuoteCategory.proverbe => 'PROVERBE',
        QuoteCategory.africain => 'AFRIQUE',
        QuoteCategory.amour => 'AMOUR',
        QuoteCategory.vie => 'VIE',
        QuoteCategory.amitie => 'AMITIÉ',
      };

  /// Couleur principale du badge — unique par catégorie
  Color get badgeColor => switch (this) {
        QuoteCategory.motivation => const Color(0xFFFF6B35), // orange feu
        QuoteCategory.citation   => const Color(0xFF6C63FF), // violet électrique
        QuoteCategory.proverbe   => const Color(0xFF00B4D8), // bleu cyan
        QuoteCategory.africain   => const Color(0xFFE9C46A), // or chaud
        QuoteCategory.amour      => const Color(0xFFE63946), // rouge passion
        QuoteCategory.vie        => const Color(0xFF2DC653), // vert nature
        QuoteCategory.amitie     => const Color(0xFFFF85A1), // rose doux
      };

  /// Couleur du texte sur le badge (noir ou blanc selon le fond)
  Color get badgeTextColor => switch (this) {
        QuoteCategory.africain => Colors.black87,
        QuoteCategory.vie      => Colors.black87,
        _                      => Colors.white,
      };
}

class Citation {
  const Citation({
    required this.id,
    required this.author,
    required this.text,
    required this.category,
    this.origin,
  });

  final String id;
  final String author;
  final String text;
  final QuoteCategory category;
  final String? origin;

  String get shareText {
    final buffer = StringBuffer()
      ..writeln('"$text"')
      ..write('- $author');

    if (origin != null && origin!.trim().isNotEmpty) {
      buffer.write(' ($origin)');
    }

    buffer.writeln();
    buffer.write('Partage depuis NeoWisdom');
    return buffer.toString();
  }
}

class FavoritesStore {
  FavoritesStore._();

  static final FavoritesStore instance = FavoritesStore._();
  static const String _storageKey = 'favorite_quote_ids';

  final ValueNotifier<Set<String>> favorites = ValueNotifier(<String>{});

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    favorites.value = (prefs.getStringList(_storageKey) ?? <String>[]).toSet();
  }

  bool contains(String quoteId) => favorites.value.contains(quoteId);

  Future<bool> toggle(String quoteId) async {
    final next = Set<String>.from(favorites.value);
    late final bool isNowFavorite;

    if (next.contains(quoteId)) {
      next.remove(quoteId);
      isNowFavorite = false;
    } else {
      next.add(quoteId);
      isNowFavorite = true;
    }

    favorites.value = next;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_storageKey, next.toList()..sort());
    return isNowFavorite;
  }
}
