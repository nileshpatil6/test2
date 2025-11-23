import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme.dart';

class SpiritualJourneyCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final double progress;
  final VoidCallback onComplete;

  const SpiritualJourneyCard({
    required this.icon,
    required this.title,
    required this.progress,
    required this.onComplete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.cardBg,
        borderRadius: BorderRadius.circular(20),
        boxShadow: AppTheme.neumorphicShadow,
      ),
      padding: EdgeInsets.all(20),
      child: Row(
        children: [
          // Icon and Title
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppTheme.primaryOrange.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        icon,
                        color: AppTheme.primaryOrange,
                        size: 24,
                      ),
                    ),
                    SizedBox(width: 12),
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textColor,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 15),
                ElevatedButton(
                  onPressed: onComplete,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryOrange,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    'Complete $title',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Progress Circle
          CircularPercentIndicator(
            radius: 45,
            lineWidth: 8,
            percent: progress,
            center: Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                color: AppTheme.cardBg,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  '${(progress * 100).toInt()}%',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textColor,
                  ),
                ),
              ),
            ),
            progressColor: AppTheme.primaryOrange,
            backgroundColor: Color(0xFFEDEDED),
            circularStrokeCap: CircularStrokeCap.round,
            animation: true,
            animationDuration: 800,
            curve: Curves.easeInOut,
          ),
        ],
      ),
    )
        .animate()
        .fadeIn(duration: Duration(milliseconds: 500))
        .slideX(begin: 0.2, end: 0, duration: Duration(milliseconds: 500));
  }
}
