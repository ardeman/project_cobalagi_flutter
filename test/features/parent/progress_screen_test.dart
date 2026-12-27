import 'package:cobalagi/app/fallback_localizations.dart';
import 'package:cobalagi/app/l10n/app_localizations.dart';
import 'package:cobalagi/core/entitlement/entitlement_cubit.dart';
import 'package:cobalagi/core/entitlement/entitlement_service.dart';
import 'package:cobalagi/core/entitlement/plan.dart';
import 'package:cobalagi/core/settings/app_language.dart';
import 'package:cobalagi/features/learning/data/curriculum_repository.dart';
import 'package:cobalagi/features/learning/data/progress_repository.dart';
import 'package:cobalagi/features/parent/view/progress_screen.dart';
import 'package:cobalagi/features/profiles/cubit/profiles_cubit.dart';
import 'package:cobalagi/features/profiles/data/profile_repository.dart';
import 'package:cobalagi/learning/exercise_result.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sembast/sembast_memory.dart';

const _played = ExerciseResult(
  conceptId: 'directions',
  levelId: 'directions-01',
  mode: ExerciseMode.lesson,
  difficulty: 1,
  succeeded: true,
  runs: 1,
  hintsUsed: 0,
  duration: Duration(seconds: 5),
);

void main() {
  // Assets cached by an earlier test never finish loading in the next one.
  setUp(rootBundle.clear);

  // Every language, also those not offered yet, so the screen is pumped
  // without the app, which only shows offered ones.
  for (final language in AppLanguage.values) {
    testWidgets('the report shows the last played date in ${language.name}', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(800, 2400);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      final (profiles, progress) = (await tester.runAsync(() async {
        final db = await newDatabaseFactoryMemory().openDatabase('report.db');
        final repository = ProfileRepository(db);
        final eclo = await repository.add(nickname: 'Eclo', avatar: 0);
        final progress = ProgressRepository(db);
        await progress.addAttempts(eclo.id, [(DateTime(2026, 8, 17), _played)]);
        final profiles = ProfilesCubit(repository);
        await profiles.load();
        return (profiles, progress);
      }))!;
      addTearDown(profiles.close);
      final entitlement = EntitlementCubit(
        const StaticEntitlementService(Plan.full),
      );
      addTearDown(entitlement.close);
      await entitlement.load();

      await tester.pumpWidget(
        MultiRepositoryProvider(
          providers: [
            RepositoryProvider.value(value: progress),
            RepositoryProvider(create: (_) => CurriculumRepository()),
          ],
          child: MultiBlocProvider(
            providers: [
              BlocProvider.value(value: profiles),
              BlocProvider.value(value: entitlement),
            ],
            child: MaterialApp(
              locale: Locale(language.code),
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: appLocalizationsDelegates,
              home: ProgressScreen(profileId: profiles.state.profiles.first.id),
            ),
          ),
        ),
      );
      final loading = find.byType(CircularProgressIndicator);
      for (var i = 0; i < 100; i++) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 10)),
        );
        await tester.pump(const Duration(milliseconds: 100));
        if (loading.evaluate().isEmpty) break;
      }

      expect(tester.takeException(), isNull);
      final l10n = lookupAppLocalizations(Locale(language.code));
      final date = switch (language) {
        AppLanguage.english => 'August 17, 2026',
        _ => '17 Agustus 2026',
      };
      expect(find.text(l10n.progressLastPlayed(date)), findsOneWidget);
    });
  }
}
