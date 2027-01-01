import 'dart:ui';

import 'package:brick_breaker/src/brick_breaker.dart';
import 'package:brick_breaker/widgets/overlay_banner.dart';
import 'package:brick_breaker/widgets/score_card.dart';
import 'package:flame/game.dart';
import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:brick_breaker/src/config.dart';

class GameApp extends StatefulWidget {
  const GameApp({super.key});

  @override
  State<GameApp> createState() => _GameAppState();
}

class _GameAppState extends State<GameApp> {
  late final BrickBreaker game;

  @override
  void initState() {
    super.initState();
    game = BrickBreaker();
  }

  @override
  Widget build(BuildContext context) {
    final baseTheme = ThemeData(
      useMaterial3: true,
      colorSchemeSeed: const Color(0xff1e6091),
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: baseTheme.copyWith(
        textTheme: GoogleFonts.pressStart2pTextTheme(baseTheme.textTheme),
      ),
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xffa9d6e5), Color(0xfff2e8cf)],
            ),
          ),
          child: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ScoreCard(score: game.score),
                      IconButton.filledTonal(
                        tooltip: 'Reiniciar',
                        onPressed: game.startGame,
                        icon: const Icon(Icons.refresh_rounded),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: _FoldableGameViewport(
                    game: game,
                    overlayBuilderMap: {
                      PlayState.welcome.name: (context, g) => OverlayBanner(
                            title: 'BREAKOUT',
                            subtitle: 'Arrastra la paleta con el dedo para romper los ladrillos.',
                            buttonLabel: 'JUGAR',
                            onAction: g.startGame,
                          ),
                      PlayState.gameOver.name: (context, g) => OverlayBanner(
                            title: 'GAME OVER',
                            subtitle: 'La pelota se escapó. ¿Listo para otro intento?',
                            buttonLabel: 'REINTENTAR',
                            onAction: g.startGame,
                          ),
                      PlayState.won.name: (context, g) => OverlayBanner(
                            title: '¡GANASTE!',
                            subtitle: 'Limpiaste todo el tablero.',
                            buttonLabel: 'JUGAR DE NUEVO',
                            onAction: g.startGame,
                          ),
                    },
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

class _FoldableGameViewport extends StatelessWidget {
  const _FoldableGameViewport({
    required this.game,
    required this.overlayBuilderMap,
  });

  final BrickBreaker game;
  final Map<String, Widget Function(BuildContext, BrickBreaker)> overlayBuilderMap;

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final hingeBounds = media.displayFeatures
        .where(
          (f) =>
              f.type == DisplayFeatureType.hinge ||
              f.type == DisplayFeatureType.fold,
        )
        .map((f) => f.bounds)
        .firstOrNull;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isBookOpen = constraints.maxWidth > constraints.maxHeight * 0.85;
        final targetAspect = gameWidth / gameHeight;

        final double boardHeight = constraints.maxHeight;
        final double boardWidth = isBookOpen
            ? (boardHeight * targetAspect).clamp(0, constraints.maxWidth * 0.68)
            : constraints.maxWidth;

        return Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(
              width: boardWidth,
              height: boardHeight,
              child: FittedBox(
                fit: BoxFit.contain,
                child: SizedBox(
                  width: gameWidth,
                  height: gameHeight,
                  child: GameWidget<BrickBreaker>(
                    game: game,
                    overlayBuilderMap: overlayBuilderMap,
                    initialActiveOverlays: [PlayState.welcome.name],
                  ),
                ),
              ),
            ),
            if (hingeBounds != null && isBookOpen)
              IgnorePointer(
                child: Align(
                  alignment: Alignment.center,
                  child: Container(
                    width: hingeBounds.width.clamp(2, 16),
                    height: constraints.maxHeight,
                    color: Colors.black.withValues(alpha: 0.22),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}