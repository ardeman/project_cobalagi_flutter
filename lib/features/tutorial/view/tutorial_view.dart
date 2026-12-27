import 'dart:async';

import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:cobalagi/core/responsive/fold.dart';
import 'package:cobalagi/core/gamepad/gamepad_shortcut.dart';
import 'package:cobalagi/core/gamepad/pad_input.dart';
import 'package:cobalagi/core/widgets/name_text.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../core/audio/audio_service.dart';
import '../../../core/audio/sound_effects.dart';
import '../../../core/audio/voice_clips.dart';
import '../../../core/responsive/window_class.dart';
import '../../../core/widgets/glass_surface.dart';
import '../../editors/blocks/cubit/blocks_cubit.dart';
import '../../editors/blocks/data/block.dart';
import '../../editors/blocks/view/block_editor.dart';
import '../../learning/view/concepts.dart';
import '../../play/cubit/play_cubit.dart';
import '../../play/view/world/world_game.dart';
import '../data/tutorial.dart';

/// An island's "Watch me!" demo: a voice explains the idea while a hand
/// places the blocks and presses Go, in the real editor and world. The
/// child only watches; [onDone] continues to the puzzles.
class TutorialView extends StatefulWidget {
  const TutorialView({
    super.key,
    required this.tutorial,
    required this.onDone,
    this.doneLabel,
  });

  final Tutorial tutorial;
  final VoidCallback onDone;

  /// The finishing button's label; "Let's play!" by default.
  final String? doneLabel;

  @override
  State<TutorialView> createState() => _TutorialViewState();
}

class _TutorialViewState extends State<TutorialView> {
  late var _blocks = _newBlocks();
  late var _play = PlayCubit(widget.tutorial.level);
  late var _game = _newGame();
  StreamSubscription<PlayState>? _mirror;

  /// The palette block the hand points at, and whether it is on Go.
  BlockType? _pointAt;
  var _pressingGo = false;
  var _finished = false;
  var _started = false;

  /// Bumped on every replay, so a running script stops when replaced.
  var _run = 0;

  /// Pauses between steps, slow enough for a young child to follow.
  static const _beat = Duration(milliseconds: 750);

  BlocksCubit _newBlocks() => BlocksCubit(
    maxBlocks: widget.tutorial.level.maxBlocks,
    start: widget.tutorial.level.starter,
  );

  WorldGame _newGame() => WorldGame(
    level: widget.tutorial.level,
    onEventShown: () => _play.eventShown(),
    onSound: context.read<AudioService>().playEffect,
  );

  @override
  void initState() {
    super.initState();
    _mirror = _play.stream.listen(_game.apply);
    WidgetsBinding.instance.addPostFrameCallback((_) => _start());
  }

  @override
  void dispose() {
    _run++;
    _mirror?.cancel();
    _blocks.close();
    _play.close();
    super.dispose();
  }

  late final AudioService _audio = context.read<AudioService>();

  void _say() => _audio.playVoice(
    VoiceClips.tutorial(widget.tutorial.concept),
    languageCode: Localizations.localeOf(context).languageCode,
  );

  /// Starts (or restarts) the demo from the beginning.
  Future<void> _start() async {
    final run = ++_run;
    if (_started) {
      // A fresh editor and world for "Watch again".
      _mirror?.cancel();
      final oldBlocks = _blocks;
      final oldPlay = _play;
      setState(() {
        _blocks = _newBlocks();
        _play = PlayCubit(widget.tutorial.level);
        _game = _newGame();
        _finished = false;
        _pointAt = null;
        _pressingGo = false;
      });
      _mirror = _play.stream.listen(_game.apply);
      oldBlocks.close();
      oldPlay.close();
    }
    _started = true;
    bool alive() => mounted && run == _run;
    _say();
    await Future<void>.delayed(_beat * 2);
    for (final action in widget.tutorial.actions) {
      if (!alive()) return;
      if (action is PressGo) {
        setState(() => _pressingGo = true);
        await Future<void>.delayed(_beat);
        if (!alive()) return;
        setState(() => _pressingGo = false);
        _play.run(_blocks.program);
        final play = _play;
        // Ends quietly too if the child leaves mid-run and it closes.
        await play.stream.firstWhere(
          (s) => s.phase != PlayPhase.running,
          orElse: () => play.state,
        );
        await Future<void>.delayed(_beat * 2);
        if (!alive()) return;
        // After a run that went off course, start the world over.
        if (_play.state.phase == PlayPhase.failed) _play.reset();
        continue;
      }
      setState(() => _pointAt = action.pointsAt);
      await Future<void>.delayed(_beat);
      if (!alive()) return;
      applyTutorialAction(_blocks, action);
      if (action is AddBlock || action is TapPalette) {
        _audio.playEffect(SoundEffect.drop);
      }
      setState(() => _pointAt = null);
      await Future<void>.delayed(_beat);
    }
    if (alive()) setState(() => _finished = true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final concept = widget.tutorial.concept;
    final top = Row(
      children: [
        Icon(conceptIcon(concept), color: conceptColor(concept), size: 36),
        const SizedBox(width: 12),
        Expanded(
          child: NameText(
            '${l10n.tutorialTitle} ${conceptName(l10n, concept)}',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
        ),
        // Skip sits up here, so the demo reaches the bottom of the screen
        // and its end buttons sit there. It keeps its place when it goes,
        // so the title doesn't move.
        Visibility(
          visible: !_finished,
          maintainState: true,
          maintainAnimation: true,
          maintainSize: true,
          child: GamepadShortcut(
            button: PadButton.b,
            onPressed: _finished ? null : widget.onDone,
            child: TextButton(
              onPressed: widget.onDone,
              child: Text(l10n.tutorialSkip),
            ),
          ),
        ),
        const SizedBox(width: 8),
        GamepadShortcut(
          button: PadButton.menu,
          onPressed: _say,
          child: IconButton.filledTonal(
            tooltip: l10n.listenAgain,
            onPressed: _say,
            icon: const Icon(Icons.volume_up_rounded),
          ),
        ),
      ],
    );
    final world = ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: ExcludeFocus(
        child: GameWidget(key: ValueKey(_game), game: _game),
      ),
    );
    final go = Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.center,
      children: [
        AnimatedScale(
          scale: _pressingGo ? 0.92 : 1,
          duration: const Duration(milliseconds: 150),
          child: FilledButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.play_arrow_rounded, size: 40),
            label: Text(l10n.run),
          ),
        ),
        if (_pressingGo)
          const Positioned(
            right: -6,
            bottom: -22,
            child: Icon(
              Icons.touch_app_rounded,
              size: 48,
              color: Colors.white,
              shadows: [Shadow(blurRadius: 6, color: Colors.black54)],
            ),
          ),
      ],
    );
    Widget editorFor({required bool fit}) => BlocProvider.value(
      value: _blocks,
      child: BlocBuilder<BlocksCubit, BlockProgram>(
        builder: (context, _) => BlockEditor(
          palette: widget.tutorial.level.palette,
          blockSize: 56,
          enabled: true,
          showTips: false,
          fitContent: fit,
          pointAt: _pointAt,
        ),
      ),
    );
    final editor = editorFor(fit: false);
    // When the demo is over, its buttons take the Go button's place on one
    // line, so they cover none of the demo and nothing moves.
    final endButtons = FittedBox(
      fit: BoxFit.scaleDown,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // ⧉, like "Watch how" that opened the demo.
          GamepadShortcut(
            button: PadButton.view,
            // Hidden until the demo ends, and so is its button.
            onPressed: _finished ? _start : null,
            child: OutlinedButton.icon(
              onPressed: _start,
              icon: const Icon(Icons.replay_rounded),
              label: Text(l10n.tutorialWatchAgain),
            ),
          ),
          const SizedBox(width: 12),
          // Goes on like the tour's Next: X, as Go.
          GamepadShortcut(
            button: PadButton.x,
            onPressed: _finished ? widget.onDone : null,
            child: FilledButton.icon(
              onPressed: widget.onDone,
              icon: const Icon(Icons.arrow_forward_rounded),
              label: Text(widget.doneLabel ?? l10n.tutorialLetsPlay),
            ),
          ),
        ],
      ),
    );
    final goSlot = Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.center,
      children: [
        // The slot spans the row, so the end buttons get its full width.
        const SizedBox(width: double.infinity),
        // The child watches: Go only shows the hand pressing it.
        IgnorePointer(
          child: AnimatedOpacity(
            opacity: _finished ? 0 : 1,
            duration: const Duration(milliseconds: 250),
            child: go,
          ),
        ),
        Positioned.fill(
          child: IgnorePointer(
            ignoring: !_finished,
            child: AnimatedOpacity(
              opacity: _finished ? 1 : 0,
              duration: const Duration(milliseconds: 250),
              child: Center(child: endButtons),
            ),
          ),
        ),
      ],
    );
    final halves = FoldHalves.of(context);
    if (halves != null) {
      // Half folded: the world plays behind the fold, and the blocks and Go
      // lie flat in front of it, as on the play screen.
      return Scaffold(
        body: FoldSplit(
          halves: halves,
          view: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: IgnorePointer(child: world),
            ),
          ),
          controls: SafeArea(
            child: Padding(
              // Held like a book, the half reaches the top of the screen.
              padding: EdgeInsets.fromLTRB(
                16,
                halves.controls.top <= 0 ? 16 : 0,
                16,
                16,
              ),
              child: Column(
                children: [
                  top,
                  const SizedBox(height: 8),
                  Expanded(
                    child: IgnorePointer(
                      child: SingleChildScrollView(child: editorFor(fit: true)),
                    ),
                  ),
                  const SizedBox(height: 8),
                  goSlot,
                ],
              ),
            ),
          ),
        ),
      );
    }
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: WindowClassBuilder(
            builder: (context, windowClass) {
              // The child watches: taps on the demo itself do nothing.
              final demo = windowClass == WindowClass.compact
                  ? Column(
                      children: [
                        Expanded(flex: 2, child: IgnorePointer(child: world)),
                        const SizedBox(height: 12),
                        // Phones: the blocks get more room and scroll.
                        Expanded(
                          flex: 3,
                          child: IgnorePointer(
                            child: SingleChildScrollView(
                              child: editorFor(fit: true),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        goSlot,
                      ],
                    )
                  : Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Column(
                            children: [
                              Expanded(child: IgnorePointer(child: world)),
                              const SizedBox(height: 12),
                              goSlot,
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          flex: 2,
                          child: IgnorePointer(
                            child: GlassSurface(
                              padding: const EdgeInsets.all(12),
                              child: editor,
                            ),
                          ),
                        ),
                      ],
                    );
              return Column(
                children: [
                  top,
                  const SizedBox(height: 12),
                  Expanded(child: demo),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
