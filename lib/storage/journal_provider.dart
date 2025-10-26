import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/journal_entry.dart';

class JournalProvider extends ChangeNotifier {
  final List<JournalEntry> _entries = [];
  List<JournalEntry> get entries => _entries;

  JournalProvider() {
    loadEntries();
  }

  Future<void> addEntry(JournalEntry entry) async {
    _entries.add(entry);
    await saveEntries();
    notifyListeners();
  }

  Future<void> deleteEntry(int index) async {
    _entries.removeAt(index);
    await saveEntries();
    notifyListeners();
  }

  Future<void> saveEntries() async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = _entries.map((e) => jsonEncode(e.toJson())).toList();
    await prefs.setStringList('journal_entries', encoded);
  }

  Future<void> loadEntries() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getStringList('journal_entries') ?? [];
    _entries.clear();
    _entries.addAll(data.map((e) => JournalEntry.fromJson(jsonDecode(e))));
    notifyListeners();
  }
}
