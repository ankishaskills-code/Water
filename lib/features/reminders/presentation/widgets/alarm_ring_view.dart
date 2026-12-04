import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../shared/providers.dart';
import '../../../../shared/widgets/common.dart';

/// Full-screen ringing alarm, made to catch the eye on a dark lock screen:
/// a live clock, a pulsing water drop with ripples, rising bubbles and a
/// moving water wave at the bottom, with large answer buttons.
///
/// Animations stop when the system asks for reduced motion.
class AlarmRingView extends ConsumerStatefulWidget {
  const AlarmRingView({
    super.key,
    required this.title,
    required this.subtitle,
    required this.primaryLabel,
    required this.primaryIcon,
    required this.onPrimary,
    this.secondaryLabel,
    this.onSecondary,
    this.footer,
    this.busy = false,
  });

  final String title;
  final String subtitle;
  final String primaryLabel;
  final IconData primaryIcon;
  final VoidCallback onPrimary;
  final String? secondaryLabel;
  final VoidCallback? onSecondary;

  /// Small text or link below the buttons.
  final Widget? footer;
  final bool busy;

  @override
  ConsumerState<AlarmRingView> createState() => _AlarmRingViewState();
}

class _AlarmRingViewState extends ConsumerState<AlarmRingView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _anim = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 6),
  );
  Timer? _clockTimer;

  @override
  void initState() {
    super.initState();
    _clockTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _anim
        ..stop()
        ..value = 0.25;
    } else if (!_anim.isAnimating) {
      _anim.repeat();
    }
  }

  @override
  void dispose() {
    _clockTimer?.cancel();
    _anim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final now = ref.watch(clockProvider).now();
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      backgroundColor: Colors.black,
      body: AnimatedBuilder(
        animation: _anim,
        builder: (context, _) {
          final t = _anim.value;
          // Two "breaths" per cycle.
          final pulse = 0.5 + 0.5 * math.sin(t * 4 * math.pi);
          return Stack(
            fit: StackFit.expand,
            children: [
              // Breathing blue glow behind the drop.
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: const Alignment(0, -0.15),
                    radius: 0.85 + 0.15 * pulse,
                    colors: [
                      const Color(0xFF0D47A1).withValues(alpha: 0.55),
                      const Color(0xFF061A3A).withValues(alpha: 0.6),
                      Colors.black,
                    ],
                    stops: const [0, 0.5, 1],
                  ),
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                height: size.height * 0.30,
                child: CustomPaint(painter: _WaterPainter(t)),
              ),
              SafeArea(
                child: LayoutBuilder(
                  builder: (context, box) {
                    // Compact on short screens (small phones, landscape);
                    // scrolls rather than overflow if still too tall.
                    final compact = box.maxHeight < 680;
                    return SingleChildScrollView(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(minHeight: box.maxHeight),
                        child: IntrinsicHeight(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(24, 24, 24, 20),
                            child: Column(
                              children: [
                                Text(
                                  Fmt.time(context, now),
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: compact ? 48 : 68,
                                    fontWeight: FontWeight.w200,
                                    letterSpacing: 1.5,
                                    height: 1,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  Fmt.date(context, now),
                                  style: const TextStyle(
                                    color: Colors.white60,
                                    fontSize: 15,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                                const Spacer(),
                                SizedBox.square(
                                  dimension: compact ? 150 : 220,
                                  child: CustomPaint(
                                    painter: _RipplePainter(
                                      t,
                                      compact ? 42 : 56,
                                    ),
                                    child: Center(
                                      child: Transform.scale(
                                        scale: 0.92 + 0.1 * pulse,
                                        child: _GlowingDrop(
                                          size: compact ? 84 : 112,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 20),
                                Text(
                                  widget.title,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 26,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  widget.subtitle,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    color: Color(0xFF90CAF9),
                                    fontSize: 17,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const Spacer(),
                                _PrimaryButton(
                                  label: widget.primaryLabel,
                                  icon: widget.primaryIcon,
                                  glow: pulse,
                                  onPressed: widget.busy
                                      ? null
                                      : widget.onPrimary,
                                ),
                                if (widget.secondaryLabel != null) ...[
                                  const SizedBox(height: 12),
                                  SizedBox(
                                    width: double.infinity,
                                    height: 56,
                                    child: OutlinedButton.icon(
                                      style: OutlinedButton.styleFrom(
                                        foregroundColor: Colors.white,
                                        backgroundColor: Colors.black
                                            .withValues(alpha: 0.35),
                                        side: const BorderSide(
                                          color: Colors.white54,
                                          width: 1.5,
                                        ),
                                        shape: const StadiumBorder(),
                                        textStyle: const TextStyle(
                                          fontSize: 17,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      onPressed: widget.busy
                                          ? null
                                          : widget.onSecondary,
                                      icon: const Icon(Icons.snooze),
                                      label: Text(widget.secondaryLabel!),
                                    ),
                                  ),
                                ],
                                if (widget.footer != null) ...[
                                  const SizedBox(height: 10),
                                  widget.footer!,
                                ],
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _GlowingDrop extends StatelessWidget {
  const _GlowingDrop({required this.size});
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF64B5F6), Color(0xFF1E88E5), Color(0xFF0D47A1)],
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.waterBlue.withValues(alpha: 0.7),
            blurRadius: 40,
            spreadRadius: 4,
          ),
        ],
      ),
      child: Icon(Icons.water_drop, size: size * 0.57, color: Colors.white),
    );
  }
}

class _PrimaryButton extends StatelessWidget {
  const _PrimaryButton({
    required this.label,
    required this.icon,
    required this.glow,
    required this.onPressed,
  });
  final String label;
  final IconData icon;
  final double glow;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(40),
        gradient: const LinearGradient(
          colors: [Color(0xFF42A5F5), Color(0xFF1565C0)],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF42A5F5)
                .withValues(alpha: 0.35 + 0.35 * glow),
            blurRadius: 18 + 14 * glow,
            spreadRadius: 1 + 2 * glow,
          ),
        ],
      ),
      child: SizedBox(
        width: double.infinity,
        height: 68,
        child: TextButton.icon(
          style: TextButton.styleFrom(
            foregroundColor: Colors.white,
            shape: const StadiumBorder(),
            textStyle: const TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.3,
            ),
          ),
          onPressed: onPressed,
          icon: Icon(icon, size: 30),
          label: Text(label),
        ),
      ),
    );
  }
}

/// Three rings expanding out of the drop and fading.
class _RipplePainter extends CustomPainter {
  _RipplePainter(this.t, this.inner);
  final double t;
  final double inner;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final maxR = size.shortestSide / 2;
    for (var i = 0; i < 3; i++) {
      final p = (t * 2 + i / 3) % 1.0; // two waves of rings per cycle
      final r = inner + (maxR - inner) * p;
      final paint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3 * (1 - p) + 0.5
        ..color = const Color(0xFF64B5F6).withValues(alpha: (1 - p) * 0.8);
      canvas.drawCircle(c, r, paint);
    }
  }

  @override
  bool shouldRepaint(_RipplePainter old) => old.t != t;
}

/// Two moving waves and rising bubbles: the screen "fills with water".
class _WaterPainter extends CustomPainter {
  _WaterPainter(this.t);
  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    void wave(double amp, double len, double phase, double top, Color color) {
      final path = Path()..moveTo(0, size.height);
      for (double x = 0; x <= size.width; x += 4) {
        final y =
            top + amp * math.sin((x / len) * 2 * math.pi + phase * 2 * math.pi);
        path.lineTo(x, y);
      }
      path
        ..lineTo(size.width, size.height)
        ..close();
      canvas.drawPath(
        path,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [color, color.withValues(alpha: 0.05)],
          ).createShader(Offset.zero & size),
      );
    }

    wave(
      10,
      size.width * 0.9,
      t * 2,
      size.height * 0.30,
      const Color(0xFF1E88E5).withValues(alpha: 0.35),
    );
    wave(
      14,
      size.width * 1.3,
      -t * 3,
      size.height * 0.42,
      const Color(0xFF42A5F5).withValues(alpha: 0.45),
    );

    // Bubbles: fixed lanes, each rising at its own speed.
    final bubble = Paint()..color = Colors.white.withValues(alpha: 0.35);
    for (var i = 0; i < 9; i++) {
      final lane = (i * 0.618034) % 1.0;
      final speed = 1 + (i % 3);
      final p = (t * speed + lane) % 1.0;
      final x =
          size.width * (0.06 + 0.88 * lane) +
          6 * math.sin((p + lane) * 4 * math.pi);
      final y = size.height * (1 - p);
      canvas.drawCircle(Offset(x, y), 2.0 + (i % 4), bubble);
    }
  }

  @override
  bool shouldRepaint(_WaterPainter old) => old.t != t;
}
