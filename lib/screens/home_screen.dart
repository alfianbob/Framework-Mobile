// home_screen.dart
// Halaman utama berisi daftar catatan.
import 'package:flutter/material.dart';
import 'add_note_screen.dart';

// StatefulWidget: isinya berubah (daftar catatan bertambah/berkurang).
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Data sementara disimpan di List, tidak pakai database.
  final List<Map<String, String>> _notes = [];

  // Membuka halaman tambah catatan dan menerima hasilnya (Navigator push + pop).
  void _openAddNote() async {
    final hasil = await Navigator.push<Map<String, String>>(
      context,
      MaterialPageRoute(builder: (_) => const AddNoteScreen()),
    );
    if (hasil != null) {
      // setState memperbarui UI setelah data baru masuk.
      setState(() {
        _notes.add(hasil);
      });
    }
  }

  // Menghapus catatan berdasarkan index.
  void _hapusCatatan(int index) {
    setState(() {
      _notes.removeAt(index);
    });
  }

  // Widget satu item catatan (dipakai di portrait & landscape).
  Widget _buildNoteItem(int index) {
    final note = _notes[index];
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  note['judul'] ?? '',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  note['isi'] ?? '',
                  style: const TextStyle(color: Colors.black),
                ),
              ],
            ),
          ),
          // IconButton untuk hapus.
          IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: () => _hapusCatatan(index),
          ),
        ],
      ),
    );
  }

  // Daftar catatan atau pesan kosong.
  Widget _buildNoteList() {
    if (_notes.isEmpty) {
      return const Center(
        child: Text(
          'Belum ada catatan',
          style: TextStyle(color: Colors.black54),
        ),
      );
    }
    return ListView.builder(
      itemCount: _notes.length,
      itemBuilder: (_, i) => _buildNoteItem(i),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Simple Daily Notes'),
      ),
      // OrientationBuilder: layout menyesuaikan portrait/landscape.
      body: OrientationBuilder(
        builder: (context, orientation) {
          final isPortrait = orientation == Orientation.portrait;

          // Blok gambar + judul.
          final header = Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Image.asset: gambar lokal dari folder assets.
                Image.asset(
                  'assets/notes.png',
                  width: isPortrait ? 120 : 100,
                  height: isPortrait ? 120 : 100,
                ),
                const SizedBox(height: 8),
                const Text(
                  'My Notes',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          );

          // Blok daftar catatan + tombol tambah.
          final content = Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Expanded(child: _buildNoteList()),
                const SizedBox(height: 8),
                // ElevatedButton untuk tambah catatan.
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _openAddNote,
                    icon: const Icon(Icons.add),
                    label: const Text('Tambah Catatan'),
                  ),
                ),
              ],
            ),
          );

          // Portrait: Column (atas-bawah). Landscape: Row (kiri-kanan).
          if (isPortrait) {
            return Column(
              children: [
                header,
                Expanded(child: content),
              ],
            );
          }
          return Row(
            children: [
              Expanded(flex: 2, child: header),
              Expanded(flex: 3, child: content),
            ],
          );
        },
      ),
    );
  }
}
