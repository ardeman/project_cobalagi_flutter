import 'dart:convert';
import 'dart:io';

import 'package:cobalagi/app/l10n/app_localizations.dart';
import 'package:cobalagi/core/audio/audio_service.dart';
import 'package:cobalagi/engine/world/level.dart';
import 'package:cobalagi/features/examples/view/sorting_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/real_fonts.dart';

/// Phones and tablets, upright and held sideways (same set as warm-up).
const _screens = [
  Size(360, 640),
  Size(400, 760),
  Size(412, 915),
  Size(640, 360),
  Size(760, 400),
  Size(915, 412),
  Size(1024, 600),
  Size(1280, 800),
  Size(800, 1280),
  Size(466, 678),
  Size(678, 466),
  Size(669, 951),
  Size(951, 669),
];

List<Level> _lessons() {
  final json =
      jsonDecode(File('assets/levels/examples.json').readAsStringSync())
          as Map<String, Object?>;
  return [
    for (final level in (json['levels']! as List).cast<Map<String, Object?>>())
      Level.fromJson(level),
  ];
}

void main() {
  setUpAll(loadRealFonts);
  final lessons = _lessons();

  for (final screen in _screens) {
    testWidgets('Teach Koba sorting fits without scrolling on $screen', (
      tester,
    ) async {
      tester.view.physicalSize = screen;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      for (final level in lessons) {
        await tester.pumpWidget(
          RepositoryProvider<AudioService>.value(
            value: const SilentAudioService(),
            child: MaterialApp(
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: SortingScreen(
                key: UniqueKey(),
                level: level,
                homePath: '/child/1',
                onDone: () {},
              ),
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 300));
        final what = '${level.id} on $screen';
        expect(tester.takeException(), isNull, reason: what);
        for (final state in tester.stateList<ScrollableState>(
          find.byType(Scrollable),
        )) {
          expect(state.position.maxScrollExtent, 0, reason: '$what scrolls');
        }
        final body = tester.getRect(find.byType(Scaffold));
        expect(body.top, greaterThanOrEqualTo(0), reason: what);
        expect(
          body.bottom,
          lessThanOrEqualTo(screen.height + 0.5),
          reason: what,
        );
      }
    });
  }
}
