import 'package:flutter/material.dart';
import '../skill_model.dart';
import '../assessment_service.dart';

class TieBreakerPage extends StatefulWidget {
  const TieBreakerPage({super.key});

  @override
  State<TieBreakerPage> createState() => _TieBreakerPageState();
}

class _TieBreakerPageState extends State<TieBreakerPage> {
  final AssessmentService _service = AssessmentService();
  List<SkillResult> _tiedSkills = [];
  List<SkillResult> _allScores = [];
  List<String> _selectedSkillKeys = []; // Track selected by key
  int _slotsToFill = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    if (args != null) {
      _tiedSkills = (args['tiedSkills'] as List<SkillResult>?) ?? [];
      _allScores = (args['allScores'] as List<SkillResult>?) ?? [];
      
      // Calculate slots to fill: how many Top 3 positions are not yet determined
      if (_allScores.isNotEmpty && _tiedSkills.isNotEmpty) {
        final tiedScore = _tiedSkills.first.score;
        // Count how many skills are ranked higher than the tied skills
        final higherCount = _allScores.where((s) => s.score > tiedScore).length;
        _slotsToFill = (3 - higherCount).clamp(1, _tiedSkills.length);
      }
    }
  }

  void _toggleSkill(SkillResult skill) {
    setState(() {
      if (_selectedSkillKeys.contains(skill.key)) {
        _selectedSkillKeys.remove(skill.key);
      } else {
        if (_selectedSkillKeys.length < _slotsToFill) {
          _selectedSkillKeys.add(skill.key);
        }
      }
    });
  }

  String _getTop3PngName(List<SkillResult> scores) {
    final top3 = scores.take(3).map((s) => s.key).toList();
    top3.sort();
    return top3.join('-');
  }

  void _confirmSelection() {
    if (_selectedSkillKeys.length != _slotsToFill) return;

    // Build final top 3 list
    final tiedScore = _tiedSkills.first.score;
    
    // Add all skills ranked higher than tied skills
    final finalTop3 = _allScores.where((s) => s.score > tiedScore).toList();
    
    // Add user's selected skills (get SkillResult objects from keys)
    final selectedSkills = _tiedSkills.where((s) => _selectedSkillKeys.contains(s.key)).toList();
    selectedSkills.sort((a, b) => b.score.compareTo(a.score));
    finalTop3.addAll(selectedSkills);
    
    // Ensure we have exactly top 3 (take first 3)
    final confirmedTop3 = finalTop3.take(3).toList();
    
    // Get keys of confirmed top 3 for filtering
    final confirmedKeys = confirmedTop3.map((s) => s.key).toSet();
    
    // Build final ranked scores: confirmed top 3 + remaining skills (excluding top 3)
    final remainingSkills = _allScores.where((s) => !confirmedKeys.contains(s.key)).toList();
    
    // Combine: confirmed top 3 + remaining skills (remainingSkills already sorted)
    final finalRankedScores = [...confirmedTop3, ...remainingSkills];
    
    // Navigate to result page
    Navigator.pushReplacementNamed(
      context,
      '/result',
      arguments: {
        'rankedScores': finalRankedScores,
        'finalResultPng': 'assets/results/${_getTop3PngName(finalRankedScores)}.png',
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pilihan Tambahan!'),
        backgroundColor: Theme.of(context).colorScheme.surface,
        foregroundColor: Theme.of(context).colorScheme.onSurface,
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title and subtitle
              Text(
                'Pilihan Tambahan!',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Markah anda seri. Sila pilih $_slotsToFill kemahiran yang paling anda minati.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              
              const SizedBox(height: 24),
              
              // List of tied skills
              Expanded(
                child: ListView.separated(
                  itemCount: _tiedSkills.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final skill = _tiedSkills[index];
                    final isSelected = _selectedSkillKeys.contains(skill.key);
                    
                    return Card(
                      elevation: isSelected ? 4 : 1,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                        side: BorderSide(
                          color: isSelected ? skill.textColor : Colors.transparent,
                          width: isSelected ? 2 : 0,
                        ),
                      ),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: () => _toggleSkill(skill),
                        child: Container(
                          decoration: BoxDecoration(
                            color: skill.color,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          padding: const EdgeInsets.all(16.0),
                          child: Row(
                            children: [
                              // Icon
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: skill.textColor.withOpacity(0.1),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  skill.icon,
                                  color: skill.textColor,
                                  size: 28,
                                ),
                              ),
                              
                              const SizedBox(width: 16),
                              
                              // Title and score
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      skill.title,
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                        color: skill.textColor,
                                        fontSize: 16,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Markah: ${skill.score}',
                                      style: TextStyle(
                                        color: skill.textColor.withOpacity(0.8),
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              
                              // Selection indicator
                              if (isSelected)
                                Icon(
                                  Icons.check_circle,
                                  color: skill.textColor,
                                  size: 28,
                                ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              
              const SizedBox(height: 16),
              
              // Selection counter
              if (_selectedSkillKeys.isNotEmpty)
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.info_outline,
                        color: Theme.of(context).colorScheme.onPrimaryContainer,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Anda telah memilih ${_selectedSkillKeys.length} daripada $_slotsToFill kemahiran',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onPrimaryContainer,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              
              const SizedBox(height: 16),
              
              // Confirm button
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _selectedSkillKeys.length == _slotsToFill ? _confirmSelection : null,
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(double.infinity, 56),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: const Text(
                    'Sahkan',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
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
}
