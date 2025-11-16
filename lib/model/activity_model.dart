/// Model untuk merepresentasikan aktivitas mahasiswa
///
/// Class ini digunakan untuk menyimpan data aktivitas mahasiswa harian
/// dengan berbagai atribut seperti nama, kategori, durasi, status, dan catatan.
///
/// Tanggal: November 2024
///
/// Features:
/// - Konversi ke/dari JSON untuk persistence
/// - Copy with method untuk immutable update
/// - ID unik berdasarkan timestamp

class Activity {
  String id; // ID unik untuk setiap aktivitas
  String name; // Nama aktivitas
  String category; // Kategori: Belajar, Ibadah, Olahraga, Hiburan, Lainnya
  double duration; // Durasi dalam jam (1-8)
  bool isCompleted; // Status: selesai atau belum
  String notes; // Catatan tambahan (optional)
  DateTime createdAt; // Waktu pembuatan

  Activity({
    required this.id,
    required this.name,
    required this.category,
    required this.duration,
    required this.isCompleted,
    this.notes = '',
    required this.createdAt,
  });

  // Convert Activity object to Map for storage
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'duration': duration,
      'isCompleted': isCompleted,
      'notes': notes,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  // Create Activity object from Map
  factory Activity.fromJson(Map<String, dynamic> json) {
    return Activity(
      id: json['id'] as String,
      name: json['name'] as String,
      category: json['category'] as String,
      duration: (json['duration'] as num).toDouble(),
      isCompleted: json['isCompleted'] as bool,
      notes: json['notes'] as String? ?? '',
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  // Copy with method untuk update data
  Activity copyWith({
    String? id,
    String? name,
    String? category,
    double? duration,
    bool? isCompleted,
    String? notes,
    DateTime? createdAt,
  }) {
    return Activity(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      duration: duration ?? this.duration,
      isCompleted: isCompleted ?? this.isCompleted,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
