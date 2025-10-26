import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../storage/journal_storage.dart';

class AddEntryPage extends StatefulWidget {
  const AddEntryPage({super.key});

  @override
  State<AddEntryPage> createState() => _AddEntryPageState();
}

class _AddEntryPageState extends State<AddEntryPage> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _textController = TextEditingController();
  Uint8List? _imageData;
  DateTime _selectedDate = DateTime.now();

  // 📸 Pilih gambar dari galeri
  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      final Uint8List bytes = await image.readAsBytes();
      setState(() {
        _imageData = bytes;
      });
    }
  }

  // 📅 Pilih tanggal
  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  // 💾 Simpan entri ke storage
  void _saveEntry() {
    if (_titleController.text.isEmpty && _textController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Isi judul atau teks jurnal terlebih dahulu!')),
      );
      return;
    }
    
    final entry = {
      'title': _titleController.text,
      'text': _textController.text,
      'date': _selectedDate.toIso8601String(),
      'image': _imageData,
    };

    JournalStorage.addEntry(entry);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Jurnal Baru'),
        backgroundColor: Colors.deepPurple[300],
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Judul jurnal
            TextField(
              controller: _titleController,
              decoration: InputDecoration(
                labelText: 'Judul Jurnal',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 15),

            // Pilih tanggal
            GestureDetector(
  onTap: _pickDate,
  child: Container(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    decoration: BoxDecoration(
      border: Border.all(color: Colors.deepPurple, width: 1.2),
      borderRadius: BorderRadius.circular(12),
      color: Colors.deepPurple[50],
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.calendar_month, color: Colors.deepPurple),
        const SizedBox(width: 10),
        Text(
          '${_selectedDate.day.toString().padLeft(2, '0')}-'
          '${_selectedDate.month.toString().padLeft(2, '0')}-'
          '${_selectedDate.year}',
          style: const TextStyle(
            fontSize: 16,
            color: Colors.black87,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(width: 8),
        const Icon(Icons.arrow_drop_down, color: Colors.deepPurple),
      ],
    ),
  ),
),

            const SizedBox(height: 15),

            // Isi jurnal
            TextField(
              controller: _textController,
              maxLines: 6,
              decoration: InputDecoration(
                hintText: 'Tulis cerita atau perasaanmu hari ini...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Preview gambar
            if (_imageData != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.memory(_imageData!, height: 180, fit: BoxFit.cover),
              )
            else
              const Icon(Icons.image_outlined, size: 80, color: Colors.grey),

            const SizedBox(height: 15),

            // Tombol pilih gambar
            ElevatedButton.icon(
              onPressed: _pickImage,
              icon: const Icon(Icons.photo),
              label: const Text('Pilih Gambar'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple[200],
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 10),

            // Tombol simpan
            ElevatedButton.icon(
              onPressed: _saveEntry,
              icon: const Icon(Icons.save),
              label: const Text('Simpan Jurnal'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple[400],
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
