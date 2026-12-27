import 'dart:math';

import 'package:flutter/material.dart';
import 'package:cobalagi/core/gamepad/gamepad_shortcut.dart';
import 'package:cobalagi/core/gamepad/pad_input.dart';
import 'package:cobalagi/core/widgets/centered_scroll_view.dart';
import 'package:cobalagi/core/widgets/glass_surface.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../core/responsive/window_class.dart';
import '../../learning/cubit/learning_cubit.dart';
import '../../learning/view/concepts.dart';
import 'package:cobalagi/core/widgets/glass_app_bar.dart';
import 'package:cobalagi/core/widgets/name_text.dart';
import 'package:cobalagi/features/play/view/puzzle_stars.dart';

/// One island's levels. Levels already played can be replayed for fun; the
/// rest open as the adventure reaches them.
class IslandScreen extends StatelessWidget {
  const IslandScreen({
    super.key,
    required this.profileId,
    required this.conceptId,
  });

  final int profileId;
  final String conceptId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cubit = context.watch<LearningCubit>();
    final learner = cubit.state.learner;
    if (learner == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final lessons = cubit.curriculum.lessons[conceptId] ?? const [];
    final progress = cubit.engine.progressOf(learner, conceptId);
    final color = conceptColor(conceptId);
    // The adventure serves the current island's lessons in order. Any other
    // island the child can open (passed, reviewed, or skipped by a new
    // starting point) has every lesson open to play, so none is out of
    // reach for good.
    final current = learner.currentConcept == conceptId;
    final firstUnsolved = current
        ? null
        : lessons.indexWhere((l) => !progress.solvedLessons.contains(l.id));
    final next = firstUnsolved == null || firstUnsolved < 0
        ? null
        : firstUnsolved;
    void play(int i) => context.go('/child/$profileId/replay/${lessons[i].id}');
    // From another planet, the map first flies Koba's ship back to the
    // current one (where it already stands for the current planet).
    void adventure() => context.go(
      current || MediaQuery.disableAnimationsOf(context)
          ? '/child/$profileId/play'
          : '/child/$profileId?fly=home',
    );

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: GlassAppBar(
        leading: BackButton(onPressed: () => context.go('/child/$profileId')),
        title: Row(
          children: [
            Icon(conceptIcon(conceptId), color: color, size: 32),
            const SizedBox(width: 12),
            NameText(conceptName(l10n, conceptId)),
          ],
        ),
      ),
      // The scroll view pads itself, so content passes under the bar.
      body: SafeArea(
        top: false,
        bottom: false,
        child: WindowClassBuilder(
          builder: (context, windowClass) {
            final tile = windowClass == WindowClass.compact ? 104.0 : 140.0;
            return CenteredScrollView(
              padding: belowBars(context, const EdgeInsets.all(24)),
              child: Column(
                children: [
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 20,
                    runSpacing: 20,
                    children: [
                      for (var i = 0; i < lessons.length; i++)
                        _LevelTile(
                          number: i + 1,
                          size: tile,
                          color: color,
                          played:
                              !current ||
                              progress.attemptedLessons.contains(lessons[i].id),
                          stars: progress.starsOf(lessons[i].id),
                          onTap: () => play(i),
                        ),
                    ],
                  ),
                  if (cubit.engine.puzzlesToMoveOn(
                        learner,
                        conceptId,
                        lessons: [for (final l in lessons) l.id],
                      )
                      case final left?) ...[
                    const SizedBox(height: 32),
                    _NextIslandTrail(
                      // A long run of puzzles shows as a full trail, never
                      // more dots than fit.
                      done: min(
                        progress.exercises,
                        max(0, cubit.engine.config.practiceLimit - left),
                      ),
                      left: left,
                      next: cubit.engine.graph.nextAfter(conceptId)!,
                    ),
                  ],
                  const SizedBox(height: 40),
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 16,
                    runSpacing: 16,
                    children: [
                      // The planet's explanation, like "?" on a puzzle.
                      GamepadShortcut(
                        button: PadButton.view,
                        onPressed: () =>
                            context.go('/child/$profileId/tutorial/$conceptId'),
                        child: OutlinedButton.icon(
                          icon: const Icon(Icons.ondemand_video_rounded),
                          label: Text(l10n.watchHow),
                          onPressed: () => context.go(
                            '/child/$profileId/tutorial/$conceptId',
                          ),
                        ),
                      ),
                      // Lessons left here: playing them comes first, the
                      // adventure (on another island) second.
                      if (next != null) ...[
                        // X plays the level beside it; alone (below), the
                        // adventure takes X.
                        GamepadShortcut(
                          button: PadButton.y,
                          onPressed: adventure,
                          child: OutlinedButton.icon(
                            icon: const Icon(Icons.explore_rounded),
                            label: Text(l10n.continueAdventure),
                            onPressed: adventure,
                          ),
                        ),
                        GamepadShortcut(
                          button: PadButton.x,
                          onPressed: () => play(next),
                          child: FilledButton.icon(
                            icon: const Icon(
                              Icons.play_arrow_rounded,
                              size: 40,
                            ),
                            label: Text(l10n.playLevel(next + 1)),
                            onPressed: () => play(next),
                          ),
                        ),
                      ] else
                        GamepadShortcut(
                          button: PadButton.x,
                          onPressed: adventure,
                          child: FilledButton.icon(
                            icon: const Icon(
                              Icons.play_arrow_rounded,
                              size: 40,
                            ),
                            label: Text(l10n.continueAdventure),
                            onPressed: adventure,
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _LevelTile extends StatelessWidget {
  const _LevelTile({
    required this.number,
    required this.size,
    required this.color,
    required this.played,
    required this.stars,
    required this.onTap,
  });

  final int number;
  final double size;
  final Color color;
  final bool played;

  /// Best stars earned here, 0 to 3.
  final int stars;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      button: played,
      label: played
          ? l10n.levelNumber(number)
          : '${l10n.levelNumber(number)}, ${l10n.levelLocked}',
      child: Card(
        color: played ? color : scheme.surfaceContainerHigh,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: played ? onTap : null,
          child: SizedBox(
            width: size,
            height: size,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (played)
                  Text(
                    '$number',
                    style: TextStyle(
                      fontSize: size * 0.36,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  )
                else
                  Icon(
                    Icons.lock_rounded,
                    size: size * 0.36,
                    color: scheme.outline,
                  ),
                // The best stars earned on this level, of three.
                if (played)
                  PuzzleStars(
                    stars: stars,
                    size: size * 0.18,
                    emptyColor: Colors.white70,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Every lesson is solved: dots that fill with each practice puzzle and
/// lead to the next island's emblem, so moving on is something to see.
class _NextIslandTrail extends StatelessWidget {
  const _NextIslandTrail({
    required this.done,
    required this.left,
    required this.next,
  });

  /// Puzzles played on the island so far, shown filled.
  final int done;

  /// The fewest solved puzzles that could lead on, shown empty.
  final int left;
  final String next;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final slots = done + left;
    final color = conceptColor(next);
    return Semantics(
      label: l10n.nextIslandSoon(left, conceptName(l10n, next)),
      excludeSemantics: true,
      child: GlassSurface(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (var i = 0; i < slots; i++) ...[
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: 22,
                    height: 22,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: i < done ? const Color(0xFFFFC83D) : null,
                      border: Border.all(
                        color: const Color(0xFFFFC83D),
                        width: 3,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                ],
                Icon(Icons.arrow_forward_rounded, color: color),
                const SizedBox(width: 10),
                CircleAvatar(
                  radius: 24,
                  backgroundColor: color,
                  child: Icon(conceptIcon(next), color: Colors.white),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              l10n.nextIslandSoon(left, conceptName(l10n, next)),
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
      ),
    );
  }
}
