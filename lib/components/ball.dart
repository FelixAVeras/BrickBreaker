import 'dart:math' as math;

import 'package:brick_breaker/src/brick_breaker.dart';
import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:material_ui/material_ui.dart';

import 'bat.dart';
import 'brick.dart';
import 'play_area.dart';

class Ball extends CircleComponent
    with CollisionCallbacks, HasGameReference<BrickBreaker> {
  Ball({
    required this.velocity,
    required super.position,
    required double radius,
    required this.difficultyModifier,
  }) : super(
          radius: radius,
          anchor: Anchor.center,
          paint: Paint()
            ..color = const Color(0xff1e6091)
            ..style = PaintingStyle.fill,
          children: [CircleHitbox()],
        );

  final Vector2 velocity;
  final double difficultyModifier;

  @override
  void update(double dt) {
    super.update(dt);
    position += velocity * dt;

    // Si cae por debajo del área jugable, termina la partida
    if (position.y - radius > game.height) {
      game.playState = PlayState.gameOver;
      removeFromParent();
    }
  }

  @override
  void onCollisionStart(
    Set<Vector2> intersectionPoints,
    PositionComponent other,
  ) {
    super.onCollisionStart(intersectionPoints, other);

    if (other is PlayArea) {
      final point = intersectionPoints.first;
      if (point.y <= 0) {
        velocity.y = -velocity.y;
      } else if (point.x <= 0) {
        velocity.x = velocity.x.abs();
      } else if (point.x >= game.width) {
        velocity.x = -velocity.x.abs();
      }
    } else if (other is Bat) {
      // Rebote angular proporcional al impacto respecto al centro de la paleta
      final hitOffset = (position.x - other.position.x) / (other.size.x / 2);
      final clampedOffset = hitOffset.clamp(-1.0, 1.0);
      final speed = (velocity.length * difficultyModifier).clamp(450.0, 1650.0);
      final bounceAngle = clampedOffset * 1.05; // ~60 grados máx.

      velocity
        ..x = speed * math.sin(bounceAngle)
        ..y = -speed * math.cos(bounceAngle).abs();
    } else if (other is Brick) {
      final point = intersectionPoints.first;
      if (position.y < other.position.y - other.size.y / 2) {
        velocity.y = -velocity.y.abs();
      } else if (position.y > other.position.y + other.size.y / 2) {
        velocity.y = velocity.y.abs();
      } else if (point.x < other.position.x) {
        velocity.x = -velocity.x.abs();
      } else if (point.x > other.position.x) {
        velocity.x = velocity.x.abs();
      }
      velocity.scale(difficultyModifier);
    }
  }
}