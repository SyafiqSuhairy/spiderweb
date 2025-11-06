import 'package:flutter/material.dart';
import 'loading_page.dart';

class QuestionnairePage extends StatefulWidget {
  const QuestionnairePage({super.key});

  @override
  State<QuestionnairePage> createState() => _QuestionnairePageState();
}

class _QuestionnairePageState extends State<QuestionnairePage> {
  // PageController for navigating between 8 skill category pages
  late PageController _pageController;
  
  // Temporary storage for answers (40 total: 8 skills × 5 questions each)
  List<int?> answers = [];
  
  // Skill categories with descriptions and theme colors
  final List<Map<String, dynamic>> skillCategories = [
    {
      'title': 'KEMAHIRAN LISAN',
      'description': 'kemahiran berkomunikasi secara lisan menggunakan perbendaharaan kata yang betul.',
      'color': const Color(0xFFDCFFF8),
      'textColor': const Color(0xFF2D5A4A),
      'questions': [
        'Suka menyertai drama atau persembahan.',
        'Selesa bercakap di hadapan ramai.',
        'Guna banyak perkataan baharu.',
        'Mengulangi dialog dari kartun atau filem.',
        'Cerita semula peristiwa seperti siaran radio.',
      ]
    },
    {
      'title': 'KEMAHIRAN SOSIAL',
      'description': 'keupayaan bergaul dan berinteraksi dengan orang lain.',
      'color': const Color(0xFFF6DFFF),
      'textColor': const Color(0xFF6B2C7A),
      'questions': [
        'Cepat faham emosi orang lain.',
        'Mudah berbual dengan sesiapa.',
        'Kenal siapa yang paling popular.',
        'Suka cerita kompleks.',
        'Suka kenal orang baru.',
      ]
    },
    {
      'title': 'KEMAHIRAN NARATIF',
      'description': 'keupayaan menerangkan perincian situasi atau peristiwa.',
      'color': const Color(0xFFDCF1FF),
      'textColor': const Color(0xFF1E4A6B),
      'questions': [
        'Suka bercerita atau menulis cerita.',
        'Ingat siapa kata apa dan bila.',
        'Minat biografi dan sejarah.',
        'Ingat pelajaran sebagai sebuah cerita.',
        'Nampak corak dan buat ramalan.',
      ]
    },
    {
      'title': 'KEMAHIRAN RUANG ATAU SPASIAL',
      'description': 'kemahiran mengenal ruang, arah dan imaginasi ruang.',
      'color': const Color(0xFFFFE7D1),
      'textColor': const Color(0xFF8B4513),
      'questions': [
        'Suka buka dan pasang semula objek.',
        'Buat eksperimen dengan objek fizikal.',
        'Suka main model dan miniatur.',
        'Minat alat dan mesin.',
        'Boleh bayang objek 3D dalam fikiran.',
      ]
    },
    {
      'title': 'KEMAHIRAN KINESTETIK',
      'description': 'keupayaan menggerakkan anggota badan atau objek.',
      'color': const Color(0xFFC0FFDB),
      'textColor': const Color(0xFF1B5E20),
      'questions': [
        'Cepat belajar pergerakan sukan/tarian.',
        'Perlu bergerak untuk belajar.',
        'Berlatih tarian/sukan di rumah.',
        'Tidak suka duduk diam lama-lama.',
        'Suka eksperimen dan lawatan ke sana-sini.',
      ]
    },
    {
      'title': 'KEMAHIRAN VISUAL',
      'description': 'keupayaan menggambarkan sesuatu dengan pelbagai media.',
      'color': const Color(0xFFFFD0CC),
      'textColor': const Color(0xFF8B0000),
      'questions': [
        'Pandai melukis dan mewarna.',
        'Suka hobi seni visual.',
        'Guna gambar untuk faham konsep.',
        'Cepat selesai teka-teki visual.',
        'Gaya berpakaian unik dan bermakna.',
      ]
    },
    {
      'title': 'KEMAHIRAN MATEMATIK DAN SAINTIFIK',
      'description': 'kemahiran logik dan penaakulan.',
      'color': const Color(0xFFFFF2D3),
      'textColor': const Color(0xFFB8860B),
      'questions': [
        'Suka permainan logik.',
        'Pandai terangkan konsep matematik.',
        'Minat muzium dan eksperimen.',
        'Minat alam semula jadi.',
        'Suka kelas sains dan matematik.',
      ]
    },
    {
      'title': 'KEMAHIRAN MUZIK',
      'description': 'keupayaan menyanyi, menggunakan alat muzik serta peka bunyi dan ritma.',
      'color': const Color(0xFFD7E3EF),
      'textColor': const Color(0xFF2F4F4F),
      'questions': [
        'Suka menyanyi atau bermain muzik.',
        'Minat DJ dan pemuzik.',
        'Suka buat persembahan kepada rakan.',
        'Guna bunyi untuk belajar.',
        'Sentiasa perasan bunyi dan irama sekeliling.',
      ]
    },
  ];
  
  // Likert scale options in Malay
  final List<String> scaleOptions = [
    "Sangat Tidak Setuju",
    "Tidak Setuju", 
    "Neutral",
    "Setuju",
    "Sangat Setuju",
  ];

  @override
  void initState() {
    super.initState();
    // Initialize answers list with null values for all 40 questions (8 skills × 5 questions)
    answers = List.filled(40, null);
    // Initialize PageController
    _pageController = PageController(initialPage: 0);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  // Helper function to check if all 5 questions on a page are answered
  bool _areAll5Answered(int pageIndex) {
    final startIndex = pageIndex * 5;
    final endIndex = startIndex + 5;
    for (int i = startIndex; i < endIndex; i++) {
      if (answers[i] == null) {
        return false;
      }
    }
    return true;
  }

  // Helper function to check if all 40 answers are filled
  bool _areAllAnswersFilled() {
    return answers.every((answer) => answer != null);
  }

  // Build a single question row with horizontal ToggleButtons
  Widget _buildQuestionRow(String questionText, int globalIndex, Map<String, dynamic> skillCategory) {
    final skillColor = skillCategory['color'];
    final skillTextColor = skillCategory['textColor'];

    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Question text
          Text(
            questionText,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          
          const SizedBox(height: 12),
          
          // Horizontal ToggleButtons for 5-point scale
          ToggleButtons(
            isSelected: List.generate(5, (i) => answers[globalIndex] == i + 1),
            onPressed: (int index) {
              setState(() {
                answers[globalIndex] = index + 1; // Save the score (1-5)
              });
            },
            constraints: const BoxConstraints(
              minWidth: 60.0,
              minHeight: 40.0,
            ),
            borderRadius: BorderRadius.circular(8),
            selectedColor: skillTextColor,
            fillColor: skillColor.withOpacity(0.3),
            color: Theme.of(context).colorScheme.onSurfaceVariant,
            borderColor: skillTextColor.withOpacity(0.3),
            selectedBorderColor: skillTextColor,
            children: List.generate(5, (i) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Text(
                  '${i + 1}',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: answers[globalIndex] == i + 1 ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              );
            }),
          ),
          
          const SizedBox(height: 6),
          
          // Labels row: "Sangat Tidak Setuju" on left, "Sangat Setuju" on right
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Sangat Tidak Setuju',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                  fontSize: 11,
                ),
              ),
              Text(
                'Sangat Setuju',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Build a single skill category page
  Widget _buildSkillCategoryPage(int pageIndex) {
    final skillCategory = skillCategories[pageIndex];
    final skillColor = skillCategory['color'];
    final skillTextColor = skillCategory['textColor'];
    final questions = skillCategory['questions'] as List<String>;

    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Skill category header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: skillColor,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: skillColor.withOpacity(0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  skillCategory['title'],
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: skillTextColor,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  skillCategory['description'],
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: skillTextColor.withOpacity(0.8),
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 20),
          
          // Progress indicator
          Row(
            children: [
              Text(
                'Bahagian ${pageIndex + 1} daripada 8',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const Spacer(),
              Text(
                '${((pageIndex + 1) / 8 * 100).round()}%',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: skillTextColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 8),
          
          // Progress bar
          LinearProgressIndicator(
            value: (pageIndex + 1) / 8,
            backgroundColor: Theme.of(context).colorScheme.surfaceVariant,
            valueColor: AlwaysStoppedAnimation<Color>(skillTextColor),
          ),
          
          const SizedBox(height: 20),
          
          // All 5 questions for this skill category (compact horizontal layout)
          Expanded(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: questions.length,
              itemBuilder: (context, questionIndex) {
                final globalIndex = (pageIndex * 5) + questionIndex;
                final questionText = '${questionIndex + 1}. ${questions[questionIndex]}';
                return _buildQuestionRow(questionText, globalIndex, skillCategory);
              },
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Navigation buttons
          Row(
            children: [
              // Previous button
              Expanded(
                child: OutlinedButton(
                  onPressed: pageIndex > 0 ? () {
                    _pageController.previousPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  } : null,
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(0, 56),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Text(
                    'Sebelum',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              
              const SizedBox(width: 16),
              
              // Next/Finish button
              Expanded(
                child: FilledButton(
                  onPressed: _areAll5Answered(pageIndex) ? () {
                    if (pageIndex < 7) {
                      // Not last page - go to next
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    } else {
                      // Last page - check if all answers filled and navigate
                      if (_areAllAnswersFilled()) {
                        // Convert List<int?> to Map<int, int> (questionIndex -> answerValue)
                        final Map<int, int> userAnswers = {};
                        for (int i = 0; i < answers.length; i++) {
                          if (answers[i] != null) {
                            userAnswers[i] = answers[i]!;
                          }
                        }
                        Navigator.pushReplacementNamed(
                          context,
                          '/loading',
                          arguments: {'userAnswers': userAnswers},
                        );
                      }
                    }
                  } : null,
                  style: FilledButton.styleFrom(
                    backgroundColor: skillTextColor,
                    foregroundColor: skillColor,
                    minimumSize: const Size(0, 56),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Text(
                    pageIndex < 7 ? 'Seterusnya' : 'Selesai',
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
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Soal Selidik Kemahiran'),
        backgroundColor: Theme.of(context).colorScheme.surface,
        foregroundColor: Theme.of(context).colorScheme.onSurface,
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Theme.of(context).colorScheme.primary.withOpacity(0.05),
              Theme.of(context).colorScheme.surface,
            ],
          ),
        ),
        child: SafeArea(
          child: PageView.builder(
            controller: _pageController,
            physics: const NeverScrollableScrollPhysics(), // Disable swipe, use buttons only
            itemCount: 8, // One page per skill category
            itemBuilder: (context, pageIndex) {
              return _buildSkillCategoryPage(pageIndex);
            },
          ),
        ),
      ),
    );
  }
}
