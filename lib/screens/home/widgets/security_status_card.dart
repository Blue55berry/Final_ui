import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:risk_guard/core/theme/app_colors.dart';
import 'package:risk_guard/core/theme/app_text_styles.dart';
import 'package:risk_guard/widgets/stat_item.dart';

/// Security status card showing system health percentage and stats
class SecurityStatusCard extends StatefulWidget {
  final int percentage;
  final int threats;
  final int scanned;
  final String firewallStatus;

  const SecurityStatusCard({
    super.key,
    this.percentage = 98,
    this.threats = 0,
    this.scanned = 12,
    this.firewallStatus = 'Active',
  });

  @override
  State<SecurityStatusCard> createState() => _SecurityStatusCardState();
}

class _SecurityStatusCardState extends State<SecurityStatusCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: AppColors.goldGradient,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryGold.withValues(alpha: 0.3),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          // Background Waves
          Positioned.fill(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return CustomPaint(
                  painter: _WavePainter(
                    color: AppColors.textOnGold.withValues(alpha: 0.1),
                    animationValue: _controller.value,
                  ),
                );
              },
            ),
          ),

          // Content
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  children: [
                    Icon(
                      Icons.shield_rounded,
                      color: AppColors.textOnGold,
                      size: 26,
                    ),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Digital Security',
                          style: AppTextStyles.labelSmall.copyWith(
                            color: AppColors.textOnGold.withValues(alpha: 0.7),
                          ),
                        ),
                        Text(
                          'Secure',
                          style: AppTextStyles.h4.copyWith(
                            color: AppColors.textOnGold,
                            fontWeight: FontWeight.bold,
                            height: 1.1,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    // Large percentage
                    Text(
                      '${widget.percentage}%',
                      style: AppTextStyles.display.copyWith(
                        color: AppColors.textOnGold,
                        fontSize: 56,
                        fontWeight: FontWeight.bold,
                        height: 1,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 32),

                // Stats Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    StatItem(
                      value: widget.threats.toString(),
                      label: 'Threats',
                    ),
                    Container(
                      width: 1,
                      height: 32,
                      color: AppColors.textOnGold.withValues(alpha: 0.2),
                    ),
                    StatItem(
                      value: widget.scanned.toString(),
                      label: 'Scanned',
                    ),
                    Container(
                      width: 1,
                      height: 32,
                      color: AppColors.textOnGold.withValues(alpha: 0.2),
                    ),
                    StatItem(value: widget.firewallStatus, label: 'Firewall'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _WavePainter extends CustomPainter {
  final Color color;
  final double animationValue;

  _WavePainter({required this.color, required this.animationValue});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    // We draw two waves for a more dynamic effect
    _drawWave(canvas, size, paint, 1.0, 0.0);
    _drawWave(
      canvas,
      size,
      paint..color = color.withValues(alpha: 0.05),
      1.5,
      math.pi,
    );
  }

  void _drawWave(
    Canvas canvas,
    Size size,
    Paint paint,
    double speed,
    double offset,
  ) {
    final path = Path();
    final waveHeight = size.height * 0.15; // Amplitude
    final waveLength = size.width; // Frequency logic base
    final yBase = size.height * 0.65;

    path.moveTo(0, size.height);
    path.lineTo(0, yBase);

    for (double i = 0; i <= size.width; i++) {
      // Calculate sine wave: y = A * sin(kx + wt + phase)
      double dx = i / waveLength * 2 * math.pi;
      double shift = (animationValue * 2 * math.pi * speed) + offset;
      double dy = math.sin(dx + shift) * waveHeight;
      path.lineTo(i, yBase + dy);
    }

    path.lineTo(size.width, size.height);
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _WavePainter oldDelegate) {
    return oldDelegate.animationValue != animationValue ||
        oldDelegate.color != color;
  }
}
