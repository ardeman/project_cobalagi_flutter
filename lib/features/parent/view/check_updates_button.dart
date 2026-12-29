import 'package:cobalagi/app/l10n/app_localizations.dart';
import 'package:cobalagi/core/widgets/glass_popups.dart';
import 'package:cobalagi/features/splash/cubit/app_update_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// "Check for updates": asks the store now and says what it found, a version
/// skipped before included. Shows nothing where the app has no store to ask.
///
/// Belongs behind the parent gate: it starts an update without asking again.
class CheckUpdatesButton extends StatefulWidget {
  const CheckUpdatesButton({super.key});

  @override
  State<CheckUpdatesButton> createState() => _CheckUpdatesButtonState();
}

class _CheckUpdatesButtonState extends State<CheckUpdatesButton> {
  var _busy = false;

  Future<void> _check() async {
    setState(() => _busy = true);
    final updates = context.read<AppUpdateCubit>();
    final result = await updates.checkNow();
    if (!mounted) return;
    setState(() => _busy = false);
    final l10n = AppLocalizations.of(context);
    switch (result) {
      case UpdateCheck.upToDate:
        _say(l10n.updateUpToDate);
      case UpdateCheck.failed:
        _say(l10n.updateCheckFailed);
      case UpdateCheck.found:
        await _offer(updates);
    }
  }

  Future<void> _offer(AppUpdateCubit updates) async {
    final l10n = AppLocalizations.of(context);
    final accepted = await showGlassDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.updateAvailableTitle),
        content: Text(l10n.updateAvailableParent),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.updateLater),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.updateNow),
          ),
        ],
      ),
    );
    if (accepted != true) return updates.dismiss();
    await updates.openUpdate();
    if (mounted && updates.state.status == UpdateStatus.openFailed) {
      _say(l10n.updateOpenFailed);
    }
  }

  void _say(String text) => ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(text)));

  @override
  Widget build(BuildContext context) {
    if (!context.read<AppUpdateCubit>().canCheck) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Center(
        child: OutlinedButton.icon(
          icon: _busy
              ? const SizedBox.square(
                  dimension: 24,
                  child: CircularProgressIndicator(strokeWidth: 3),
                )
              : const Icon(Icons.sync_rounded),
          label: Text(AppLocalizations.of(context).checkForUpdates),
          onPressed: _busy ? null : _check,
        ),
      ),
    );
  }
}
