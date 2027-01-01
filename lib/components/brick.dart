import 'package:brick_breaker/components/ball.dart';
import 'package:brick_breaker/src/brick_breaker.dart';
import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:material_ui/material_ui.dart';

import 'package:brick_breaker/src/config.dart';

class Brick extends RectangleComponent
    with CollisionCallbacks, HasGameReference<BrickBreaker> {
  Brick({
    required super.position,
    required Color color,
  }) : super(
          size: Vector2(brickWidth, brickHeight),
          anchor: Anchor.center,
          paint: Paint()
            ..color = color
            ..style = PaintingStyle.fill,
          children: [RectangleHitbox()],
        );

  @override
  void onCollisionStart(
    Set<Vector2> intersectionPoints,
    PositionComponent other,
  ) {
    super.onCollisionStart(intersectionPoints, other);
    if (other is! Ball) return;

    removeFromParent();
    game.score.value += 1;

    // Verifica si era el último ladrillo activo
    final remainingBricks = game.world.children.query<Brick>().length - 1;
    if (remainingBricks <= 0) {
      game.playState = PlayState.won;
      game.world.removeAll(game.world.children.query<Ball>());
    }
  }
}