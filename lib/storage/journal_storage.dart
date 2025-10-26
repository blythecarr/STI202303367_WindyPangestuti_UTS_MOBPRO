import 'dart:convert';
import 'dart:typed_data';
import 'package:shared_preferences/shared_preferences.dart';

class JournalStorage {
  static const String _key = 'journal_entries';

  static Future<List<Map<String, dynamic>>> getEntries() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getStringList(_key) ?? [];
    return data.map((e) => jsonDecode(e) as Map<String, dynamic>).toList();
  }

  static Future<void> addEntry(Map<String, dynamic> entry) async {
    final prefs = await SharedPreferences.getInstance();
    final entries = prefs.getStringList(_key) ?? [];

    final newEntry = {
      ...entry,
      'image': entry['image'] != null
          ? base64Encode(entry['image'] as Uint8List)
          : null,
    };

    entries.add(jsonEncode(newEntry));
    await prefs.setStringList(_key, entries);
  }

  static Future<void> deleteEntry(int index) async {
    final prefs = await SharedPreferences.getInstance();
    final entries = prefs.getStringList(_key) ?? [];
    if (index < entries.length) {
      entries.removeAt(index);
      await prefs.setStringList(_key, entries);
    }
  }
}
