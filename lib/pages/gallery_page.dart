import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import '../storage/journal_storage.dart';

class GalleryPage extends StatefulWidget {
  const GalleryPage({super.key});

  @override
  State<GalleryPage> createState() => _GalleryPageState();
}

class _GalleryPageState extends State<GalleryPage> {
  List<Uint8List> _images = [];

  @override
  void initState() {
    super.initState();
    _loadImages();
  }

  Future<void> _loadImages() async {
    final entries = await JournalStorage.getEntries();
    final imgs = entries
        .where((e) => e['image'] != null)
        .map((e) => base64Decode(e['image']))
        .toList();
    setState(() {
      _images = imgs;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purple[50],
      appBar: AppBar(
        backgroundColor: Colors.purple[300],
        title: const Text('Galeri Jurnal'),
        centerTitle: true,
      ),
      body: _images.isEmpty
          ? const Center(child: Text('Belum ada gambar disimpan.'))
          : GridView.builder(
              padding: const EdgeInsets.all(10),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: _images.length,
              itemBuilder: (context, index) {
                return ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.memory(
                    _images[index],
                    fit: BoxFit.cover,
                  ),
                );
              },
            ),
    );
  }
}
