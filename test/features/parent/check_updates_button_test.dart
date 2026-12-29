import 'package:cobalagi/app/l10n/app_localizations.dart';
import 'package:cobalagi/app/theme/app_theme.dart';
import 'package:cobalagi/features/parent/view/check_updates_button.dart';
import 'package:cobalagi/features/splash/cubit/app_update_cubit.dart';
import 'package:cobalagi/features/splash/data/app_update_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

class _Store implements AppUpdateService {
  _Store(this.onCheck);

  final Future<AvailableUpdate?> Function() onCheck;
  var opened = 0;
  var opens = true;

  @override
  Future<AvailableUpdate?> check() => onCheck();

  @override
  Future<bool> openUpdate(AvailableUpdate update) async {
    opened++;
    return opens;
  }
}

void main() {
  Future<AppUpdateCubit> pump(
    WidgetTester tester,
    AppUpdateService store,
  ) async {
    final cubit = AppUpdateCubit(store);
    addTearDown(cubit.close);
    await tester.pumpWidget(
      BlocProvider.value(
        value: cubit,
        child: MaterialApp(
          theme: AppTheme.light(),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('en'),
          home: const Scaffold(body: CheckUpdatesButton()),
        ),
      ),
    );
    return cubit;
  }

  Future<void> check(WidgetTester tester) async {
    await tester.tap(find.text('Check for updates'));
    await tester.pumpAndSettle();
  }

  testWidgets('offers an update that was skipped before', (tester) async {
    final store = _Store(() async => const AvailableUpdate(buildNumber: 6));
    final cubit = await pump(tester, store);
    await cubit.check();
    await cubit.dismiss();
    await check(tester);
    expect(find.text('An update is available'), findsOneWidget);
    await tester.tap(find.text('Update'));
    await tester.pumpAndSettle();
    expect(store.opened, 1);
  });

  testWidgets('Later skips the version it found', (tester) async {
    final store = _Store(() async => const AvailableUpdate(buildNumber: 6));
    final cubit = await pump(tester, store);
    await check(tester);
    expect(cubit.state.offered, isTrue);
    await tester.tap(find.text('Later'));
    await tester.pumpAndSettle();
    expect(cubit.state.offered, isFalse);
    expect(store.opened, 0);
  });

  testWidgets('says when the update could not be opened', (tester) async {
    final store = _Store(() async => const AvailableUpdate(buildNumber: 6))
      ..opens = false;
    await pump(tester, store);
    await check(tester);
    await tester.tap(find.text('Update'));
    await tester.pumpAndSettle();
    expect(find.textContaining('could not be opened'), findsOneWidget);
  });

  testWidgets('says when the app is up to date', (tester) async {
    await pump(tester, _Store(() async => null));
    await check(tester);
    expect(find.text('Coba Lagi is up to date.'), findsOneWidget);
  });

  testWidgets('says when the store cannot be asked', (tester) async {
    await pump(tester, _Store(() async => throw Exception('offline')));
    await check(tester);
    expect(find.textContaining('Could not check'), findsOneWidget);
  });

  testWidgets('is hidden where there is no store to ask', (tester) async {
    await pump(tester, const NoAppUpdateService());
    expect(find.text('Check for updates'), findsNothing);
  });
}
