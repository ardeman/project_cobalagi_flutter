import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:cobalagi/app/l10n/app_localizations.dart';
import 'package:cobalagi/app/theme/app_theme.dart';
import 'package:cobalagi/core/audio/audio_service.dart';
import 'package:cobalagi/core/audio/voice_clips.dart';
import 'package:cobalagi/core/widgets/glass_surface.dart';
import 'package:cobalagi/engine/examples/example.dart';
import 'package:cobalagi/engine/generator/puzzle_generator.dart';
import 'package:cobalagi/engine/generator/solver.dart';
import 'package:cobalagi/engine/interpreter/interpreter.dart';
import 'package:cobalagi/engine/interpreter/run_event.dart';
import 'package:cobalagi/engine/program/instruction.dart';
import 'package:cobalagi/engine/program/program.dart';
import 'package:cobalagi/engine/world/level.dart';
import 'package:cobalagi/features/editors/blocks/cubit/blocks_cubit.dart';
import 'package:cobalagi/features/editors/blocks/data/block.dart';
import 'package:cobalagi/features/editors/blocks/view/block_editor.dart';
import 'package:cobalagi/features/examples/view/example_picture.dart';
import 'package:cobalagi/features/examples/view/sorting_screen.dart';
import 'package:cobalagi/features/learning/cubit/learning_cubit.dart';
import 'package:cobalagi/features/learning/data/curriculum_repository.dart';
import 'package:cobalagi/features/learning/data/progress_repository.dart';
import 'package:cobalagi/features/play/cubit/play_cubit.dart';
import 'package:cobalagi/features/play/view/play_view.dart';
import 'package:cobalagi/features/story/view/arrival_scenes.dart';
import 'package:cobalagi/features/story/view/board_arrival.dart';
import 'package:cobalagi/learning/exercise_result.dart';
import 'package:cobalagi/learning/learning_engine.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sembast/sembast_memory.dart';

import '../../helpers/real_fonts.dart';

/// The Otherwise answer: step when the way is clear, otherwise turn.
Program? followWalls(Level level) {
  for (final turn in const [TurnRight(), TurnLeft()]) {
    final program = Program([
      RepeatUntilGoal([
        IfElsePathClear([const Move()], [turn]),
      ]),
    ]);
    if (runProgram(program, level).succeeded) return program;
  }
  return null;
}

List<Level> _lessons() {
  final json =
      jsonDecode(File('assets/levels/examples.json').readAsStringSync())
          as Map<String, Object?>;
  return [
    for (final level in (json['levels']! as List).cast<Map<String, Object?>>())
      Level.fromJson(level),
  ];
}

Level _tutorial() {
  final json =
      jsonDecode(File('assets/config/tutorials.json').readAsStringSync())
          as Map<String, Object?>;
  return Level.fromJson(
    (json['examples']! as Map).cast<String, Object?>()['level']!
        as Map<String, Object?>,
  );
}

String _thing(ExampleThing thing) =>
    '${thing.colour.name} ${thing.shape.name} ${thing.size.name}';

/// What the wall-follow run does with the creatures on [level].
({int steppedSafe, int lookedUnsafe}) _creatureUse(
  Level level,
  Program program,
) {
  final run = runProgram(program, level);
  var steppedSafe = 0;
  var lookedUnsafe = 0;
  for (final event in run.events) {
    switch (event) {
      case Moved(:final to) when level.things.containsKey(to):
        if (level.isOpen(to)) steppedSafe++;
      case PathChecked(:final ahead, :final clear)
          when level.things.containsKey(ahead) && !clear:
        lookedUnsafe++;
      default:
        break;
    }
  }
  return (steppedSafe: steppedSafe, lookedUnsafe: lookedUnsafe);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadRealFonts);

  test('every Teach Koba lesson, the demo and the arrival are solvable, '
      'and the eye meets a creature', () {
    final lessons = _lessons();
    final tutorial = _tutorial();
    expect(tutorial.rounds, isEmpty, reason: 'the demo must not stop to sort');
    final arrival = arrivalScenes['examples']! as BoardArrival;

    final bugs = <String>[];
    for (final level in [tutorial, ...lessons]) {
      final walls = followWalls(level);
      if (walls == null) {
        bugs.add('${level.id} has no wall-follow');
        continue;
      }
      final use = _creatureUse(level, walls);
      final straight = solve(level);
      final countedFits =
          straight != null &&
          straight.blockCount <= (level.maxBlocks ?? 1 << 30);
      final asks = {for (final ask in level.asks) _thing(ask.thing)};
      final board = {for (final thing in level.things.values) _thing(thing)};
      if (use.steppedSafe == 0) {
        bugs.add('${level.id} never walks through a safe creature');
      }
      if (use.lookedUnsafe == 0) {
        bugs.add('${level.id} never looks at an unsafe creature');
      }
      if (countedFits) {
        bugs.add('${level.id} can be solved by counting, without the eye');
      }
      if (asks.isNotEmpty &&
          (asks.length != board.length || !asks.containsAll(board))) {
        bugs.add('${level.id} sorts $asks but the maze shows $board');
      }
    }

    expect(arrival.play.run.outcome, RunOutcome.success);
    final arrivalUse = _creatureUse(
      arrival.play.level,
      followWalls(arrival.play.level)!,
    );
    expect(arrivalUse.steppedSafe, greaterThan(0));
    expect(arrivalUse.lookedUnsafe, greaterThan(0));

    var generated = 0;
    var missedUnsafe = 0;
    var missedSafe = 0;
    for (
      var difficulty = minDifficulty;
      difficulty <= maxDifficulty;
      difficulty++
    ) {
      for (var seed = 0; seed < 20; seed++) {
        final puzzle = generatePuzzle(
          PuzzleKind.examples,
          difficulty: difficulty,
          seed: seed,
        );
        generated++;
        expect(puzzle.level.rounds, isEmpty, reason: 'practice skips sorting');
        expect(runProgram(puzzle.solution, puzzle.level).succeeded, isTrue);
        final walls = followWalls(puzzle.level);
        expect(walls, isNotNull, reason: puzzle.level.id);
        for (final program in [walls!, puzzle.solution]) {
          final use = _creatureUse(puzzle.level, program);
          if (use.lookedUnsafe == 0) missedUnsafe++;
          if (use.steppedSafe == 0) missedSafe++;
        }
      }
    }
    if (missedUnsafe > 0 || missedSafe > 0) {
      bugs.add(
        'practice ($generated mazes, two answers each): '
        '$missedSafe miss a safe creature, $missedUnsafe miss an unsafe one',
      );
    }
    expect(bugs, isEmpty, reason: bugs.join('\n'));
  });

  testWidgets(
    'sorting teaches lesson 1 and 2, including a wrong bin and a drag',
    (tester) async {
      final voices = _Voices();
      final lessons = _lessons();
      final first = lessons.firstWhere((level) => level.id == 'examples-01');
      final second = lessons.firstWhere((level) => level.id == 'examples-02');

      await _pumpSorting(tester, voices, first, const Size(360, 760));
      await _shoot(tester, 'lesson1-start');
      expect(_loosePictures(tester), isNotEmpty);

      // The first picture goes in the wrong bin and shakes back.
      await _tapPicture(
        tester,
        first.examples[first.rounds.first.show.first].thing,
      );
      await tester.tap(
        find
            .byType(GlassSurface)
            .at(first.examples[first.rounds.first.show.first].safe ? 1 : 0),
      );
      await tester.pump();
      expect(find.text("Let's go!"), findsNothing);
      expect(find.text('More pictures'), findsNothing);
      await _shoot(tester, 'lesson1-wrong');

      await _sortRound(tester, first, 0);
      expect(find.text("Let's go!"), findsOneWidget);
      expect(voices.clips, contains(VoiceClips.sortKobaTries));
      // Safe wears a check and not safe wears the mountain, matching the bins.
      expect(find.byIcon(Icons.check_rounded), findsNWidgets(2));
      expect(find.byIcon(Icons.landscape_rounded), findsNWidgets(2));
      await _shoot(tester, 'lesson1-right');

      await _pumpSorting(tester, voices, second, const Size(360, 760));
      await _sortRound(tester, second, 0);
      expect(find.text('More pictures'), findsOneWidget);
      expect(voices.clips, contains(VoiceClips.sortKobaWrong));
      await tester.tap(find.text('More pictures'));
      await tester.pump();
      final round2 = _loosePictures(tester);
      await _shoot(tester, 'lesson2-eight');
      expect(round2, hasLength(8));
      expect(
        round2.map((size) => size.shortestSide).reduce((a, b) => a < b ? a : b),
        greaterThanOrEqualTo(64),
        reason: 'eight pictures in one row are too small to tap',
      );

      await _pumpSorting(tester, voices, second, const Size(640, 360));
      await _sortRound(tester, second, 0);
      await tester.tap(find.text('More pictures'));
      await tester.pump();
      expect(tester.takeException(), isNull);
      final wide = _loosePictures(tester);
      await _shoot(tester, 'lesson2-wide');
      expect(wide, hasLength(8));
      expect(
        wide.map((size) => size.shortestSide).reduce((a, b) => a < b ? a : b),
        greaterThanOrEqualTo(64),
        reason: 'eight pictures are too small on a phone held sideways',
      );
    },
  );

  testWidgets('a dragged picture lands in the bin it is dropped on', (
    tester,
  ) async {
    final first = _lessons().firstWhere((level) => level.id == 'examples-01');
    await _pumpSorting(tester, _Voices(), first, const Size(400, 800));
    final index = first.rounds.first.show[1];
    final thing = first.examples[index].thing;
    final from = tester.getCenter(
      find.byWidgetPredicate(
        (widget) => widget is ExamplePicture && widget.thing == thing,
      ),
    );
    final bin = tester.getCenter(
      find.byType(GlassSurface).at(first.examples[index].safe ? 0 : 1),
    );
    final gesture = await tester.startGesture(from);
    await tester.pump();
    await gesture.moveBy(const Offset(0, 24));
    await tester.pump();
    await gesture.moveTo(bin);
    await tester.pump();
    await gesture.up();
    await tester.pump();
    final dropped = find.byWidgetPredicate(
      (widget) => widget is ExamplePicture && identical(widget.thing, thing),
    );
    expect(dropped, findsOneWidget);
    expect(
      tester.getSize(dropped).shortestSide,
      lessThan(48),
      reason:
          'the dropped picture should sit in the bin, not stay a loose card',
    );
  });

  testWidgets('a wide card keeps the lifted picture on the finger', (
    tester,
  ) async {
    final first = _lessons().firstWhere((level) => level.id == 'examples-01');
    // Short and wide, like a tablet held sideways: the grid cell is wider
    // than the picture.
    await _pumpSorting(tester, _Voices(), first, const Size(1280, 420));
    final index = first.rounds.first.show[1];
    final thing = first.examples[index].thing;
    final pictures = find.byWidgetPredicate(
      (widget) => widget is ExamplePicture && identical(widget.thing, thing),
    );
    final from = tester.getCenter(pictures);
    final card = tester.getSize(pictures);
    final cell = tester.renderObject<RenderBox>(
      find.ancestor(of: pictures, matching: find.byType(Expanded)).first,
    );
    expect(
      cell.size.width,
      greaterThan(card.width + 40),
      reason: 'the cell has to be wide for this drag to go wrong',
    );

    const delta = Offset(90, -50);
    final gesture = await tester.startGesture(from);
    await tester.pump();
    await gesture.moveBy(delta);
    await tester.pump();

    (Offset, Size)? flying;
    for (final element in find.byType(ExamplePicture).evaluate()) {
      final picture = element.widget as ExamplePicture;
      if (!identical(picture.thing, thing)) continue;
      final box = element.renderObject! as RenderBox;
      final center = box.localToGlobal(box.size.center(Offset.zero));
      if ((center - from).distance < 8) continue;
      flying = (center, box.size);
    }
    expect(flying, isNotNull);
    expect(flying!.$2, card);
    expect(
      (flying.$1 - (from + delta)).distance,
      lessThan(2),
      reason: 'the picture should stay on the point that was grabbed',
    );
    await gesture.up();
  });

  testWidgets(
    'the first visit sorts, then the maze goal is said, then Go solves it',
    (tester) async {
      final voices = _Voices();
      final curriculum = (await tester.runAsync(
        () => CurriculumRepository().load(),
      ))!;
      final db = (await tester.runAsync(
        () => newDatabaseFactoryMemory().openDatabase('examples-e2e.db'),
      ))!;
      final learning = LearningCubit(
        profileId: 1,
        curriculum: curriculum,
        progress: ProgressRepository(db),
      );
      addTearDown(learning.close);
      await tester.runAsync(learning.load);
      final level = _lessons().firstWhere((item) => item.id == 'examples-01');

      tester.view.physicalSize = const Size(400, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        RepositoryProvider<AudioService>.value(
          value: voices,
          child: BlocProvider.value(
            value: learning,
            child: MaterialApp(
              theme: AppTheme.light(),
              locale: const Locale('en'),
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: RepaintBoundary(
                key: const Key('shot'),
                child: PlayView(
                  exercise: Exercise(
                    plan: const ExercisePlan(
                      conceptId: 'examples',
                      mode: ExerciseMode.lesson,
                      difficulty: 1,
                      lessonId: 'examples-01',
                    ),
                    level: level,
                    key: 'examples-01',
                  ),
                  hintAfterRuns: 3,
                  hintPulseAfterTries: 2,
                  starsFor: (_) => 3,
                  homePath: '/child/1',
                  onFinished: (_) async => const Advance('examples', 'map'),
                  onNext: () {},
                  allowCode: false,
                  showTour: false,
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      // The sorting tour, then the pictures. The maze's goal waits.
      expect(find.text('Next'), findsOneWidget);
      expect(voices.clips, isNot(contains(VoiceClips.playGoalExamples)));
      for (final label in ['Next', 'Next', 'Got it!']) {
        await tester.tap(find.text(label));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));
      }
      expect(find.text('Next'), findsNothing);
      expect(voices.clips, isNot(contains(VoiceClips.playGoalExamples)));

      await _sortRound(tester, level, 0);
      expect(find.text("Let's go!"), findsOneWidget);
      await tester.tap(find.text("Let's go!"));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(voices.clips, contains(VoiceClips.playGoalExamples));
      expect(find.byType(BlockEditor), findsOneWidget);

      final blocks = tester
          .element(find.byType(BlockEditor))
          .read<BlocksCubit>();
      final walls = followWalls(level)!;
      final turn =
          ((walls.body.single as RepeatUntilGoal).body.single
                  as IfElsePathClear)
              .otherwise
              .single;
      expect(blocks.add(BlockType.untilGoal), isTrue);
      final until = blocks.state.main.single.id;
      expect(blocks.add(BlockType.ifElse, parentId: until), isTrue);
      final eye = blocks.state.main.single.children.single.id;
      expect(blocks.add(BlockType.forward, parentId: eye), isTrue);
      expect(
        blocks.add(
          turn is TurnLeft ? BlockType.turnLeft : BlockType.turnRight,
          parentId: BlocksCubit.otherwiseOf(eye),
        ),
        isTrue,
      );
      await tester.pump();

      final go = find.widgetWithText(FilledButton, 'Go!');
      await tester.ensureVisible(go);
      await tester.tap(go);
      final play = tester.element(find.byType(BlockEditor)).read<PlayCubit>();
      for (var i = 0; i < 400 && play.state.phase == PlayPhase.running; i++) {
        await tester.pump(const Duration(milliseconds: 50));
      }
      expect(
        play.state.phase,
        PlayPhase.succeeded,
        reason: voices.clips.join(','),
      );
      expect(find.text('To the map'), findsOneWidget);
      await _shoot(tester, 'lesson1-solved');
    },
  );
}

class _Voices extends SilentAudioService {
  final clips = <String>[];

  @override
  Future<void> playVoice(
    String clipId, {
    required String languageCode,
    bool queue = false,
  }) async {
    clips.add(clipId);
  }
}

Future<void> _pumpSorting(
  WidgetTester tester,
  AudioService audio,
  Level level,
  Size size,
) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    RepositoryProvider<AudioService>.value(
      value: audio,
      child: MaterialApp(
        theme: AppTheme.light(),
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: RepaintBoundary(
          key: const Key('shot'),
          child: SortingScreen(
            key: UniqueKey(),
            level: level,
            homePath: '/child/1',
            onDone: () {},
          ),
        ),
      ),
    ),
  );
  await tester.pump();
}

Future<void> _tapPicture(WidgetTester tester, ExampleThing thing) async {
  await tester.tap(
    find
        .byWidgetPredicate(
          (widget) =>
              widget is ExamplePicture && identical(widget.thing, thing),
        )
        .first,
  );
  await tester.pump();
}

/// Sorts round [round], pictures already placed on earlier rounds included.
Future<void> _sortRound(WidgetTester tester, Level level, int round) async {
  for (final index in level.rounds[round].show) {
    final thing = level.examples[index].thing;
    final loose = find.byWidgetPredicate(
      (widget) => widget is ExamplePicture && identical(widget.thing, thing),
    );
    if (loose.evaluate().isEmpty) continue;
    await tester.tap(loose.first);
    await tester.pump();
    await tester.tap(
      find.byType(GlassSurface).at(level.examples[index].safe ? 0 : 1),
    );
    await tester.pump();
  }
}

/// Loose pictures, not the small copies sitting in a bin.
List<Size> _loosePictures(WidgetTester tester) {
  final sizes = <Size>[];
  for (final element in find.byType(ExamplePicture).evaluate()) {
    final box = element.renderObject;
    if (box is! RenderBox || !box.hasSize) continue;
    if (box.size.shortestSide >= 48) sizes.add(box.size);
  }
  return sizes;
}

Future<void> _shoot(WidgetTester tester, String name) async {
  final dir = Platform.environment['EXAMPLES_SHOTS'];
  if (dir == null) return;
  await tester.pump();
  final boundary = tester.renderObject<RenderRepaintBoundary>(
    find.byKey(const Key('shot')),
  );
  await tester.runAsync(() async {
    final image = await boundary.toImage();
    final png = await image.toByteData(format: ui.ImageByteFormat.png);
    final file = File('$dir/$name.png');
    file.parent.createSync(recursive: true);
    file.writeAsBytesSync(png!.buffer.asUint8List());
  });
}
