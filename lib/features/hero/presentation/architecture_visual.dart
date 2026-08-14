import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../core/theme/theme_cubit.dart';
import '../../../core/widgets/app_icon.dart';

class ArchitectureVisual extends StatefulWidget {
  const ArchitectureVisual({super.key});

  @override
  State<ArchitectureVisual> createState() => _ArchitectureVisualState();
}

class _ArchitectureVisualState extends State<ArchitectureVisual> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeCubit>().isDark;
    final accent = isDark ? const Color(0xFF00F2FE) : const Color(0xFF2563EB);

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final angle = _controller.value * 2 * math.pi;

        return AspectRatio(
          aspectRatio: 1.0,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Outer Glowing Circuit Ring
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: accent.withOpacity(0.15),
                    width: 2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: accent.withOpacity(0.1),
                      blurRadius: 30,
                      spreadRadius: 5,
                    )
                  ],
                ),
              ),

              // Central Hub (Flutter Engine Node)
              Container(
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    colors: [Color(0xFF00F2FE), Color(0xFF4FACFE)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF00F2FE).withOpacity(0.5),
                      blurRadius: 25,
                      spreadRadius: 2,
                    )
                  ],
                ),
                child: const Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AppIcon(
                      FontAwesomeIcons.flutter,
                      size: 42,
                      color: Color(0xFF090D16),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'FLUTTER 3.x',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF090D16),
                        letterSpacing: 1.0,
                      ),
                    ),
                  ],
                ),
              ),

              // Orbiting Architecture Nodes
              _buildOrbitingNode(
                label: 'Clean Arch',
                icon: FontAwesomeIcons.layerGroup,
                angle: angle,
                radiusRatio: 0.38,
                isDark: isDark,
              ),
              _buildOrbitingNode(
                label: 'BLoC / Cubit',
                icon: FontAwesomeIcons.cubes,
                angle: angle + (math.pi / 3),
                radiusRatio: 0.38,
                isDark: isDark,
              ),
              _buildOrbitingNode(
                label: 'Firebase',
                icon: FontAwesomeIcons.fire,
                angle: angle + (2 * math.pi / 3),
                radiusRatio: 0.38,
                isDark: isDark,
              ),
              _buildOrbitingNode(
                label: 'REST APIs',
                icon: FontAwesomeIcons.networkWired,
                angle: angle + math.pi,
                radiusRatio: 0.38,
                isDark: isDark,
              ),
              _buildOrbitingNode(
                label: 'Dart 3.x',
                icon: FontAwesomeIcons.codeBranch,
                angle: angle + (4 * math.pi / 3),
                radiusRatio: 0.38,
                isDark: isDark,
              ),
              _buildOrbitingNode(
                label: 'Responsive UI',
                icon: FontAwesomeIcons.mobileScreenButton,
                angle: angle + (5 * math.pi / 3),
                radiusRatio: 0.38,
                isDark: isDark,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildOrbitingNode({
    required String label,
    required dynamic icon,
    required double angle,
    required double radiusRatio,
    required bool isDark,
  }) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final radius = constraints.maxWidth * radiusRatio;
        final x = radius * math.cos(angle);
        final y = radius * math.sin(angle);
        final accent = isDark ? const Color(0xFF00F2FE) : const Color(0xFF2563EB);

        return Transform.translate(
          offset: Offset(x, y),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1E293B) : const Color(0xFFFFFFFF),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: accent.withOpacity(0.5), width: 1.5),
              boxShadow: [
                BoxShadow(
                  color: accent.withOpacity(0.2),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                )
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppIcon(icon, size: 14, color: accent),
                const SizedBox(width: 6),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: isDark ? Colors.white : const Color(0xFF0F172A),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
