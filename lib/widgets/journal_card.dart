import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/journal_entry.dart';
import '../storage/journal_provider.dart';

class JournalCard extends StatelessWidget {
  final JournalEntry entry;
  final int index;
  const JournalCard({super.key, required this.entry, required this.index});

  String get displayDate {
    final dt = entry.date;
    return "${dt.year}-${dt.month.toString().padLeft(2,'0')}-${dt.day.toString().padLeft(2,'0')}";
  }

  @override
  Widget build(BuildContext context) {
    Uint8List? bytes;
    if (entry.imageBase64 != null && entry.imageBase64!.isNotEmpty) {
      try { bytes = base64Decode(entry.imageBase64!); } catch (_) { bytes = null; }
    }

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: bytes != null
            ? ClipRRect(borderRadius: BorderRadius.circular(8), child: Image.memory(bytes, width: 56, height: 56, fit: BoxFit.cover))
            : const CircleAvatar(child: Icon(Icons.book)),
        title: Text(entry.title.isNotEmpty ? entry.title : '(Tanpa Judul)'),
        subtitle: Text('$displayDate\n${entry.content}', maxLines: 2, overflow: TextOverflow.ellipsis),
        isThreeLine: true,
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.redAccent),
          onPressed: () async {
            // ambil provider sebelum async gap
            final provider = Provider.of<JournalProvider>(context, listen: false);

            final ok = await showDialog<bool>(
              context: context,
              builder: (ctx) => AlertDialog(
                title: const Text('Hapus catatan?'),
                content: const Text('Apakah Anda yakin ingin menghapus catatan ini?'),
                actions: [
                  TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Batal')),
                  TextButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Hapus', style: TextStyle(color: Colors.red))),
                ],
              ),
            );

            if (ok == true) {
              await provider.deleteEntry(index);
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Catatan dihapus')));
              }
            }
          },
        ),
      ),
    );
  }
}
