import 'package:brick_breaker/src/brick_breaker.dart';
import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:material_ui/material_ui.dart';


class Bat extends PositionComponent
    with CollisionCallbacks, HasGameReference<BrickBreaker> {
  Bat({
    required this.cornerRadius,
    required super.position,
    required super.size,
  }) : super(anchor: Anchor.center, children: [RectangleHitbox()]);

  final Radius cornerRadius;

  final _paint = Paint()
    ..color = const Color(0xff1e6091)
    ..style = PaintingStyle.fill;

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    canvas.drawRRect(
      RRect.fromRectAndCorners(
        Offset.zero & size.toSize(),
        topLeft: cornerRadius,
        topRight: cornerRadius,
        bottomLeft: cornerRadius,
        bottomRight: cornerRadius,
      ),
      _paint,
    );
  }

  void moveBy(double dx) {
    position.x = (position.x + dx).clamp(size.x / 2, game.width - size.x / 2);
  }
}