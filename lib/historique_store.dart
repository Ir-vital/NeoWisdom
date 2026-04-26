import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Garde en mémoire les IDs des citations vues (max 50, les plus récentes)
class HistoriqueStore {
  HistoriqueStore._();
  static final HistoriqueStore instance = HistoriqueStore._();

  static const String _key = 'historique_ids';
  static const int _maxSize = 50;

  final ValueNotifier<List<String>> _ids = ValueNotifier([]);

  List<String> get ids => List.unmodifiable(_ids.value);

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    _ids.value = prefs.getStringList(_key) ?? [];
  }

  Future<void> add(String quoteId) async {
    final list = List<String>.from(_ids.value);
    list.remove(quoteId); // évite les doublons
    list.insert(0, quoteId); // plus récent en premier
    if (list.length > _maxSize) list.removeLast();
    _ids.value = list;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_key, list);
  }

  Future<void> clear() async {
    _ids.value = [];
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }
}
