import 'dart:async';

import 'package:cobalagi/core/responsive/fold.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:cobalagi/core/widgets/name_text.dart';
import 'package:cobalagi/features/splash/cubit/app_update_cubit.dart';
import 'package:cobalagi/features/parent/view/parent_gate.dart';
import 'package:cobalagi/features/splash/view/app_update_notice.dart';
import 'package:cobalagi/features/splash/view/rolling_robot.dart';

import 'package:cobalagi/app/l10n/app_localizations.dart';
import 'package:cobalagi/core/version/app_version_text.dart';
import 'package:cobalagi/features/profiles/cubit/profiles_cubit.dart';

/// The first screen: the robot rolling along, the name and the installed version,
/// until the players are loaded and [minimum] has passed.
class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
    this.minimum = const Duration(milliseconds: 1500),
  });

  final Duration minimum;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  late final Timer _timer;
  AppUpdateCubit? _updates;
  var _waited = false;

  @override
  void initState() {
    super.initState();
    _timer = Timer(widget.minimum, _maybeLeave);
  }

  void _maybeLeave() {
    _waited = true;
    if (mounted &&
        context.read<ProfilesCubit>().state.loaded &&
        _updates?.state.status != UpdateStatus.checking &&
        !(_updates?.state.offered ?? false)) {
      context.go('/');
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // The app's checker: it outlives the splash, so a late answer is still
    // offered on the next screen.
    _updates ??= context.read<AppUpdateCubit>();
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return BlocProvider.value(
      value: _updates!,
      child: BlocConsumer<AppUpdateCubit, AppUpdateState>(
        listener: (context, _) {
          if (_waited) _maybeLeave();
        },
        builder: (context, updateState) =>
            BlocListener<ProfilesCubit, ProfilesState>(
              listenWhen: (before, after) => !before.loaded && after.loaded,
              listener: (context, _) {
                if (_waited) _maybeLeave();
              },
              child: Scaffold(
                // The icon's warm coral, so the teal robot stands out.
                body: DecoratedBox(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Color(0xFFFF9A6B), Color(0xFFF0623F)],
                    ),
                  ),
                  // Half folded, Koba and the version stand behind the
                  // fold, and the coral still fills the screen.
                  child: FoldHalf(
                    behindFold: true,
                    // Measured inside the half, not the whole screen.
                    child: Builder(
                      builder: (context) => SafeArea(
                        child: SingleChildScrollView(
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                              minHeight:
                                  MediaQuery.sizeOf(context).height -
                                  MediaQuery.paddingOf(context).vertical,
                            ),
                            child: IntrinsicHeight(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  const Spacer(),
                                  Center(
                                    child: RollingRobot(
                                      size: 220,
                                      semanticLabel: l10n.appTitle,
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                  NameText(
                                    l10n.appTitle,
                                    textAlign: TextAlign.center,
                                    style: theme.textTheme.displaySmall
                                        ?.copyWith(
                                          fontWeight: FontWeight.w800,
                                          color: Colors.white,
                                        ),
                                  ),
                                  const Spacer(),
                                  if (updateState.offered)
                                    Padding(
                                      padding: const EdgeInsets.all(24),
                                      child: AppUpdateNotice(
                                        state: updateState,
                                        onUpdate: () async {
                                          if (await showParentGate(context) &&
                                              context.mounted) {
                                            await context
                                                .read<AppUpdateCubit>()
                                                .openUpdate();
                                          }
                                        },
                                        onContinue:
                                            context
                                                .watch<ProfilesCubit>()
                                                .state
                                                .loaded
                                            ? () {
                                                context
                                                    .read<AppUpdateCubit>()
                                                    .dismiss();
                                                context.go('/');
                                              }
                                            : null,
                                      ),
                                    ),
                                  AppVersionText(
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      color: Colors.white,
                                    ),
                                  ),
                                  const SizedBox(height: 24),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
      ),
    );
  }
}
