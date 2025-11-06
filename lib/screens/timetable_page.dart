import 'package:flutter/material.dart';

class TimetablePage extends StatelessWidget {
  const TimetablePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Weekly timetable in Malay (Monday to Sunday)
    final List<Map<String, dynamic>> weeklySchedule = [
      {
        'day': 'Isnin',
        'dayShort': 'SEN',
        'activities': [
          {'time': '09:00', 'activity': 'Bina Model 3D - Kemahiran Ruang', 'type': 'Spatial'},
          {'time': '14:00', 'activity': 'Projek Seni Visual - Kemahiran Visual', 'type': 'Visual'},
          {'time': '16:30', 'activity': 'Persembahan Drama - Kemahiran Lisan', 'type': 'Lisan'},
        ],
      },
      {
        'day': 'Selasa',
        'dayShort': 'SEL',
        'activities': [
          {'time': '10:00', 'activity': 'Puzzle Ruang - Kemahiran Spasial', 'type': 'Spatial'},
          {'time': '15:00', 'activity': 'Peta Minda Berwarna - Kemahiran Visual', 'type': 'Visual'},
        ],
      },
      {
        'day': 'Rabu',
        'dayShort': 'RAB',
        'activities': [
          {'time': '09:30', 'activity': 'Eksperimen Fizikal - Kemahiran Spasial', 'type': 'Spatial'},
          {'time': '16:00', 'activity': 'Debat dan Perbincangan - Kemahiran Lisan', 'type': 'Lisan'},
        ],
      },
      {
        'day': 'Khamis',
        'dayShort': 'KHA',
        'activities': [
          {'time': '11:00', 'activity': 'Fotografi Kreatif - Kemahiran Visual', 'type': 'Visual'},
          {'time': '14:30', 'activity': 'Lukisan Teknikal - Kemahiran Spasial', 'type': 'Spatial'},
        ],
      },
      {
        'day': 'Jumaat',
        'dayShort': 'JUM',
        'activities': [
          {'time': '10:30', 'activity': 'Podcast dan Rakaman - Kemahiran Lisan', 'type': 'Lisan'},
          {'time': '15:30', 'activity': 'Reka Bentuk Grafik - Kemahiran Visual', 'type': 'Visual'},
        ],
      },
      {
        'day': 'Sabtu',
        'dayShort': 'SAB',
        'activities': [
          {'time': '10:00', 'activity': 'Aktiviti Kreatif Spasial', 'type': 'Spatial'},
          {'time': '14:00', 'activity': 'Cerita dan Naratif - Kemahiran Lisan', 'type': 'Lisan'},
        ],
      },
      {
        'day': 'Ahad',
        'dayShort': 'AHAD',
        'activities': [
          {'time': '11:00', 'activity': 'Projek Visual Bersepadu', 'type': 'Visual'},
          {'time': '15:00', 'activity': 'Perancangan Mingguan & Refleksi', 'type': 'Review'},
        ],
      },
    ];

    Color getTypeColor(String type) {
      switch (type) {
        case 'Spatial':
          return const Color(0xFF8B4513); // Orange theme
        case 'Visual':
          return const Color(0xFF8B0000); // Red theme
        case 'Lisan':
          return const Color(0xFF2D5A4A); // Green theme
        case 'Review':
          return Colors.orange;
        default:
          return Colors.grey;
      }
    }

    IconData getTypeIcon(String type) {
      switch (type) {
        case 'Spatial':
          return Icons.architecture;
        case 'Visual':
          return Icons.palette;
        case 'Lisan':
          return Icons.record_voice_over;
        case 'Review':
          return Icons.refresh;
        default:
          return Icons.schedule;
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cadangan Jadual'),
        backgroundColor: Theme.of(context).colorScheme.surface,
        foregroundColor: Theme.of(context).colorScheme.onSurface,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title
              Text(
                'Jadual Pembelajaran Mingguan',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              
              const SizedBox(height: 8),
              
              Text(
                'Isnin hingga Ahad - Aktiviti peribadi berdasarkan kekuatan pembelajaran anda',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Weekly Schedule Table
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      // Table Header
                      Container(
                        padding: const EdgeInsets.all(16.0),
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 2,
                              child: Text(
                                'Hari',
                                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 3,
                              child: Text(
                                'Aktiviti',
                                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      
                      const SizedBox(height: 16),
                      
                      // Table Rows
                      ...weeklySchedule.map((daySchedule) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12.0),
                          child: Container(
                            padding: const EdgeInsets.all(16.0),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              children: [
                                // Day header
                                Row(
                                  children: [
                                    Expanded(
                                      flex: 2,
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            daySchedule['day'],
                                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                              fontWeight: FontWeight.bold,
                                              color: Theme.of(context).colorScheme.onSurface,
                                            ),
                                          ),
                                          Text(
                                            daySchedule['dayShort'],
                                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                              color: Theme.of(context).colorScheme.onSurfaceVariant,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      flex: 3,
                                      child: Column(
                                        children: daySchedule['activities'].map<Widget>((activity) {
                                          final typeColor = getTypeColor(activity['type']);
                                          final typeIcon = getTypeIcon(activity['type']);
                                          
                                          return Padding(
                                            padding: const EdgeInsets.only(bottom: 8.0),
                                            child: Row(
                                              children: [
                                                // Time badge
                                                Container(
                                                  padding: const EdgeInsets.symmetric(
                                                    horizontal: 8,
                                                    vertical: 4,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    color: typeColor.withOpacity(0.1),
                                                    borderRadius: BorderRadius.circular(6),
                                                  ),
                                                  child: Text(
                                                    activity['time'],
                                                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                                      color: typeColor,
                                                      fontWeight: FontWeight.w600,
                                                    ),
                                                  ),
                                                ),
                                                
                                                const SizedBox(width: 12),
                                                
                                                // Activity type icon
                                                Container(
                                                  width: 24,
                                                  height: 24,
                                                  decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    color: typeColor.withOpacity(0.1),
                                                  ),
                                                  child: Icon(
                                                    typeIcon,
                                                    color: typeColor,
                                                    size: 14,
                                                  ),
                                                ),
                                                
                                                const SizedBox(width: 8),
                                                
                                                // Activity text
                                                Expanded(
                                                  child: Text(
                                                    activity['activity'],
                                                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                                      fontWeight: FontWeight.w500,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          );
                                        }).toList(),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Action buttons
              Column(
                children: [
                  // Download PDF button
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Fungsi muat turun PDF akan datang tidak lama lagi!'),
                            duration: Duration(seconds: 2),
                          ),
                        );
                      },
                      icon: const Icon(Icons.download),
                      label: const Text('Muat Turun PDF'),
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(double.infinity, 56),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Secondary buttons
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          style: OutlinedButton.styleFrom(
                            minimumSize: const Size(0, 56),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: Text(
                            'Kembali ke Aktiviti',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      
                      const SizedBox(width: 16),
                      
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Jadual telah disimpan ke dalam kalendar anda!'),
                                duration: Duration(seconds: 2),
                              ),
                            );
                          },
                          style: OutlinedButton.styleFrom(
                            minimumSize: const Size(0, 56),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: Text(
                            'Simpan Jadual',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
