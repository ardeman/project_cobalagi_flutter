import 'dart:math';

import 'package:cobalagi/features/profiles/data/avatar.dart';
import 'package:flutter/material.dart';

import 'package:cobalagi/app/l10n/app_localizations.dart';
import 'package:cobalagi/core/widgets/name_text.dart';
import 'package:cobalagi/features/learning/view/concepts.dart';
import 'package:cobalagi/features/adventure_map/view/map_connections.dart';
import 'package:cobalagi/features/play/view/world/ink.dart';
import 'package:cobalagi/features/play/view/world/planet_piece.dart';
import 'package:cobalagi/features/play/view/world/world_theme.dart';
import 'package:cobalagi/features/story/view/ship_flight.dart';
import 'package:cobalagi/features/story/view/story_paint.dart';

/// One planet on the [SpaceMap]. (The code calls a concept's world an
/// island, as it began; children see planets.)
final class MapIsland {
  const MapIsland({
    required this.conceptId,
    required this.stars,
    required this.solvedLessons,
    required this.totalLessons,
    required this.current,
    required this.locked,
    this.unlocking = false,
  });

  final String conceptId;

  /// 0 to 3, as on the progress report.
  final int stars;
  final int solvedLessons;
  final int totalLessons;
  final bool current;
  final bool locked;

  /// Just reached: its lock and cloud lift away in a burst of stars.
  final bool unlocking;
}

/// Koba's ship flying from the planet at index [from] to the one at [to]
/// (the one opening), its tank filling from [fillFrom] to [fillTo].
final class MapFlight {
  const MapFlight({
    required this.from,
    required this.to,
    required this.fillFrom,
    required this.fillTo,
  });

  final int from;
  final int to;
  final double fillFrom;
  final double fillTo;
}

/// The adventure map: planets in a starry sky, joined by a dotted flight path
/// that winds left to right on wide screens and top to bottom (scrolling) on
/// narrow ones. Koba's ship, with the child's [emblem] on it, stands on the
/// current planet. Opening another planet flies the ship there first, and
/// it stays there until [SpaceMapState.flyHome] flies it back.
class SpaceMap extends StatefulWidget {
  const SpaceMap({
    super.key,
    required this.islands,
    required this.onOpen,
    this.emblem,
    this.padding = EdgeInsets.zero,
    this.flight,
    this.shipFill = 0,
    this.sky = true,
  });

  final List<MapIsland> islands;

  /// Room at the top and bottom kept clear of planets, for bars that float
  /// over the map; the sky still fills it.
  final EdgeInsets padding;

  /// The child's emblem, painted on Koba's ship ([StoryArt.emblem]).
  final Avatar? emblem;

  /// Opens an island's levels, once the ship has landed on it; never called
  /// for a locked island.
  final ValueChanged<String> onOpen;

  /// Set while a finished planet is celebrated: the opening planet waits
  /// for the ship to land before it bursts open.
  final MapFlight? flight;

  /// How full the tank of Koba's ship is, landed on the current planet.
  final double shipFill;

  /// Whether the map paints its own night sky; false lays the planets and
  /// paths over a sky painted behind it (across both halves of a
  /// half-folded phone, with no seam at the fold).
  final bool sky;

  @override
  State<SpaceMap> createState() => SpaceMapState();
}

class SpaceMapState extends State<SpaceMap> {
  /// Made on the first narrow layout, scrolled to the current island.
  ScrollController? _scroll;

  /// Made on the first short wide layout, scrolled to the current island.
  ScrollController? _sideScroll;

  /// The row's last (map width, view width), to recentre when it changes.
  (double, double)? _sideLayout;

  /// Whether the ship of [SpaceMap.flight] has landed.
  var _landed = false;

  /// The island the ship stands on, if not the current one: the last one
  /// the child opened.
  int? _shipAt;

  /// The ship's trip to an island the child opens, or back to the current
  /// one, then what to do once it lands.
  ({int from, int to, VoidCallback then})? _hop;

  int get _current => widget.islands.indexWhere((i) => i.current);

  /// Flies the ship to island [to] (from wherever it stands), then calls
  /// [then]; at once without animations, or when it is already there.
  void _flyTo(int to, VoidCallback then) {
    if (_hop != null) return;
    final from = _shipAt ?? _current;
    if (from == to || from < 0 || MediaQuery.disableAnimationsOf(context)) {
      setState(() => _shipAt = to);
      then();
      return;
    }
    setState(() => _hop = (from: from, to: to, then: then));
  }

  void _hopLanded() {
    final hop = _hop;
    if (hop == null) return;
    setState(() {
      _hop = null;
      _shipAt = hop.to;
    });
    hop.then();
  }

  /// Flies the ship back to the current planet from the one the child last
  /// opened, then calls [then] (the map's Play).
  void flyHome(VoidCallback then) =>
      _current < 0 ? then() : _flyTo(_current, then);

  @override
  void didUpdateWidget(SpaceMap oldWidget) {
    super.didUpdateWidget(oldWidget);
    // The map stays open under the puzzles, so a later planet's flight must
    // not find the last one landed: its ship would already be parked.
    if (widget.flight?.from != oldWidget.flight?.from) _landed = false;
    // A celebration flies from the finished planet and stays on the next.
    if (widget.flight != null && oldWidget.flight == null) {
      _shipAt = null;
      _hop = null;
    }
  }

  @override
  void dispose() {
    _scroll?.dispose();
    _sideScroll?.dispose();
    super.dispose();
  }

  /// Distance between island centres on phones, in island sizes.
  static const _rowStep = 1.75;

  VoidCallback? _open(int i) => widget.islands[i].locked
      ? null
      : () => _flyTo(i, () => widget.onOpen(widget.islands[i].conceptId));

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final width = constraints.maxWidth;
      final pad = widget.padding;
      // The height islands may use, between the bars.
      final room = max(0.0, constraints.maxHeight - pad.vertical);
      final wide = width > room * 1.1;
      // The width islands may use upright, clear of the side insets (the
      // iPhone Duo's status bar on its side edge).
      final across = max(0.0, width - pad.horizontal);
      final n = widget.islands.length;
      // Short and wide (phones held sideways): two rows would crush the
      // islands, so they sit in one row and the sea scrolls sideways.
      final row = wide && room < 420;
      // Island size: as big as fits, but not huge on large tablets, and
      // never squeezed below a comfortable size to fit them all: the sea
      // scrolls sideways instead.
      final size = row
          ? (room / 2.1).clamp(56.0, 150.0).toDouble()
          : wide
          ? min(
              room * 0.24,
              max(width / (max(n, 1) * 2.2), 104.0),
            ).clamp(72.0, 170.0).toDouble()
          : min(across * 0.3, 150.0).clamp(72.0, 150.0).toDouble();
      // Wide zigzag: islands spread over the screen, at least 1.8 sizes
      // apart, with 13% of the screen as a margin at each end.
      final step = n < 2
          ? 0.0
          : max(width * 0.74 / (n - 1), size * 1.8).toDouble();
      final mapWidth = row
          ? max(width, size * 2.6 + max(n - 1, 0) * size * 2.2)
          : wide
          ? max(width, step * (n - 1) + width * 0.26)
          : width;
      final height = wide
          ? constraints.maxHeight
          : max(
              constraints.maxHeight,
              pad.vertical + size * 1.45 + max(n - 1, 0) * size * _rowStep,
            );
      final centres = [
        for (var i = 0; i < n; i++)
          row
              ? Offset(
                  mapWidth / 2 + (i - (n - 1) / 2) * size * 2.2,
                  // Centred between the bars: island and label, ~1.9 sizes.
                  pad.top + max(0.0, (room - size * 1.9) / 2) + size * 0.95,
                )
              : wide
              ? Offset(
                  n == 1
                      ? width / 2
                      : (mapWidth - step * (n - 1)) / 2 + i * step,
                  pad.top + room * (i.isEven ? 0.36 : 0.64),
                )
              : Offset(
                  // An island and its label are two sizes wide: all on
                  // screen, clear of the side insets.
                  (pad.left + across * (i.isEven ? 0.27 : 0.73))
                      .clamp(
                        pad.left + min(size, across / 2),
                        width - pad.right - min(size, across / 2),
                      )
                      .toDouble(),
                  pad.top + size * 1.1 + i * size * _rowStep,
                ),
      ];
      final flight = MediaQuery.disableAnimationsOf(context)
          ? null
          : widget.flight;
      // The path is bright up to the furthest island the child can open.
      final reached = widget.islands.lastIndexWhere((i) => !i.locked);

      final current = widget.islands.indexWhere((i) => i.current);
      final hop = flight == null ? _hop : null;
      final shipAt = switch (_shipAt) {
        final i? when i < n => i,
        _ => current,
      };
      final map = SizedBox(
        width: mapWidth,
        height: height,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // Its own layer: the sky is costly (hundreds of stars, glowing
            // clouds) and must not repaint whenever something on the map
            // animates, such as a planet opening.
            Positioned.fill(
              child: RepaintBoundary(
                child: CustomPaint(
                  painter: _SkyPainter(
                    sky: widget.sky,
                    reached: reached,
                    paths: mapConnections(
                      centres: centres,
                      islandSize: size,
                      wide: wide,
                    ),
                  ),
                ),
              ),
            ),
            for (var i = 0; i < n; i++) ...[
              Positioned(
                left: centres[i].dx - size,
                top: centres[i].dy - size * 0.85,
                width: size * 2,
                child: _Celebrated(
                  active: widget.islands[i].unlocking,
                  started: flight == null || _landed,
                  size: size,
                  child: _Island(
                    island: widget.islands[i],
                    size: size,
                    // Phones show the label beside the island instead.
                    label: wide,
                    onTap: _open(i),
                  ),
                ),
              ),
              if (!wide)
                // Beside the island, on the side away from the screen edge,
                // so the path runs straight from shore to shore.
                Positioned(
                  top: centres[i].dy - size * 0.6,
                  height: size,
                  left: i.isEven ? centres[i].dx + size * 0.8 + 4 : 12,
                  right: i.isEven ? 12 : width - centres[i].dx + size * 0.8 + 4,
                  child: Align(
                    alignment: i.isEven
                        ? Alignment.centerLeft
                        : Alignment.centerRight,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: _IslandLabel(
                        island: widget.islands[i],
                        size: size,
                        onTap: _open(i),
                      ),
                    ),
                  ),
                ),
            ],
            // Koba's ship, landed on the current planet once it is there,
            // or on the one the child last opened.
            if (shipAt >= 0 && hop == null && (flight == null || _landed))
              Positioned.fill(
                child: ParkedShip(
                  centre: centres[shipAt],
                  islandSize: size,
                  fill: widget.shipFill,
                  emblem: widget.emblem,
                ),
              ),
            if (flight != null)
              // Keyed: the parked ship appears before it on landing, and
              // must not take over its place and start a second flight.
              Positioned.fill(
                key: const ValueKey('flight'),
                child: ShipFlight(
                  from: centres[flight.from],
                  to: centres[flight.to],
                  islandSize: size,
                  fillFrom: flight.fillFrom,
                  fillTo: flight.fillTo,
                  onLanded: () => setState(() => _landed = true),
                  emblem: widget.emblem,
                ),
              ),
            if (hop != null)
              Positioned.fill(
                key: ValueKey(('hop', hop.from, hop.to)),
                child: ShipFlight.hop(
                  from: centres[hop.from],
                  to: centres[hop.to],
                  islandSize: size,
                  fill: widget.shipFill,
                  onLanded: _hopLanded,
                  emblem: widget.emblem,
                ),
              ),
          ],
        ),
      );
      if (row || mapWidth > width) {
        // Start with the current island in the middle, and again whenever
        // the layout changes (rotating, or the first real size).
        final double offset = current < 0
            ? 0
            : (centres[current].dx - width / 2)
                  .clamp(0.0, max(0.0, mapWidth - width))
                  .toDouble();
        final controller = _sideScroll ??= ScrollController(
          initialScrollOffset: offset,
        );
        if (_sideLayout != (mapWidth, width)) {
          _sideLayout = (mapWidth, width);
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (controller.hasClients) controller.jumpTo(offset);
          });
        }
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          controller: controller,
          child: map,
        );
      }
      if (wide) return map;
      // Narrow screens scroll; start with the current island in view.
      final double offset = current < 0
          ? 0
          : (centres[current].dy - pad.top - room / 2)
                .clamp(0.0, max(0.0, height - constraints.maxHeight))
                .toDouble();
      return SingleChildScrollView(
        controller: _scroll ??= ScrollController(initialScrollOffset: offset),
        child: map,
      );
    },
  );
}

/// The night sky, its stars and glowing clouds, and the dotted flight path
/// between planets.
/// The map's starry sky alone, with no planets or paths (the first visit's
/// welcome).
/// One planet as the map draws it, with Koba's ship landed on it as on the
/// map ([ParkedShip]): its tank [fill] full, the child's [emblem] on its
/// hull. Sized to fit, centred.
class LandedPlanet extends StatelessWidget {
  const LandedPlanet({
    super.key,
    required this.concept,
    required this.fill,
    this.emblem,
  });

  final String concept;
  final double fill;
  final Avatar? emblem;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      // The map's layout around an island's centre: the planet from 0.8
      // sizes above it to 0.1 below, the ship's top 1.2 sizes above it and
      // its side a size to the right.
      final size = min(box.maxWidth / 2.1, box.maxHeight / 1.4);
      final centre = Offset(
        box.maxWidth / 2 - size * 0.12,
        box.maxHeight / 2 + size * 0.55,
      );
      return Stack(
        children: [
          Positioned(
            left: centre.dx - size * 0.75,
            top: centre.dy - size * 0.8,
            child: CustomPaint(
              size: Size(size * 1.5, size * 0.9),
              painter: _PlanetPiece(
                concept: concept,
                locked: false,
                current: false,
              ),
            ),
          ),
          Positioned.fill(
            child: ParkedShip(
              centre: centre,
              islandSize: size,
              fill: fill,
              emblem: emblem,
            ),
          ),
        ],
      );
    },
  );
}

class SpaceSky extends StatelessWidget {
  const SpaceSky({super.key});

  @override
  Widget build(BuildContext context) => RepaintBoundary(
    child: CustomPaint(
      painter: _SkyPainter(paths: const [], reached: 0),
      size: Size.infinite,
    ),
  );
}

class _SkyPainter extends CustomPainter {
  _SkyPainter({required this.paths, required this.reached, this.sky = true});

  /// The background, clouds and stars; false paints only the paths.
  final bool sky;

  /// Where the path leaves one island and reaches the next.
  final List<Path> paths;
  final int reached;

  @override
  void paint(Canvas canvas, Size size) {
    if (sky) _paintSky(canvas, size);
    _paintPaths(canvas, size);
  }

  void _paintSky(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRect(
      rect,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF1A1F4E), Color(0xFF2B2468), Color(0xFF3B2A78)],
        ).createShader(rect),
    );

    final random = Random(7);
    // Soft glowing clouds of colour (nebulas), far away.
    final clouds = (size.width * size.height / 260000).round().clamp(2, 8);
    for (var i = 0; i < clouds; i++) {
      final at = Offset(
        random.nextDouble() * size.width,
        random.nextDouble() * size.height,
      );
      final radius = 120.0 + random.nextDouble() * 160;
      final tint = const [
        Color(0xFF8E6CFF),
        Color(0xFF3FC5E8),
        Color(0xFFFF7AB6),
      ][i % 3];
      canvas.drawCircle(
        at,
        radius,
        Paint()
          ..shader = RadialGradient(
            colors: [tint.withValues(alpha: 0.22), tint.withValues(alpha: 0)],
          ).createShader(Rect.fromCircle(center: at, radius: radius)),
      );
    }

    // Stars: dots scattered at fixed places, a few bigger ones sparkling.
    final stars = (size.width * size.height / 5000).round().clamp(40, 400);
    for (var i = 0; i < stars; i++) {
      final at = Offset(
        random.nextDouble() * size.width,
        random.nextDouble() * size.height,
      );
      final bright = random.nextDouble();
      if (i % 23 == 0) {
        final r = 5.0 + bright * 4;
        final sparkle = Path()
          ..moveTo(at.dx, at.dy - r)
          ..quadraticBezierTo(at.dx, at.dy, at.dx + r, at.dy)
          ..quadraticBezierTo(at.dx, at.dy, at.dx, at.dy + r)
          ..quadraticBezierTo(at.dx, at.dy, at.dx - r, at.dy)
          ..quadraticBezierTo(at.dx, at.dy, at.dx, at.dy - r);
        canvas.drawPath(sparkle, Paint()..color = const Color(0xFFFFF3C4));
      } else {
        canvas.drawCircle(
          at,
          0.8 + bright * 1.4,
          Paint()..color = Colors.white.withValues(alpha: 0.35 + bright * 0.55),
        );
      }
    }
  }

  void _paintPaths(Canvas canvas, Size size) {
    // The flight path: dots along a gentle curve from planet to planet.
    for (var i = 0; i < paths.length; i++) {
      final path = paths[i];
      final unlocked = i + 1 <= reached;
      final color = unlocked
          ? const Color(0xFFFFE07A)
          : const Color(0xFFE6E9FF).withValues(alpha: 0.35);
      canvas.drawPath(
        path,
        Paint()
          ..color = color.withValues(alpha: unlocked ? 0.18 : 0.08)
          ..style = PaintingStyle.stroke
          ..strokeWidth = unlocked ? 12 : 8
          ..strokeCap = StrokeCap.round,
      );
      for (final metric in path.computeMetrics()) {
        final count = max(2, (metric.length / 18).round());
        for (var dot = 0; dot < count; dot++) {
          final distance = metric.length * (dot + 0.5) / count;
          final at = metric.getTangentForOffset(distance)!.position;
          if (unlocked) {
            canvas.drawCircle(
              at + const Offset(0, 1.5),
              5,
              Paint()..color = const Color(0xFFFFC83D).withValues(alpha: 0.25),
            );
          }
          canvas.drawCircle(at, unlocked ? 4.5 : 3.2, Paint()..color = color);
          if (unlocked) {
            canvas.drawCircle(
              at - const Offset(1, 1),
              1.4,
              Paint()..color = Colors.white.withValues(alpha: 0.8),
            );
          }
        }
      }
    }
  }

  @override
  bool shouldRepaint(_SkyPainter old) =>
      old.reached != reached || old.paths != paths || old.sky != sky;
}

/// A planet with the concept's emblem, its stars, name and levels.
class _Island extends StatelessWidget {
  const _Island({
    required this.island,
    required this.size,
    required this.onTap,
    this.label = true,
  });

  final MapIsland island;
  final double size;
  final VoidCallback? onTap;

  /// Stars, name and lessons below the island; phones place an
  /// [_IslandLabel] beside it instead.
  final bool label;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locked = island.locked;
    final color = locked
        ? const Color(0xFF8A90B4)
        : conceptColor(island.conceptId);
    final badge = size * 0.46;
    return Semantics(
      button: !locked,
      label: conceptName(l10n, island.conceptId),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          canRequestFocus: !locked,
          borderRadius: BorderRadius.circular(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: size * 1.6,
                height: size * 1.05,
                child: Stack(
                  alignment: Alignment.bottomCenter,
                  clipBehavior: Clip.none,
                  children: [
                    // A piece of the planet floating in space, like its
                    // puzzle board.
                    Positioned(
                      bottom: size * 0.1,
                      child: CustomPaint(
                        size: Size(size * 1.5, size * 0.9),
                        painter: _PlanetPiece(
                          concept: island.conceptId,
                          locked: locked,
                          current: island.current,
                        ),
                      ),
                    ),
                    // The concept's emblem stands on it, in its colour.
                    Positioned(
                      bottom: size * 0.36,
                      child: Container(
                        width: badge,
                        height: badge,
                        decoration: BoxDecoration(
                          gradient: RadialGradient(
                            center: const Alignment(-0.4, -0.45),
                            radius: 1.1,
                            colors: [
                              Color.lerp(color, Colors.white, 0.35)!,
                              color,
                              Color.lerp(color, Colors.black, 0.25)!,
                            ],
                            stops: const [0, 0.55, 1],
                          ),
                          shape: BoxShape.circle,
                          border: Border.all(
                            width: badge * 0.07,
                            color: island.current
                                ? const Color(0xFFFFD54F)
                                : Colors.white,
                          ),
                          boxShadow: const [
                            BoxShadow(color: ink, spreadRadius: 1.5),
                          ],
                        ),
                        child: Icon(
                          locked
                              ? Icons.lock_rounded
                              : conceptIcon(island.conceptId),
                          size: badge * 0.55,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    // Space dust over planets the child can't reach yet.
                    if (locked)
                      Positioned(
                        bottom: size * 0.5,
                        right: size * 0.1,
                        child: Icon(
                          Icons.cloud_rounded,
                          size: size * 0.5,
                          color: Colors.white.withValues(alpha: 0.9),
                        ),
                      ),
                  ],
                ),
              ),
              if (label) ...[
                SizedBox(height: size * 0.04),
                _IslandLabel(island: island, size: size),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// An island's stars, name and solved lessons.
class _IslandLabel extends StatelessWidget {
  const _IslandLabel({required this.island, required this.size, this.onTap});

  final MapIsland island;
  final double size;

  /// Set when the label stands apart from its island, so it opens it too.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textStyle = Theme.of(context).textTheme.titleMedium?.copyWith(
      fontWeight: FontWeight.w800,
      color: Colors.white,
      shadows: const [Shadow(color: Color(0xAA0B0D2A), blurRadius: 6)],
    );
    final column = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < 3; i++)
              Icon(
                i < island.stars
                    ? Icons.star_rounded
                    : Icons.star_outline_rounded,
                size: size * 0.2,
                color: const Color(0xFFFFC83D),
                shadows: const [Shadow(color: Colors.black26, blurRadius: 2)],
              ),
          ],
        ),
        NameText(
          conceptName(l10n, island.conceptId),
          textAlign: TextAlign.center,
          style: textStyle,
        ),
        Text(
          '${island.solvedLessons}/${island.totalLessons}',
          style: textStyle?.copyWith(
            fontSize: (textStyle.fontSize ?? 16) * 0.85,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
    if (onTap == null) return column;
    // The island itself carries the name for screen readers.
    return ExcludeSemantics(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: column,
      ),
    );
  }
}

/// A planet on the map: a piece of its surface floating in space, as on its
/// puzzle board, with two of its obstacles. Planets the child can't reach
/// yet are grey; the current one glows.
class _PlanetPiece extends CustomPainter {
  const _PlanetPiece({
    required this.concept,
    required this.locked,
    required this.current,
  });

  final String concept;
  final bool locked;
  final bool current;

  @override
  void paint(Canvas canvas, Size size) {
    final theme = WorldTheme.forConcept(concept);
    Color grey(Color c) =>
        locked ? Color.lerp(c, const Color(0xFF8A90B4), 0.7)! : c;
    final w = size.width;
    final top = Rect.fromLTWH(w * 0.04, size.height * 0.3, w * 0.92, w * 0.4);
    final unit = w * 0.16;
    paintPlanetPiece(
      canvas,
      top,
      ground: grey(theme.ground),
      side: grey(theme.groundSide),
      decor: theme.decor,
      unit: unit,
      depth: w * 0.11,
      squash: 0.7,
      seed: concept.codeUnits.fold(0, (a, b) => (a * 31 + b) & 0xFFFF),
      glow: current ? const Color(0xCCFFD54F) : null,
    );
    if (locked) return;
    // At the back, either side of the emblem; Koba's ship stands on the
    // right of the current planet instead.
    for (final (fx, fy, scale, seed) in [
      (0.17, 0.42, 1.0, 1),
      if (!current) (0.84, 0.5, 0.8, 2),
    ]) {
      paintObstacle(
        canvas,
        theme.obstacle,
        Offset(top.left + top.width * fx, top.top + top.height * fy),
        unit * 1.4 * scale,
        seed: seed,
      );
    }
  }

  @override
  bool shouldRepaint(_PlanetPiece old) =>
      old.concept != concept || old.locked != locked || old.current != current;
}

/// The opening of a newly reached island: the island bounces in while its
/// lock and cloud lift away and golden stars burst around it. Shown still,
/// at its end, when the device asks for less motion.
class _Celebrated extends StatelessWidget {
  const _Celebrated({
    required this.active,
    required this.size,
    required this.child,
    this.started = true,
  });

  final bool active;

  /// False while it waits, still locked, for Koba's ship to land.
  final bool started;
  final double size;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (!active || MediaQuery.disableAnimationsOf(context)) return child;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: started ? 1 : 0),
      duration: const Duration(milliseconds: 2200),
      builder: (context, t, child) {
        // The island bounces up to full size in the first half.
        final grow = Curves.elasticOut.transform(min(1, t * 2));
        // The lock and cloud lift away early; the stars spread and fade.
        final lift = Curves.easeOut.transform(min(1, t * 1.6));
        final burst = Curves.easeOutCubic.transform(t);
        final emblemTop = size * 0.05;
        return Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.topCenter,
          children: [
            Transform.scale(
              scale: 0.7 + 0.3 * grow,
              alignment: Alignment.bottomCenter,
              child: child,
            ),
            for (var k = 0; k < 10; k++)
              Positioned(
                top:
                    emblemTop +
                    size * 0.35 +
                    sin(k * 2 * pi / 10) * size * (0.2 + 0.9 * burst),
                left:
                    size +
                    cos(k * 2 * pi / 10) * size * (0.2 + 1.0 * burst) -
                    size * 0.1,
                child: Opacity(
                  opacity: (1 - burst).clamp(0, 1),
                  child: Icon(
                    Icons.star_rounded,
                    size: size * 0.2,
                    color: const Color(0xFFFFC83D),
                  ),
                ),
              ),
            Positioned(
              top: emblemTop - size * 0.9 * lift,
              child: Opacity(
                opacity: (1 - lift).clamp(0, 1),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Icon(
                      Icons.cloud_rounded,
                      size: size * 0.9,
                      color: Colors.white,
                    ),
                    Icon(
                      Icons.lock_rounded,
                      size: size * 0.32,
                      color: Colors.blueGrey,
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
      child: child,
    );
  }
}
