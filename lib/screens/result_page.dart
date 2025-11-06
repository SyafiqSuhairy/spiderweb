import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'suggestion_page.dart';
import 'timetable_page.dart';
import '../skill_model.dart';
import 'package:fl_chart/fl_chart.dart';

class ResultPage extends StatelessWidget {
  const ResultPage({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text('Keputusan Carta'),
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
              // CARTA SPIDERWEB Section
              _buildSectionTitle('CARTA SPIDERWEB'),
              
              const SizedBox(height: 16),
              
              // CARTA SPIDERWEB now shows the final PNG preview
              _buildFinalPngPreview(context),

              const SizedBox(height: 8),

              // Beautiful "Lihat Info Penuh" button
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: LinearGradient(
                    colors: [
                      Theme.of(context).colorScheme.primary.withOpacity(0.1),
                      Theme.of(context).colorScheme.secondary.withOpacity(0.1),
                    ],
                  ),
                  border: Border.all(
                    color: Theme.of(context).colorScheme.primary.withOpacity(0.3),
                    width: 1.5,
                  ),
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () => _showFullInfoDialog(context),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.info_outline,
                            color: Theme.of(context).colorScheme.primary,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Lihat Info Penuh',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Icon(
                            Icons.arrow_forward_ios,
                            color: Theme.of(context).colorScheme.primary,
                            size: 14,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              
              const SizedBox(height: 32),
              
              // CARTA KEDUDUKAN Section
              _buildSectionTitle('CARTA KEDUDUKAN'),
              
              const SizedBox(height: 16),
              
              // Top 3 Skills Bar Chart (use constrained height inside scroll view)
              Container(
                width: double.infinity,
                constraints: const BoxConstraints(maxHeight: 240),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Builder(
                    builder: (context) {
                      final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
                      final ranked = (args != null ? args['rankedScores'] as List<SkillResult>? : null) ?? [];
                      final top3 = List<SkillResult>.from(ranked)..sort((a,b)=>b.score.compareTo(a.score));
                      final slice = top3.take(3).toList();
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          if (slice.length >= 2) _buildBarChartSkill(slice[1], 2, 0.8),
                          if (slice.isNotEmpty) _buildBarChartSkill(slice[0], 1, 1.0),
                          if (slice.length >= 3) _buildBarChartSkill(slice[2], 3, 0.6),
                        ],
                      );
                    },
                  ),
                ),
              ),
              
              const SizedBox(height: 32),
              
              // Skill Scores List
              _buildSkillScoresListDynamic(context),
              
              const SizedBox(height: 32),
              
              // Action Buttons
              _buildActionButtons(context),
              
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          height: 2,
          width: 100,
          decoration: BoxDecoration(
            color: Colors.black87,
            borderRadius: BorderRadius.circular(1),
          ),
        ),
      ],
    );
  }

  Widget _buildBarChart(Map<String, dynamic> skill, int rank, double heightMultiplier) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        // Rank number
        Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: skill['textColor'],
          ),
          child: Center(
            child: Text(
              '$rank',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
        ),
        
        const SizedBox(height: 8),
        
        // Bar
        Container(
          width: 60,
          height: 120 * heightMultiplier,
          decoration: BoxDecoration(
            color: skill['color'],
            borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
            border: Border.all(color: skill['textColor'], width: 2),
          ),
          child: Center(
            child: Text(
              '${skill['score']}',
              style: TextStyle(
                color: skill['textColor'],
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
        ),
        
        const SizedBox(height: 8),
        
        // Skill name
        SizedBox(
          width: 80,
          child: Text(
            skill['title'].split(' ')[1], // Get second word (e.g., "LISAN", "SOSIAL")
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildSkillScoresListDynamic(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final ranked = (args != null ? args['rankedScores'] as List<SkillResult>? : null) ?? [];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: ranked.map((skill) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(
            children: [
              Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  color: skill.color,
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: skill.textColor, width: 1),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  skill.title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Text(
                '${skill.score}',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: skill.textColor,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Column(
      children: [
        // CADANGAN AKTIVITI Button
        SizedBox(
          width: double.infinity,
          child: FilledButton(
            onPressed: () {
              Navigator.pushNamed(context, '/suggestion');
            },
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.primary,
              foregroundColor: Theme.of(context).colorScheme.onPrimary,
              minimumSize: const Size(0, 56),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: const Text(
              'CADANGAN AKTIVITI',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        
        const SizedBox(height: 16),
        
        // CADANGAN JADUAL Button
        SizedBox(
          width: double.infinity,
          child: FilledButton(
            onPressed: () {
              Navigator.pushNamed(context, '/timetable');
            },
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.secondary,
              foregroundColor: Theme.of(context).colorScheme.onSecondary,
              minimumSize: const Size(0, 56),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: const Text(
              'CADANGAN JADUAL',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        
        const SizedBox(height: 16),
        
        // UJIAN BAHARU Button
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: () {
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/',
                (route) => false,
              );
            },
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(0, 56),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: const Text(
              'UJIAN BAHARU',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// Custom painter for spiderweb chart
class SpiderWebPainter extends CustomPainter {
  final List<Map<String, dynamic>> skillScores;
  
  SpiderWebPainter(this.skillScores);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2 - 40;
    
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..color = Colors.grey.withOpacity(0.3);
    
    // Draw concentric circles
    for (int i = 1; i <= 5; i++) {
      canvas.drawCircle(center, radius * i / 5, paint);
    }
    
    // Draw radial lines
    for (int i = 0; i < 8; i++) {
      final angle = i * math.pi / 4;
      final endPoint = Offset(
        center.dx + radius * math.cos(angle),
        center.dy + radius * math.sin(angle),
      );
      canvas.drawLine(center, endPoint, paint);
    }
    
    // Draw skill scores as filled area
    final scorePaint = Paint()
      ..style = PaintingStyle.fill
      ..color = Colors.blue.withOpacity(0.3);
    
    final scoreStrokePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..color = Colors.blue;
    
    final path = Path();
    for (int i = 0; i < skillScores.length; i++) {
      final angle = i * math.pi / 4;
      final score = skillScores[i]['score'] / 100.0;
      final point = Offset(
        center.dx + radius * score * math.cos(angle),
        center.dy + radius * score * math.sin(angle),
      );
      
      if (i == 0) {
        path.moveTo(point.dx, point.dy);
      } else {
        path.lineTo(point.dx, point.dy);
      }
    }
    path.close();
    
    canvas.drawPath(path, scorePaint);
    canvas.drawPath(path, scoreStrokePaint);
    
    // Draw skill labels
    final textPainter = TextPainter(
      textAlign: TextAlign.center,
      textDirection: TextDirection.ltr,
    );
    
    for (int i = 0; i < skillScores.length; i++) {
      final angle = i * math.pi / 4;
      final labelRadius = radius + 20;
      final labelPoint = Offset(
        center.dx + labelRadius * math.cos(angle),
        center.dy + labelRadius * math.sin(angle),
      );
      
      textPainter.text = TextSpan(
        text: skillScores[i]['title'].split(' ')[1], // Get second word
        style: const TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: Colors.black87,
        ),
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(
          labelPoint.dx - textPainter.width / 2,
          labelPoint.dy - textPainter.height / 2,
        ),
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

extension _ResultPageHelpers on ResultPage {
  Widget _buildFinalPngPreview(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final finalPng = args != null ? args['finalResultPng'] as String? : null;
    return Container(
      width: double.infinity,
      height: 300,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: finalPng == null
          ? const SizedBox.shrink()
          : Image.asset(finalPng, fit: BoxFit.cover),
    );
  }

  void _showFullInfoDialog(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final ranked = (args != null ? args['rankedScores'] as List<SkillResult>? : null) ?? [];

    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (ctx) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          insetPadding: const EdgeInsets.all(16),
          child: Container(
            constraints: const BoxConstraints(maxHeight: 600),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primaryContainer,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.radar,
                        color: Theme.of(context).colorScheme.onPrimaryContainer,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Maklumat Lengkap Kemahiran',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.onPrimaryContainer,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.of(ctx).pop(),
                        icon: Icon(
                          Icons.close,
                          color: Theme.of(context).colorScheme.onPrimaryContainer,
                        ),
                      ),
                    ],
                  ),
                ),
                
                // Content
                Flexible(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        // Spider Chart with 0-25 scale
                        Container(
                          height: 300,
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.3),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: RadarChart(
                              RadarChartData(
                                radarBackgroundColor: Colors.transparent,
                                borderData: FlBorderData(
                                  show: true,
                                  border: Border.all(
                                    color: Theme.of(context).colorScheme.outline.withOpacity(0.3),
                                    width: 1,
                                  ),
                                ),
                                radarShape: RadarShape.polygon,
                                tickCount: 5, // 0, 5, 10, 15, 20, 25
                                ticksTextStyle: TextStyle(
                                  fontSize: 10,
                                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                                ),
                                tickBorderData: BorderSide(
                                  color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
                                  width: 0.5,
                                ),
                                titleTextStyle: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: Theme.of(context).colorScheme.onSurface,
                                ),
                                dataSets: [
                                  RadarDataSet(
                                    fillColor: Theme.of(context).colorScheme.primary.withOpacity(0.25),
                                    borderColor: Theme.of(context).colorScheme.primary,
                                    borderWidth: 2,
                                    entryRadius: 3,
                                    dataEntries: ranked.map((s) {
                                      // Scale score to 0-25 range
                                      // Max possible score is 20 (5 questions × 4 max value)
                                      // Scale to 0-25: (score / 20) * 25
                                      final scaledValue = (s.score / 20.0) * 25.0;
                                      return RadarEntry(value: scaledValue.clamp(0.0, 25.0));
                                    }).toList(),
                                  ),
                                ],
                                getTitle: (index, angle) {
                                  if (index < ranked.length) {
                                    final skillName = ranked[index].title.split(' ').skip(1).join(' ');
                                    return RadarChartTitle(
                                      text: skillName,
                                      angle: angle,
                                    );
                                  }
                                  return const RadarChartTitle(text: '');
                                },
                              ),
                            ),
                          ),
                        ),
                        
                        const SizedBox(height: 24),
                        
                        // Skill scores list
                        _buildSkillScoresListDynamic(context),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildBarChartSkill(SkillResult skill, int rank, double heightMultiplier) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: skill.textColor,
          ),
          child: Center(
            child: Text(
              '$rank',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Container(
          width: 60,
          height: 120 * heightMultiplier,
          decoration: BoxDecoration(
            color: skill.color,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
            border: Border.all(color: skill.textColor, width: 2),
          ),
          child: Center(
            child: Text(
              '${skill.score}',
              style: TextStyle(
                color: skill.textColor,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          width: 80,
          child: Text(
            skill.title.split(' ').elementAt(1),
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
