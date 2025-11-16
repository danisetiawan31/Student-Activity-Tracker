// Halaman Utama - Student Activity Tracker
// Menampilkan daftar aktivitas dengan fitur pencarian dan navigasi

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'model/activity_model.dart';
import 'add_activity_page.dart';
import 'activity_detail_page.dart';

class HomePage extends StatefulWidget {
  final bool isDarkMode;
  final Function(bool) onThemeToggle;

  const HomePage({
    super.key,
    required this.isDarkMode,
    required this.onThemeToggle,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Activity> _activities = [];
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _loadActivities();
  }

  // Load data dari SharedPreferences (bonus point)
  Future<void> _loadActivities() async {
    final prefs = await SharedPreferences.getInstance();
    final String? activitiesJson = prefs.getString('activities');

    if (activitiesJson != null) {
      final List<dynamic> decoded = json.decode(activitiesJson);
      setState(() {
        _activities = decoded.map((item) => Activity.fromJson(item)).toList();
      });
    }
  }

  // Simpan data ke SharedPreferences (bonus point)
  Future<void> _saveActivities() async {
    final prefs = await SharedPreferences.getInstance();
    final String encoded = json.encode(
      _activities.map((activity) => activity.toJson()).toList(),
    );
    await prefs.setString('activities', encoded);
  }

  // Navigate ke halaman tambah aktivitas
  Future<void> _navigateToAddActivity() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AddActivityPage(),
      ),
    );

    // Jika ada data baru, tambahkan ke list
    if (result != null && result is Activity) {
      setState(() {
        _activities.add(result);
      });
      await _saveActivities();

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('✅ Aktivitas berhasil ditambahkan!'),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
            duration: const Duration(seconds: 2),
          ),
        );
      }
    }
  }

  // Navigate ke halaman detail
  Future<void> _navigateToDetail(Activity activity) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ActivityDetailPage(activity: activity),
      ),
    );

    // Jika aktivitas dihapus
    if (result == 'deleted') {
      setState(() {
        _activities.removeWhere((item) => item.id == activity.id);
      });
      await _saveActivities();

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('🗑️ Aktivitas berhasil dihapus!'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  // Fungsi pencarian (bonus point)
  void _showSearchDelegate() {
    showSearch(
      context: context,
      delegate: ActivitySearchDelegate(_activities, _navigateToDetail),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Student Activity Tracker',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          // Tombol search (bonus point)
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: _showSearchDelegate,
            tooltip: 'Cari Aktivitas',
          ),
          // Dark mode toggle (bonus point)
          IconButton(
            icon: Icon(
              widget.isDarkMode ? Icons.light_mode : Icons.dark_mode,
            ),
            onPressed: () => widget.onThemeToggle(!widget.isDarkMode),
            tooltip: widget.isDarkMode ? 'Mode Terang' : 'Mode Gelap',
          ),
        ],
      ),

      // FIX: Gunakan switch untuk handle 3 kondisi (Home, Add, Profile)
      body: _getSelectedPage(),

      // Bottom Navigation Bar (bonus point)
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
          // Jika tap Add, langsung navigate
          if (index == 1) {
            _navigateToAddActivity().then((_) {
              // Kembali ke Home setelah add
              setState(() {
                _currentIndex = 0;
              });
            });
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle),
            label: 'Add',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),

      // Floating Action Button untuk tab Home
      floatingActionButton: _currentIndex == 0
          ? FloatingActionButton.extended(
              onPressed: _navigateToAddActivity,
              icon: const Icon(Icons.add),
              label: const Text('Tambah Aktivitas'),
            )
          : null,
    );
  }

  // FIX: Method baru untuk menentukan halaman berdasarkan index
  Widget _getSelectedPage() {
    switch (_currentIndex) {
      case 0:
        return _buildHomeTab();
      case 1:
        return _buildHomeTab(); // Sementara tampilkan Home, karena Add akan di-navigate
      case 2:
        return _buildProfileTab();
      default:
        return _buildHomeTab();
    }
  }

  // Tab Home - Daftar Aktivitas
  Widget _buildHomeTab() {
    if (_activities.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.event_note,
              size: 100,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 20),
            Text(
              'Belum ada aktivitas',
              style: TextStyle(
                fontSize: 20,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Tekan tombol + untuk menambahkan',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[500],
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      children: [
        // Summary Statistics
        Container(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              _buildStatCard(
                'Total',
                _activities.length.toString(),
                Icons.list_alt,
                Colors.blue,
              ),
              const SizedBox(width: 12),
              _buildStatCard(
                'Selesai',
                _activities.where((a) => a.isCompleted).length.toString(),
                Icons.check_circle,
                Colors.green,
              ),
              const SizedBox(width: 12),
              _buildStatCard(
                'Belum',
                _activities.where((a) => !a.isCompleted).length.toString(),
                Icons.pending,
                Colors.orange,
              ),
            ],
          ),
        ),

        // List Aktivitas
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            itemCount: _activities.length,
            itemBuilder: (context, index) {
              final activity = _activities[index];
              return _buildActivityCard(activity);
            },
          ),
        ),
      ],
    );
  }

  // Widget Stat Card
  Widget _buildStatCard(
      String label, String value, IconData icon, Color color) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Icon(icon, color: color, size: 32),
              const SizedBox(height: 8),
              Text(
                value,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget Activity Card
  Widget _buildActivityCard(Activity activity) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () => _navigateToDetail(activity),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Icon berdasarkan kategori
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: _getCategoryColor(activity.category).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  _getCategoryIcon(activity.category),
                  color: _getCategoryColor(activity.category),
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),

              // Info Aktivitas
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      activity.name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      activity.category,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(
                          Icons.access_time,
                          size: 16,
                          color: Colors.grey[600],
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${activity.duration.toStringAsFixed(1)} jam',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Status Badge
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: activity.isCompleted
                      ? Colors.green.withOpacity(0.1)
                      : Colors.orange.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  activity.isCompleted ? 'Selesai' : 'Belum',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: activity.isCompleted ? Colors.green : Colors.orange,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Tab Profile
  Widget _buildProfileTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const SizedBox(height: 20),

          // Avatar
          CircleAvatar(
            radius: 60,
            backgroundColor: Theme.of(context).colorScheme.primaryContainer,
            child: Icon(
              Icons.person,
              size: 60,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),

          const SizedBox(height: 20),

          // Nama & NIM (Ganti dengan data Anda)
          const Text(
            'Cerry Noviyanti',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'NIM: [NIM Cerry]',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[600],
            ),
          ),

          const SizedBox(height: 30),

          // Statistics Cards
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  _buildProfileStat('Total Aktivitas', _activities.length),
                  const Divider(height: 24),
                  _buildProfileStat(
                    'Aktivitas Selesai',
                    _activities.where((a) => a.isCompleted).length,
                  ),
                  const Divider(height: 24),
                  _buildProfileStat(
                    'Total Jam Belajar',
                    _activities
                        .fold<double>(0, (sum, item) => sum + item.duration)
                        .toInt(),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Info Aplikasi
          Card(
            child: ListTile(
              leading: const Icon(Icons.info_outline),
              title: const Text('Tentang Aplikasi'),
              subtitle: const Text('Student Activity Tracker v1.0.0'),
              onTap: () {
                showAboutDialog(
                  context: context,
                  applicationName: 'Student Activity Tracker',
                  applicationVersion: '1.0.0',
                  applicationIcon: const Icon(Icons.event_note, size: 48),
                  children: const [
                    Text(
                      'Aplikasi untuk mencatat dan mengelola aktivitas mahasiswa harian.',
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileStat(String label, int value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 16),
        ),
        Text(
          value.toString(),
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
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

// Search Delegate untuk pencarian aktivitas (bonus point)
class ActivitySearchDelegate extends SearchDelegate<Activity?> {
  final List<Activity> activities;
  final Function(Activity) onActivityTap;

  ActivitySearchDelegate(this.activities, this.onActivityTap);

  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () {
          query = '';
        },
      ),
    ];
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () {
        close(context, null);
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return _buildSearchResults();
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return _buildSearchResults();
  }

  Widget _buildSearchResults() {
    final results = activities.where((activity) {
      return activity.name.toLowerCase().contains(query.toLowerCase()) ||
          activity.category.toLowerCase().contains(query.toLowerCase());
    }).toList();

    if (results.isEmpty) {
      return const Center(
        child: Text('Tidak ada hasil pencarian'),
      );
    }

    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (context, index) {
        final activity = results[index];
        return ListTile(
          leading: Icon(_getCategoryIcon(activity.category)),
          title: Text(activity.name),
          subtitle: Text('${activity.category} • ${activity.duration} jam'),
          trailing: Icon(
            activity.isCompleted ? Icons.check_circle : Icons.pending,
            color: activity.isCompleted ? Colors.green : Colors.orange,
          ),
          onTap: () {
            close(context, activity);
            onActivityTap(activity);
          },
        );
      },
    );
  }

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
}
