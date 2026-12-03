// add_note_screen.dart
// Halaman untuk menambah catatan baru.
import 'package:flutter/material.dart';

// StatefulWidget: isi field dan pesan validasi dapat berubah.
class AddNoteScreen extends StatefulWidget {
  const AddNoteScreen({super.key});

  @override
  State<AddNoteScreen> createState() => _AddNoteScreenState();
}

class _AddNoteScreenState extends State<AddNoteScreen> {
  // Controller untuk TextField judul dan isi.
  final TextEditingController _judulCtrl = TextEditingController();
  final TextEditingController _isiCtrl = TextEditingController();
  String _pesan = '';

  @override
  void dispose() {
    _judulCtrl.dispose();
    _isiCtrl.dispose();
    super.dispose();
  }

  // Tombol simpan: validasi lalu kembali ke Home dengan membawa data.
  void _simpan() {
    final judul = _judulCtrl.text.trim();
    final isi = _isiCtrl.text.trim();
    if (judul.isEmpty || isi.isEmpty) {
      setState(() {
        _pesan = 'Judul dan isi catatan harus diisi';
      });
      return;
    }
    // Navigator.pop membawa data catatan ke halaman sebelumnya.
    Navigator.pop(context, {'judul': judul, 'isi': isi});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // IconButton bawaan AppBar untuk kembali (Navigator.pop).
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Tambah Catatan'),
      ),
      // OrientationBuilder agar form tetap nyaman saat landscape.
      body: OrientationBuilder(
        builder: (context, orientation) {
          return Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // TextField judul.
                TextField(
                  controller: _judulCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Judul',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                // TextField isi (multi line di portrait, 1 baris di landscape agar tombol terlihat).
                TextField(
                  controller: _isiCtrl,
                  maxLines:
                      orientation == Orientation.portrait ? 6 : 3,
                  decoration: const InputDecoration(
                    labelText: 'Isi catatan',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                // Pesan validasi sederhana.
                if (_pesan.isNotEmpty)
                  Row(
                    children: [
                      const Icon(Icons.error_outline,
                          color: Colors.red, size: 18),
                      const SizedBox(width: 6),
                      Text(
                        _pesan,
                        style: const TextStyle(color: Colors.red),
                      ),
                    ],
                  ),
                const SizedBox(height: 12),
                // ElevatedButton Simpan.
                ElevatedButton(
                  onPressed: _simpan,
                  child: const Text('Simpan'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
