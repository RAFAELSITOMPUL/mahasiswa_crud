import 'package:flutter/material.dart';
import '../models/mahasiswa.dart';
import '../widgets/mahasiswa_card.dart';
import 'mahasiswa_detail_page.dart';
import 'mahasiswa_form_page.dart';

class MahasiswaListPage extends StatelessWidget {
  final List<Mahasiswa> mahasiswaList;
  final Function(int, Mahasiswa) onUpdate;
  final Function(int) onDelete;

  const MahasiswaListPage({
    Key? key,
    required this.mahasiswaList,
    required this.onUpdate,
    required this.onDelete,
  }) : super(key: key);

  void _showDetail(BuildContext context, Mahasiswa mahasiswa) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MahasiswaDetailPage(mahasiswa: mahasiswa),
      ),
    );
  }

  void _showEditForm(BuildContext context, Mahasiswa mahasiswa, int index) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MahasiswaFormPage(
          mahasiswa: mahasiswa,
          onSave: (mhs) {
            onUpdate(index, mhs);
          },
        ),
      ),
    );
  }

  void _confirmDelete(BuildContext context, Mahasiswa mahasiswa, int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(Icons.warning_rounded, color: Color(0xFFF44336)),
            SizedBox(width: 8),
            Text('Konfirmasi Hapus'),
          ],
        ),
        content: Text('Hapus data ${mahasiswa.nama}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              onDelete(index);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Row(
                    children: [
                      Icon(Icons.check_circle, color: Colors.white),
                      SizedBox(width: 8),
                      Text('Data berhasil dihapus'),
                    ],
                  ),
                  backgroundColor: const Color(0xFF4CAF50),
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  duration: const Duration(seconds: 2),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFF44336),
            ),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Mahasiswa'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: Center(
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${mahasiswaList.length} Data',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: mahasiswaList.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2196F3).withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.school_outlined,
                      size: 80,
                      color: Colors.grey[400],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Belum ada data mahasiswa',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[700],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Tap icon "Tambah" untuk menambah data',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[500],
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: mahasiswaList.length,
              itemBuilder: (context, index) {
                final mahasiswa = mahasiswaList[index];
                return MahasiswaCard(
                  mahasiswa: mahasiswa,
                  onTap: () => _showDetail(context, mahasiswa),
                  onEdit: () => _showEditForm(context, mahasiswa, index),
                  onDelete: () => _confirmDelete(context, mahasiswa, index),
                );
              },
            ),
    );
  }
}
