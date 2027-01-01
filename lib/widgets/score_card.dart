import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class ScoreCard extends StatelessWidget {
  const ScoreCard({
    super.key,
    required this.score,
  });

  final ValueNotifier<int> score;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: score,
      builder: (context, value, _) {
        return Card(
          elevation: 4,
          color: Colors.white.withValues(alpha: 0.92),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.bolt_rounded,
                  color: Color(0xff1e6091),
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  'SCORE: $value',
                  key: ValueKey<int>(value),
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: const Color(0xff184e77),
                      ),
                )
                    .animate(key: ValueKey<int>(value))
                    .scale(
                      begin: const Offset(1.0, 1.0),
                      end: const Offset(1.18, 1.18),
                      duration: 140.ms,
                      curve: Curves.easeOut,
                    )
                    .then()
                    .scale(
                      begin: const Offset(1.18, 1.18),
                      end: const Offset(1.0, 1.0),
                      duration: 160.ms,
                    ),
              ],
            ),
          ),
        );
      },
    );
  }
}