// Halaman Detail Aktivitas
// Menampilkan informasi lengkap dan opsi hapus aktivitas

import 'package:flutter/material.dart';
import 'model/activity_model.dart';
import 'package:intl/intl.dart';

class ActivityDetailPage extends StatelessWidget {
  final Activity activity;

  const ActivityDetailPage({
    super.key,
    required this.activity,
  });

  // Konfirmasi hapus aktivitas
  void _confirmDelete(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.warning_amber, color: Colors.red),
            SizedBox(width: 8),
            Text('Konfirmasi Hapus'),
          ],
        ),
        content: Text(
          'Apakah Anda yakin ingin menghapus aktivitas "${activity.name}"?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context); // Tutup dialog
              Navigator.pop(context, 'deleted'); // Kembali dengan status deleted
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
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
        title: const Text(
          'Detail Aktivitas',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          // Tombol Hapus
          IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: () => _confirmDelete(context),
            tooltip: 'Hapus Aktivitas',
          ),
        ],
      ),
      
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Card dengan Icon Kategori
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: _getCategoryColor(activity.category).withOpacity(0.1),
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: _getCategoryColor(activity.category).withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      _getCategoryIcon(activity.category),
                      size: 60,
                      color: _getCategoryColor(activity.category),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    activity.name,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: activity.isCompleted
                          ? Colors.green.withOpacity(0.2)
                          : Colors.orange.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: activity.isCompleted ? Colors.green : Colors.orange,
                        width: 2,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          activity.isCompleted ? Icons.check_circle : Icons.pending,
                          size: 20,
                          color: activity.isCompleted ? Colors.green : Colors.orange,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          activity.isCompleted ? 'Sudah Selesai' : 'Belum Selesai',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: activity.isCompleted ? Colors.green : Colors.orange,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),

            // Detail Information
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Informasi Detail',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  // Kategori
                  _buildDetailItem(
                    icon: Icons.category,
                    label: 'Kategori',
                    value: activity.category,
                    color: _getCategoryColor(activity.category),
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Durasi
                  _buildDetailItem(
                    icon: Icons.access_time,
                    label: 'Durasi',
                    value: '${activity.duration.toStringAsFixed(1)} jam',
                    color: Colors.blue,
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Tanggal dibuat
                  _buildDetailItem(
                    icon: Icons.calendar_today,
                    label: 'Tanggal Dibuat',
                    value: DateFormat('dd MMM yyyy, HH:mm')
                        .format(activity.createdAt),
                    color: Colors.purple,
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Status
                  _buildDetailItem(
                    icon: activity.isCompleted ? Icons.check_circle : Icons.pending,
                    label: 'Status',
                    value: activity.isCompleted ? 'Selesai' : 'Belum Selesai',
                    color: activity.isCompleted ? Colors.green : Colors.orange,
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Catatan
                  if (activity.notes.isNotEmpty) ...[
                    const Text(
                      'Catatan',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.note_alt,
                              color: Colors.grey[600],
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                activity.notes,
                                style: const TextStyle(fontSize: 16),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ] else ...[
                    const Text(
                      'Catatan',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            Icon(
                              Icons.info_outline,
                              color: Colors.grey[400],
                            ),
                            const SizedBox(width: 12),
                            Text(
                              'Tidak ada catatan',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[600],
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                  
                  const SizedBox(height: 30),
                  
                  // Tombol Aksi
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(Icons.arrow_back),
                          label: const Text(
                            'Kembali',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () => _confirmDelete(context),
                          icon: const Icon(Icons.delete),
                          label: const Text(
                            'Hapus',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget untuk item detail
  Widget _buildDetailItem({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper: Get category icon
  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'Belajar':
        return Icons.school;
      case 'Ibadah':
        return Icons.mosque;
      case 'Olahraga':
        return Icons.sports_soccer;
      case 'Hiburan':
        return Icons.movie;
      default:
        return Icons.more_horiz;
    }
  }

  // Helper: Get category color
  Color _getCategoryColor(String category) {
    switch (category) {
      case 'Belajar':
        return Colors.blue;
      case 'Ibadah':
        return Colors.green;
      case 'Olahraga':
        return Colors.orange;
      case 'Hiburan':
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }
}
