import 'package:flutter/material.dart';
import 'timetable_page.dart';

class SuggestionPage extends StatelessWidget {
  const SuggestionPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Top 3 skills with themed activities in Malay
    final List<Map<String, dynamic>> sections = [
      {
        'title': 'KEMAHIRAN RUANG ATAU SPASIAL',
        'description': 'kemahiran mengenal ruang, arah dan imaginasi ruang.',
        'icon': Icons.architecture,
        'color': const Color(0xFFFFE7D1),
        'textColor': const Color(0xFF8B4513),
        'suggestions': [
          {
            'title': 'Bina Model 3D',
            'description': 'Gunakan blok binaan untuk mencipta struktur 3D dan memahami ruang',
            'duration': '45 min',
          },
          {
            'title': 'Puzzle Ruang',
            'description': 'Selesaikan puzzle yang memerlukan kemahiran ruang dan orientasi',
            'duration': '30 min',
          },
          {
            'title': 'Eksperimen Fizikal',
            'description': 'Buat eksperimen dengan objek fizikal untuk memahami konsep ruang',
            'duration': '40 min',
          },
          {
            'title': 'Lukisan Teknikal',
            'description': 'Lukis pelan dan diagram untuk meningkatkan kemahiran visualisasi',
            'duration': '25 min',
          },
        ],
      },
      {
        'title': 'KEMAHIRAN VISUAL',
        'description': 'keupayaan menggambarkan sesuatu dengan pelbagai media.',
        'icon': Icons.palette,
        'color': const Color(0xFFFFD0CC),
        'textColor': const Color(0xFF8B0000),
        'suggestions': [
          {
            'title': 'Projek Seni Visual',
            'description': 'Cipta karya seni menggunakan pelbagai media dan teknik',
            'duration': '60 min',
          },
          {
            'title': 'Peta Minda Berwarna',
            'description': 'Gunakan warna dan gambar untuk mengatur maklumat secara visual',
            'duration': '30 min',
          },
          {
            'title': 'Fotografi Kreatif',
            'description': 'Ambil gambar untuk memahami komposisi dan estetika visual',
            'duration': '45 min',
          },
          {
            'title': 'Reka Bentuk Grafik',
            'description': 'Cipta poster dan infografik untuk menyampaikan maklumat',
            'duration': '50 min',
          },
        ],
      },
      {
        'title': 'KEMAHIRAN LISAN',
        'description': 'kemahiran berkomunikasi secara lisan menggunakan perbendaharaan kata yang betul.',
        'icon': Icons.record_voice_over,
        'color': const Color(0xFFDCFFF8),
        'textColor': const Color(0xFF2D5A4A),
        'suggestions': [
          {
            'title': 'Persembahan Drama',
            'description': 'Sertai aktiviti drama untuk meningkatkan kemahiran komunikasi',
            'duration': '60 min',
          },
          {
            'title': 'Debat dan Perbincangan',
            'description': 'Sertai sesi debat untuk mengasah kemahiran berhujah',
            'duration': '45 min',
          },
          {
            'title': 'Podcast dan Rakaman',
            'description': 'Cipta kandungan audio untuk meningkatkan kemahiran lisan',
            'duration': '40 min',
          },
          {
            'title': 'Cerita dan Naratif',
            'description': 'Kongsi cerita dan pengalaman untuk mengembangkan perbendaharaan kata',
            'duration': '35 min',
          },
        ],
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cadangan Aktiviti'),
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
                'Aktiviti Pembelajaran Peribadi',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              
              const SizedBox(height: 8),
              
              Text(
                'Berdasarkan kekuatan pembelajaran anda, berikut adalah aktiviti yang disesuaikan:',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Sections List
              ...sections.map((section) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 24.0),
                  child: Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            section['color'].withOpacity(0.1),
                            section['color'].withOpacity(0.05),
                          ],
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Section header
                            Row(
                              children: [
                                Container(
                                  width: 48,
                                  height: 48,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: section['color'],
                                    boxShadow: [
                                      BoxShadow(
                                        color: section['color'].withOpacity(0.3),
                                        blurRadius: 8,
                                        offset: const Offset(0, 4),
                                      ),
                                    ],
                                  ),
                                  child: Icon(
                                    section['icon'],
                                    color: section['textColor'],
                                    size: 24,
                                  ),
                                ),
                                
                                const SizedBox(width: 16),
                                
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        section['title'],
                                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                          fontWeight: FontWeight.w600,
                                          color: section['textColor'],
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        section['description'],
                                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                          color: section['textColor'].withOpacity(0.8),
                                          fontStyle: FontStyle.italic,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            
                            const SizedBox(height: 20),
                            
                            // Suggestions cards
                            ...section['suggestions'].map<Widget>((suggestion) {
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 12.0),
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Theme.of(context).colorScheme.surface,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: section['color'].withOpacity(0.3),
                                      width: 1,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: section['color'].withOpacity(0.1),
                                        blurRadius: 4,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(16.0),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Expanded(
                                              child: Text(
                                                suggestion['title'],
                                                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                                  fontWeight: FontWeight.w600,
                                                  color: section['textColor'],
                                                ),
                                              ),
                                            ),
                                            Container(
                                              padding: const EdgeInsets.symmetric(
                                                horizontal: 8,
                                                vertical: 4,
                                              ),
                                              decoration: BoxDecoration(
                                                color: section['color'],
                                                borderRadius: BorderRadius.circular(8),
                                              ),
                                              child: Text(
                                                suggestion['duration'],
                                                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                                  color: section['textColor'],
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        
                                        const SizedBox(height: 8),
                                        
                                        Text(
                                          suggestion['description'],
                                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                            color: Theme.of(context).colorScheme.onSurfaceVariant,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
              
              const SizedBox(height: 24),
              
              // Action buttons
              Column(
                children: [
                  // View Timetable button
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () {
                        Navigator.pushNamed(context, '/timetable');
                      },
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(double.infinity, 56),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: Text(
                        'Lihat Jadual',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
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
                            'Kembali ke Keputusan',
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
                                content: Text('Aktiviti telah disimpan ke dalam pelan pembelajaran anda!'),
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
                            'Simpan Aktiviti',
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
