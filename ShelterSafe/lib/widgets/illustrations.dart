import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../models/app_models.dart';
import '../theme/app_theme.dart';

/// ShelterSafe Brand Emblem — loads generated app_logo.jpg with a crisp
/// vector CustomPainter shield-roof fallback so it always renders cleanly.
class ShelterSafeLogo extends StatelessWidget {
  final double size;
  final bool showBorder;

  const ShelterSafeLogo({
    super.key,
    this.size = 76,
    this.showBorder = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(size * 0.26),
        border: showBorder
            ? Border.all(color: Colors.white.withValues(alpha: 0.35), width: 2)
            : null,
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.28),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(size * 0.24),
        child: Image.asset(
          'assets/images/app_logo.jpg',
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => CustomPaint(
            painter: _LogoPainter(),
          ),
        ),
      ),
    );
  }
}

class _LogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final bgPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [AppColors.primaryLight, AppColors.primaryDark],
      ).createShader(Rect.fromLTWH(0, 0, w, h));
    canvas.drawRect(Rect.fromLTWH(0, 0, w, h), bgPaint);

    // Shield path
    final shield = Path()
      ..moveTo(w * 0.5, h * 0.14)
      ..lineTo(w * 0.80, h * 0.26)
      ..quadraticBezierTo(w * 0.80, h * 0.64, w * 0.5, h * 0.86)
      ..quadraticBezierTo(w * 0.20, h * 0.64, w * 0.20, h * 0.26)
      ..close();
    canvas.drawPath(shield, Paint()..color = Colors.white);

    // Minimal roof home inside shield
    final housePaint = Paint()..color = AppColors.primary;
    final roof = Path()
      ..moveTo(w * 0.5, h * 0.34)
      ..lineTo(w * 0.68, h * 0.49)
      ..lineTo(w * 0.32, h * 0.49)
      ..close();
    canvas.drawPath(roof, housePaint);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.37, h * 0.48, w * 0.26, h * 0.19),
        Radius.circular(w * 0.03),
      ),
      housePaint,
    );

    // Beacon dot
    canvas.drawCircle(
      Offset(w * 0.5, h * 0.58),
      w * 0.045,
      Paint()..color = AppColors.emergency,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Custom vector banner illustration for each Disaster Safety Guide.
class DisasterBannerIllustration extends StatelessWidget {
  final DisasterType type;
  final Color color;
  final double height;

  const DisasterBannerIllustration({
    super.key,
    required this.type,
    required this.color,
    this.height = 170,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: CustomPaint(
          painter: _DisasterScenePainter(type: type, baseColor: color),
        ),
      ),
    );
  }
}

class _DisasterScenePainter extends CustomPainter {
  final DisasterType type;
  final Color baseColor;

  _DisasterScenePainter({required this.type, required this.baseColor});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final grad = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          baseColor.withValues(alpha: 0.92),
          Color.lerp(baseColor, Colors.black, 0.28) ?? baseColor,
        ],
      ).createShader(Rect.fromLTWH(0, 0, w, h));
    canvas.drawRect(Rect.fromLTWH(0, 0, w, h), grad);

    // Subtle decorative circles
    canvas.drawCircle(
      Offset(w * 0.88, h * 0.18),
      h * 0.45,
      Paint()..color = Colors.white.withValues(alpha: 0.08),
    );
    canvas.drawCircle(
      Offset(w * 0.12, h * 0.92),
      h * 0.35,
      Paint()..color = Colors.white.withValues(alpha: 0.07),
    );

    final whiteSoft = Paint()..color = Colors.white.withValues(alpha: 0.88);
    final whiteMid = Paint()..color = Colors.white.withValues(alpha: 0.35);
    final whiteLine = Paint()
      ..color = Colors.white.withValues(alpha: 0.75)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    switch (type) {
      case DisasterType.flood:
        // House on elevated ground
        final house = Path()
          ..moveTo(w * 0.72, h * 0.32)
          ..lineTo(w * 0.84, h * 0.44)
          ..lineTo(w * 0.60, h * 0.44)
          ..close();
        canvas.drawPath(house, whiteSoft);
        canvas.drawRect(Rect.fromLTWH(w * 0.63, h * 0.44, w * 0.18, h * 0.20), whiteSoft);
        canvas.drawRect(
          Rect.fromLTWH(w * 0.695, h * 0.51, w * 0.05, h * 0.08),
          Paint()..color = baseColor,
        );
        // Rain streaks
        for (var i = 0; i < 6; i++) {
          final x = w * (0.50 + i * 0.075);
          canvas.drawLine(Offset(x, h * 0.10), Offset(x - 8, h * 0.26), whiteLine);
        }
        // Water waves
        for (var row = 0; row < 3; row++) {
          final wave = Path();
          final yBase = h * (0.66 + row * 0.11);
          wave.moveTo(0, yBase);
          for (var x = 0.0; x <= w; x += w / 8) {
            wave.quadraticBezierTo(
              x + w / 16,
              yBase + (row.isEven ? -8 : 8),
              x + w / 8,
              yBase,
            );
          }
          wave.lineTo(w, h);
          wave.lineTo(0, h);
          wave.close();
          canvas.drawPath(
            wave,
            Paint()..color = Colors.white.withValues(alpha: 0.22 + row * 0.14),
          );
        }
        break;

      case DisasterType.earthquake:
        // Seismic wave pulse
        final pulse = Path()
          ..moveTo(w * 0.46, h * 0.55)
          ..lineTo(w * 0.58, h * 0.55)
          ..lineTo(w * 0.62, h * 0.36)
          ..lineTo(w * 0.67, h * 0.72)
          ..lineTo(w * 0.72, h * 0.22)
          ..lineTo(w * 0.77, h * 0.76)
          ..lineTo(w * 0.82, h * 0.42)
          ..lineTo(w * 0.86, h * 0.55)
          ..lineTo(w * 0.96, h * 0.55);
        canvas.drawPath(pulse, whiteLine..strokeWidth = 4);
        // Sturdy shelter desk silhouette
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(w * 0.54, h * 0.80, w * 0.38, h * 0.08),
            const Radius.circular(6),
          ),
          whiteMid,
        );
        // Ground crack lines
        final crack = Path()
          ..moveTo(w * 0.74, h * 0.82)
          ..lineTo(w * 0.70, h * 0.90)
          ..lineTo(w * 0.76, h * 0.98);
        canvas.drawPath(crack, whiteLine..strokeWidth = 2.5);
        break;

      case DisasterType.cyclone:
        // Spiral cyclone vortex
        final cx = w * 0.76;
        final cy = h * 0.50;
        for (var r = 14.0; r < 68.0; r += 16.0) {
          canvas.drawArc(
            Rect.fromCircle(center: Offset(cx, cy), radius: r),
            r * 0.12,
            math.pi * 1.45,
            false,
            whiteLine..strokeWidth = 3.5,
          );
        }
        canvas.drawCircle(Offset(cx, cy), 8, whiteSoft);
        // Wind streaks
        canvas.drawLine(Offset(w * 0.44, h * 0.34), Offset(w * 0.60, h * 0.34), whiteLine);
        canvas.drawLine(Offset(w * 0.48, h * 0.66), Offset(w * 0.64, h * 0.66), whiteLine);
        break;

      case DisasterType.fire:
        // Layered stylized flame
        final outer = Path()
          ..moveTo(w * 0.76, h * 0.86)
          ..quadraticBezierTo(w * 0.94, h * 0.70, w * 0.84, h * 0.38)
          ..quadraticBezierTo(w * 0.80, h * 0.24, w * 0.76, h * 0.16)
          ..quadraticBezierTo(w * 0.68, h * 0.32, w * 0.64, h * 0.48)
          ..quadraticBezierTo(w * 0.58, h * 0.72, w * 0.76, h * 0.86)
          ..close();
        canvas.drawPath(outer, whiteMid);
        final inner = Path()
          ..moveTo(w * 0.76, h * 0.84)
          ..quadraticBezierTo(w * 0.85, h * 0.72, w * 0.80, h * 0.52)
          ..quadraticBezierTo(w * 0.76, h * 0.42, w * 0.72, h * 0.56)
          ..quadraticBezierTo(w * 0.67, h * 0.72, w * 0.76, h * 0.84)
          ..close();
        canvas.drawPath(inner, whiteSoft);
        // Smoke wisps
        canvas.drawCircle(Offset(w * 0.66, h * 0.25), 14, Paint()..color = Colors.white.withValues(alpha: 0.16));
        canvas.drawCircle(Offset(w * 0.72, h * 0.18), 18, Paint()..color = Colors.white.withValues(alpha: 0.12));
        break;

      case DisasterType.landslide:
        // Mountain slope
        final slope = Path()
          ..moveTo(w * 0.42, h * 0.96)
          ..lineTo(w * 0.72, h * 0.20)
          ..lineTo(w * 0.96, h * 0.96)
          ..close();
        canvas.drawPath(slope, whiteMid);
        // Rolling rocks/debris
        canvas.drawCircle(Offset(w * 0.59, h * 0.62), 11, whiteSoft);
        canvas.drawCircle(Offset(w * 0.54, h * 0.76), 14, whiteSoft);
        canvas.drawCircle(Offset(w * 0.63, h * 0.82), 8, whiteSoft);
        canvas.drawCircle(Offset(w * 0.49, h * 0.88), 10, whiteSoft);
        // Motion arrows
        canvas.drawLine(Offset(w * 0.68, h * 0.46), Offset(w * 0.60, h * 0.56), whiteLine);
        break;
    }
  }

  @override
  bool shouldRepaint(covariant _DisasterScenePainter oldDelegate) =>
      oldDelegate.type != type || oldDelegate.baseColor != baseColor;
}

/// Vector shelter header card artwork for the Shelter Information screen.
class ShelterBannerIllustration extends StatelessWidget {
  final double height;
  const ShelterBannerIllustration({super.key, this.height = 175});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: CustomPaint(
          painter: _ShelterScenePainter(),
        ),
      ),
    );
  }
}

class _ShelterScenePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final grad = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [AppColors.primary, AppColors.primaryDark],
      ).createShader(Rect.fromLTWH(0, 0, w, h));
    canvas.drawRect(Rect.fromLTWH(0, 0, w, h), grad);

    // Glow circle behind building
    canvas.drawCircle(
      Offset(w * 0.76, h * 0.54),
      h * 0.48,
      Paint()..color = Colors.white.withValues(alpha: 0.10),
    );

    // Shelter roof
    final roof = Path()
      ..moveTo(w * 0.56, h * 0.44)
      ..lineTo(w * 0.76, h * 0.22)
      ..lineTo(w * 0.96, h * 0.44)
      ..close();
    canvas.drawPath(roof, Paint()..color = Colors.white.withValues(alpha: 0.92));

    // Building body
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.61, h * 0.43, w * 0.30, h * 0.38),
        const Radius.circular(6),
      ),
      Paint()..color = Colors.white.withValues(alpha: 0.85),
    );

    // Cross medical emblem
    final crossPaint = Paint()..color = AppColors.emergency;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.745, h * 0.48, w * 0.03, h * 0.13),
        const Radius.circular(3),
      ),
      crossPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.715, h * 0.525, w * 0.09, h * 0.042),
        const Radius.circular(3),
      ),
      crossPaint,
    );

    // Door
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.73, h * 0.66, w * 0.06, h * 0.15),
        const Radius.circular(4),
      ),
      Paint()..color = AppColors.primaryDark,
    );

    // Ground curve
    canvas.drawRect(
      Rect.fromLTWH(0, h * 0.81, w, h * 0.19),
      Paint()..color = Colors.white.withValues(alpha: 0.14),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Reusable animated preparedness circular ring indicator.
class PreparednessRing extends StatelessWidget {
  final int score;
  final double size;

  const PreparednessRing({
    super.key,
    required this.score,
    this.size = 76,
  });

  @override
  Widget build(BuildContext context) {
    final value = (score / 100.0).clamp(0.0, 1.0);
    final Color ringColor = score >= 75
        ? AppColors.success
        : score >= 40
            ? AppColors.warning
            : Colors.white;

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: size,
            height: size,
            child: CircularProgressIndicator(
              value: value,
              strokeWidth: 7,
              strokeCap: StrokeCap.round,
              backgroundColor: Colors.white.withValues(alpha: 0.22),
              valueColor: AlwaysStoppedAnimation<Color>(ringColor),
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '$score%',
                style: TextStyle(
                  fontSize: size * 0.24,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                  height: 1.0,
                ),
              ),
              Text(
                'Ready',
                style: TextStyle(
                  fontSize: size * 0.13,
                  color: Colors.white.withValues(alpha: 0.85),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Reusable section heading with optional action button.
class SectionHeader extends StatelessWidget {
  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  const SectionHeader({
    super.key,
    required this.title,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.2,
                ),
          ),
        ),
        if (actionLabel != null && onAction != null)
          TextButton(
            onPressed: onAction,
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(
              actionLabel!,
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
            ),
          ),
      ],
    );
  }
}
