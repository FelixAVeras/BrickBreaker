import 'package:material_ui/material_ui.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

class OverlayBanner extends StatelessWidget {
  const OverlayBanner({
    super.key,
    required this.title,
    required this.subtitle,
    required this.buttonLabel,
    required this.onAction,
    this.score,
  });

  final String title;
  final String subtitle;
  final String buttonLabel;
  final VoidCallback onAction;
  final int? score;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final isCompact = screenWidth < 600;

    final double titleSize = isCompact ? 22 : 30;
    final double subtitleSize = isCompact ? 15 : 17;
    final double buttonSize = isCompact ? 15 : 17;

    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: isCompact ? screenWidth * 0.88 : 500,
        ),
        child: Card(
          elevation: 12,
          color: const Color(0xfffdfaf2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
            side: const BorderSide(color: Color(0xff1e6091), width: 2.5),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isCompact ? 22 : 32,
              vertical: isCompact ? 26 : 34,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.pressStart2p(
                    fontSize: titleSize,
                    height: 1.35,
                    color: const Color(0xff184e77),
                  ),
                )
                    .animate()
                    .fadeIn(duration: 240.ms)
                    .scale(
                      begin: const Offset(0.92, 0.92),
                      end: const Offset(1, 1),
                      curve: Curves.easeOutBack,
                    ),
                if (score != null) ...[
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xffa9d6e5).withValues(alpha: 0.45),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      'Puntaje final: $score',
                      style: GoogleFonts.nunito(
                        fontSize: isCompact ? 16 : 18,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xff184e77),
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 14),
                Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.nunito(
                    fontSize: subtitleSize,
                    fontWeight: FontWeight.w600,
                    height: 1.45,
                    color: const Color(0xff2b4c59),
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: FilledButton.icon(
                    onPressed: onAction,
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xff1e6091),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    icon: const Icon(Icons.play_arrow_rounded, size: 26),
                    label: Text(
                      buttonLabel,
                      style: GoogleFonts.pressStart2p(
                        fontSize: buttonSize,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}