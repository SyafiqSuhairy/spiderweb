import 'skill_model.dart';

class AssessmentService {
  // Map question index to skill key
  // Structure: 8 skills × 5 questions each = 40 questions total
  // Questions 0-4 → verbal, 5-9 → social, 10-14 → narrative, etc.
  String _getSkillKeyForQuestion(int questionIndex) {
    const skillKeys = SkillsCatalog.keys;
    final skillIndex = questionIndex ~/ 5; // 5 questions per skill
    return skillIndex < skillKeys.length ? skillKeys[skillIndex] : skillKeys[0];
  }

  // Calculate scores from answers: Map questionIndex -> answerValue (0-4)
  Map<String, int> calculateScores(Map<int, int> userAnswers) {
    final scores = <String, int>{ for (final k in SkillsCatalog.keys) k: 0 };
    
    userAnswers.forEach((questionIndex, answerValue) {
      // Map question to its skill
      final skillKey = _getSkillKeyForQuestion(questionIndex);
      // Add answer value (0-4) to the skill's score
      scores[skillKey] = (scores[skillKey] ?? 0) + answerValue;
    });
    
    return scores;
  }

  List<SkillResult> rankScores(Map<String, int> scores) {
    final results = scores.entries.map((e) =>
      SkillsCatalog.withScore(e.key, e.value)
    ).toList();
    results.sort((a, b) => b.score.compareTo(a.score));
    return results;
  }

  // Return tied skills among the top positions that need a tiebreaker
  // E.g., if multiple share the threshold around positions 1-3
  List<SkillResult> getTiedTopSkills(List<SkillResult> ranked) {
    if (ranked.isEmpty) return [];
    // Determine cutoff score for top 3
    final int cutoff = ranked.length >= 3 ? ranked[2].score : ranked.last.score;
    // Any skills with score >= cutoff are candidates; if more than 3 share cutoff, tie exists
    final candidates = ranked.where((r) => r.score >= cutoff).toList();
    if (candidates.length <= 3) return [];
    // Only return those that share exactly the cutoff score (ambiguous edge)
    final int cutoffScore = cutoff;
    final tied = candidates.where((r) => r.score == cutoffScore).toList();
    return tied;
  }

  // Utility to rebuild a list with a chosen skill bumped into top 3 when ties exist
  List<SkillResult> resolveTieWithChoice(List<SkillResult> ranked, SkillResult chosen) {
    final list = List<SkillResult>.from(ranked);
    list.sort((a, b) => b.score.compareTo(a.score));
    // Move chosen before the 3rd index if it was tied at the cutoff
    final idx = list.indexWhere((r) => r.key == chosen.key);
    if (idx == -1) return list;
    final item = list.removeAt(idx);
    list.insert(2, item);
    return list;
  }

  // Generate filename like 'assets/results/spatial-visual-verbal.png'
  String resultPngForTop3(List<SkillResult> ranked) {
    final top3 = ranked.take(3).map((e) => e.key).toList();
    top3.sort();
    return 'assets/results/${top3.join('-')}.png';
    }

  // All 56 combinations C(8,3)
  List<String> allResultPngs() {
    final keys = List<String>.from(SkillsCatalog.keys)..sort();
    final List<String> files = [];
    for (int i = 0; i < keys.length; i++) {
      for (int j = i + 1; j < keys.length; j++) {
        for (int k = j + 1; k < keys.length; k++) {
          files.add('assets/results/${keys[i]}-${keys[j]}-${keys[k]}.png');
        }
      }
    }
    return files;
  }
}


