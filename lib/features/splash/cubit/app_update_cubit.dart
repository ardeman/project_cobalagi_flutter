import 'dart:async';

import 'package:cobalagi/core/settings/settings_repository.dart';
import 'package:cobalagi/features/splash/data/app_update_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

enum UpdateStatus { checking, ready, opening, openFailed }

/// What a parent's own check found.
enum UpdateCheck { found, upToDate, failed }

class AppUpdateState {
  const AppUpdateState({
    required this.status,
    this.update,
    this.dismissed = false,
  });

  final UpdateStatus status;
  final AvailableUpdate? update;

  /// "Continue playing" was chosen for this version: the notice stays away
  /// until a newer one is out.
  final bool dismissed;

  /// Whether to show the notice.
  bool get offered => update != null && !dismissed;
}

/// A bounded, optional update check: unavailable stores and offline devices
/// must never stop children from playing. The splash waits [checkTimeout]
/// at most; a store that answers later (Play is often slow on a cold start)
/// still offers the update, on the next screen, for up to [lateTimeout].
class AppUpdateCubit extends Cubit<AppUpdateState> {
  AppUpdateCubit(
    this._service, {
    this.settings,
    this.checkTimeout = const Duration(seconds: 2),
    this.lateTimeout = const Duration(seconds: 30),
  }) : super(const AppUpdateState(status: UpdateStatus.checking));

  final AppUpdateService _service;

  /// Remembers the skipped version; null remembers it for this session only.
  final SettingsRepository? settings;
  final Duration checkTimeout;
  final Duration lateTimeout;
  var _checking = false;

  /// The newest build whose notice was skipped; 0 when none was.
  var _skipped = 0;

  AppUpdateState _state(UpdateStatus status, AvailableUpdate? update) =>
      AppUpdateState(
        status: status,
        update: update,
        dismissed: update != null && update.buildNumber <= _skipped,
      );

  Future<void> _loadSkipped() async {
    try {
      final saved = await settings?.loadSkippedUpdate() ?? 0;
      if (saved > _skipped) _skipped = saved;
    } on Exception {
      // Unreadable: at worst the notice shows once more.
    }
  }

  /// Asks the store, unless an update is on offer or a check runs; after a
  /// skipped one it asks again, since a newer version may be out. Also
  /// called when the app comes back to the foreground.
  Future<void> check() async {
    if (_checking || state.offered) return;
    _checking = true;
    final answer = _service.check();
    AvailableUpdate? update;
    var late = false;
    try {
      update = await answer.timeout(checkTimeout);
      if (update != null) await _loadSkipped();
    } on TimeoutException {
      late = true;
    } on Exception {
      // Missing stores and offline devices continue to play.
    }
    if (!isClosed) {
      emit(_state(UpdateStatus.ready, update));
    }
    if (late) {
      try {
        update = await answer.timeout(lateTimeout);
        if (update != null) await _loadSkipped();
        if (update != null && !isClosed && state.update == null) {
          emit(_state(UpdateStatus.ready, update));
        }
      } on Exception {
        // Never answered: nothing to offer this time.
      }
    }
    _checking = false;
  }

  /// Whether there is a store to ask on this platform.
  bool get canCheck => _service is! NoAppUpdateService;

  /// A parent's check: always asks the store, also about a skipped version,
  /// and says when it couldn't.
  Future<UpdateCheck> checkNow() async {
    final AvailableUpdate? update;
    try {
      update = await _service.check().timeout(lateTimeout);
    } on Exception {
      return UpdateCheck.failed;
    }
    if (update != null) await _loadSkipped();
    if (!isClosed) emit(_state(UpdateStatus.ready, update));
    return update == null ? UpdateCheck.upToDate : UpdateCheck.found;
  }

  /// "Continue playing": no notice again until a newer version is out.
  Future<void> dismiss() async {
    final update = state.update;
    if (update == null) return;
    if (update.buildNumber > _skipped) _skipped = update.buildNumber;
    emit(_state(state.status, update));
    try {
      await settings?.saveSkippedUpdate(_skipped);
    } on Exception {
      // Not saved: skipped for this session only.
    }
  }

  /// Called by the view only after the parent gate succeeds.
  Future<void> openUpdate() async {
    final update = state.update;
    if (update == null || state.status == UpdateStatus.opening) return;
    emit(_state(UpdateStatus.opening, update));
    var opened = false;
    try {
      opened = await _service.openUpdate(update);
    } on Exception {
      // Keep the optional notice and offer a retry or continue playing.
    }
    if (!isClosed) {
      emit(
        _state(opened ? UpdateStatus.ready : UpdateStatus.openFailed, update),
      );
    }
  }
}
