import 'package:flutter/material.dart';
import 'questionnaire_page.dart';

class InformationPage extends StatefulWidget {
  const InformationPage({super.key});

  @override
  State<InformationPage> createState() => _InformationPageState();
}

class _InformationPageState extends State<InformationPage> {
  bool isEnglish = true; // true for English, false for Malay

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isEnglish ? 'Information' : 'Maklumat'),
        backgroundColor: Theme.of(context).colorScheme.surface,
        foregroundColor: Theme.of(context).colorScheme.onSurface,
        elevation: 0,
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                isEnglish = true;
              });
            },
            child: Text(
              'EN',
              style: TextStyle(
                fontWeight: isEnglish ? FontWeight.bold : FontWeight.normal,
                color: isEnglish 
                  ? Theme.of(context).colorScheme.primary 
                  : Theme.of(context).colorScheme.onSurfaceVariant,
                fontSize: 16,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                isEnglish = false;
              });
            },
            child: Text(
              'MY',
              style: TextStyle(
                fontWeight: !isEnglish ? FontWeight.bold : FontWeight.normal,
                color: !isEnglish 
                  ? Theme.of(context).colorScheme.primary 
                  : Theme.of(context).colorScheme.onSurfaceVariant,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title
              Text(
                isEnglish ? 'Welcome & Hi!!' : 'Selamat Datang!!',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              
              const SizedBox(height: 32),
              
              // Content
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Section 1
                      _buildSection(
                        context,
                        isEnglish ? '1. What is this application?' : '1. Apakah aplikasi ini?',
                        isEnglish 
                          ? 'This app helps you discover your children strengths in learning using 8 different skill areas. It\'s not a test but just a fun exploration!'
                          : 'Aplikasi ini membantu anda menemui kekuatan anak anda dalam pembelajaran menggunakan 8 bidang kemahiran yang berbeza. Ia bukan ujian namun hanya penerokaan yang menyeronokkan!',
                        Icons.psychology_outlined,
                      ),
                      
                      const SizedBox(height: 24),
                      
                      // Section 2
                      _buildSection(
                        context,
                        isEnglish ? '2. What will happen?' : '2. Apa yang akan berlaku?',
                        isEnglish 
                          ? '• You\'ll answer some easy questions\n• We\'ll show you a spiderweb chart\n• Then give learning tips and a schedule'
                          : '• Anda akan menjawab beberapa soalan mudah\n• Kami akan menunjukkan kepada anda keputusan carta\n• Kemudian berikan cadangan pembelajaran dan jadual',
                        Icons.timeline_outlined,
                      ),
                      
                      const SizedBox(height: 24),
                      
                      // Section 3
                      _buildSection(
                        context,
                        isEnglish ? '3. Who is this for?' : '3. Ini untuk siapa?',
                        isEnglish 
                          ? '• Parents and teachers who support them\n• Children aged to 9–17'
                          : '• Ibu bapa dan guru yang menjaga mereka\n• Kanak-kanak berumur 9–17 tahun',
                        Icons.people_outline,
                      ),
                      
                      const SizedBox(height: 24),
                      
                      // Privacy notice
                      Card(
                        color: Theme.of(context).colorScheme.surfaceVariant,
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Row(
                            children: [
                              Icon(
                                Icons.security_outlined,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  isEnglish 
                                    ? 'Your answers are private and safe.'
                                    : 'Jawapan yang diisi adalah sulit dan dijamin selamat.',
                                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Continue Button
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/questionnaire');
                  },
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(double.infinity, 56),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Text(
                    isEnglish ? 'CONTINUE' : 'TERUSKAN',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSection(BuildContext context, String title, String content, IconData icon) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  icon,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 16),
            
            Text(
              content,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}
