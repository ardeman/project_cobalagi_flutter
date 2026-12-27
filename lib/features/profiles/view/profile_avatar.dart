import 'package:cobalagi/core/entitlement/entitlement_cubit.dart';
import 'package:cobalagi/core/entitlement/plan.dart';
import 'package:cobalagi/features/profiles/data/avatar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// A player's avatar: its emoji on its colour. The emoji moves while the
/// family has the full plan, unless [still] or the device asks for reduced
/// motion.
class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({
    super.key,
    required this.avatar,
    this.size = 96,
    this.still = false,
  });

  final int avatar;
  final double size;
  final bool still;

  @override
  Widget build(BuildContext context) {
    final Avatar(:color, still: stillPicture, :moving) = Avatar.of(avatar);
    final moves =
        !still &&
        !MediaQuery.disableAnimationsOf(context) &&
        context.select<EntitlementCubit, bool>((c) => c.state == Plan.full);
    final picture = Image.asset(
      stillPicture,
      excludeFromSemantics: true,
      filterQuality: FilterQuality.medium,
    );
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        // Lit from the top left, like the planets on the map.
        gradient: RadialGradient(
          center: const Alignment(-0.4, -0.45),
          radius: 1.1,
          colors: [Color.lerp(color, Colors.white, 0.3)!, color],
        ),
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: SizedBox.square(
        dimension: size * 0.66,
        child: !moves
            ? picture
            // Its frames repaint only this picture.
            : RepaintBoundary(
                child: Image.asset(
                  moving,
                  excludeFromSemantics: true,
                  filterQuality: FilterQuality.medium,
                  // The still picture until the first frame is ready.
                  frameBuilder: (_, child, frame, _) =>
                      frame == null ? picture : child,
                  errorBuilder: (_, _, _) => picture,
                ),
              ),
      ),
    );
  }
}
