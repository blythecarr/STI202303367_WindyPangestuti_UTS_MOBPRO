import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import '../storage/journal_storage.dart';
import '../pages/add_entry_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Map<String, dynamic>> _entries = [];

  @override
  void initState() {
    super.initState();
    _loadEntries();
  }

  Future<void> _loadEntries() async {
    final entries = await JournalStorage.getEntries();
    setState(() => _entries = entries);
  }

  Future<void> _deleteEntry(int index) async {
    await JournalStorage.deleteEntry(index);
    await _loadEntries();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purple[50],
      appBar: AppBar(
        backgroundColor: Colors.purple[300],
        title: const Text('Jurnal Pribadi'),
        centerTitle: true,
      ),
      body: _entries.isEmpty
          ? const Center(
              child: Text(
                'Belum ada jurnal.\nTekan + untuk menambah.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
            )
          : ListView.builder(
              itemCount: _entries.length,
              itemBuilder: (context, index) {
                final e = _entries[index];
                Uint8List? img;
                if (e['image'] != null) {
                  img = base64Decode(e['image']);
                }

                return Card(
                  color: Colors.white,
                  margin:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  child: ListTile(
                    leading: img != null
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.memory(img,
                                width: 60, height: 60, fit: BoxFit.cover),
                          )
                        : const Icon(Icons.book, size: 40, color: Colors.purple),
                    title: Text(e['title'] ?? '(Tanpa Judul)'),
                    subtitle: Text(
                        '${e['date']?.substring(0, 10) ?? ''}\n${e['text'] ?? ''}'),
                    isThreeLine: true,
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.redAccent),
                      onPressed: () => _deleteEntry(index),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.purple[300],
        child: const Icon(Icons.add),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddEntryPage()),
          );
          _loadEntries(); // refresh setelah balik
        },
      ),
    );
  }
}
