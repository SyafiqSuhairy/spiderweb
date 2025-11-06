import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import '../assessment_service.dart';
import '../skill_model.dart';

class LoadingPage extends StatefulWidget {
  const LoadingPage({super.key});

  @override
  State<LoadingPage> createState() => _LoadingPageState();
}

class _LoadingPageState extends State<LoadingPage> {
  final AssessmentService _assessmentService = AssessmentService();
  late Map<int, int> _userAnswers;
  // Optional: prepared PNG slideshow (enable later when assets exist)
  // List<String> _allResultPngs = [];
  // String? _currentPng;
  // Future<void> _runSmartPngSlideshow(String finalPng) async {
  //   final random = Random();
  //   // Show 4-5 random PNGs (500ms each), then the final PNG
  //   final int cycles = 4 + random.nextInt(2);
  //   for (int i = 0; i < cycles; i++) {
  //     if (_stoppedForTieBreaker) return;
  //     final candidate = _allResultPngs[random.nextInt(_allResultPngs.length)];
  //     setState(() => _currentPng = candidate);
  //     await Future.delayed(const Duration(milliseconds: 500));
  //   }
  //   if (_stoppedForTieBreaker) return;
  //   setState(() => _currentPng = finalPng);
  // }

  // Icon-based slideshow (temporary until PNGs are ready)
  final List<IconData> _icons = const [
    Icons.auto_graph,
    Icons.radar,
    Icons.hub,
    Icons.assessment,
    Icons.stars,
    Icons.timeline,
    Icons.data_exploration,
    Icons.analytics,
    Icons.blur_circular,
  ];
  IconData? _currentIcon;
  Timer? _slideshowTimer;
  bool _stoppedForTieBreaker = false;

  @override
  void initState() {
    super.initState();
    // Defer to after first frame to safely access ModalRoute.of(context)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _bootstrap();
      }
    });
  }

  Future<void> _bootstrap() async {
    // 1) Receive answers from route arguments
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    _userAnswers = (args != null && args['userAnswers'] is Map<int, int>)
        ? args['userAnswers'] as Map<int, int>
        : <int, int>{};

    // 2) Calculate and rank
    final scores = _assessmentService.calculateScores(_userAnswers);
    final ranked = _assessmentService.rankScores(scores);

    // 3) Check for tie-breaker issue
    final tied = _assessmentService.getTiedTopSkills(ranked);
    
    if (!mounted) return;
    
    if (tied.isNotEmpty) {
      // TIE FOUND! Go to the tie-breaker screen
      _stoppedForTieBreaker = true;
      Navigator.pushReplacementNamed(
        context,
        '/tiebreaker',
        arguments: {
          'tiedSkills': tied,
          'allScores': ranked,
        },
      );
      return;
    }

    // NO TIE. Proceed to results page as normal
    // 4) Determine final PNG (for result page), but in loading we only show icons
    final finalPng = _assessmentService.resultPngForTop3(ranked);

    // If PNGs are ready later, uncomment below two lines and remove icon slideshow
    // _allResultPngs = _assessmentService.allResultPngs();
    // await _runSmartPngSlideshow(finalPng);

    // 5) For now: run a 9-second icon slideshow with 500ms change cadence
    await _runIconSlideshow(duration: const Duration(seconds: 9));

    // 6) Navigate directly to result
    await _proceedToResults(ranked);
  }

  Future<void> _proceedToResults(List<SkillResult> ranked) async {
    if (!mounted) return;
    final finalPng = _assessmentService.resultPngForTop3(ranked);
    if (!mounted) return;
    Navigator.pushReplacementNamed(
      context,
      '/result',
      arguments: {
        'rankedScores': ranked,
        'finalResultPng': finalPng,
      },
    );
  }

  Future<void> _runIconSlideshow({required Duration duration}) async {
    final random = Random();
    final int ticks = duration.inMilliseconds ~/ 500; // change every 500ms
    for (int i = 0; i < ticks; i++) {
      if (_stoppedForTieBreaker) return;
      final candidate = _icons[random.nextInt(_icons.length)];
      setState(() => _currentIcon = candidate);
      await Future.delayed(const Duration(milliseconds: 500));
    }
  }

  @override
  void dispose() {
    _slideshowTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Smart rotating preview of possible results
              Container(
                width: 260,
                height: 260,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                clipBehavior: Clip.antiAlias,
                child: Center(
                  child:
                      // Future PNG preview (enable later):
                      // (_currentPng != null)
                      //     ? Image.asset(_currentPng!, fit: BoxFit.cover)
                      //     : const SizedBox.shrink(),
                      // Temporary icon preview:
                      (_currentIcon == null)
                          ? SizedBox(
                              width: 64,
                              height: 64,
                              child: CircularProgressIndicator(
                                strokeWidth: 6,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  Theme.of(context).colorScheme.primary,
                                ),
                              ),
                            )
                          : Icon(
                              _currentIcon,
                              size: 100,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                ),
              ),

              const SizedBox(height: 24),

              Text(
                'Menjana keputusan Spiderweb...',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 8),

              Text(
                'Skrin ini akan memaparkan contoh kombinasi 3 daripada 8 kemahiran.',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
