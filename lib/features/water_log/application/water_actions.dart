import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../services/app_coordinator.dart';
import '../../../shared/providers.dart';
import '../../../shared/widgets/common.dart';
import '../data/water_log_repository.dart';

/// UI-facing water logging: writes locally, then re-plans reminders (which
/// stops today's reminders once the goal is met) and schedules a cloud push.
class WaterActions {
  WaterActions(this.ref);
  final WidgetRef ref;

  Future<bool> add(
    BuildContext context, {
    required int amountMl,
    String source = 'quick',
    String? containerId,
    DateTime? at,
    String? note,
    bool allowDuplicate = false,
  }) async {
    final l = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    try {
      await ref
          .read(waterLogRepositoryProvider)
          .add(
            amountMl: amountMl,
            source: source,
            containerId: containerId,
            at: at,
            note: note,
            allowDuplicate: allowDuplicate,
          );
      await ref.read(appCoordinatorProvider).afterLocalChange();
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            behavior: SnackBarBehavior.floating,
            content: Text(l.addedAmount(Fmt.ml(amountMl))),
            action: SnackBarAction(
              label: l.undo,
              onPressed: () => undoLast(context),
            ),
          ),
        );
      return true;
    } on DuplicateEntryException {
      if (!context.mounted) return false;
      final again = await confirm(
        context,
        title: l.duplicateTitle,
        message: l.duplicateMessage(Fmt.ml(amountMl)),
        confirmLabel: l.addAnyway,
      );
      if (again && context.mounted) {
        return add(
          context,
          amountMl: amountMl,
          source: source,
          containerId: containerId,
          at: at,
          note: note,
          allowDuplicate: true,
        );
      }
      return false;
    } on ArgumentError catch (e) {
      messenger.showSnackBar(SnackBar(content: Text('${e.message}')));
      return false;
    }
  }

  Future<void> undoLast(BuildContext context) async {
    final l = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    final removed = await ref.read(waterLogRepositoryProvider).undoLast();
    await ref.read(appCoordinatorProvider).afterLocalChange();
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text(
            removed == null
                ? l.nothingToUndo
                : l.removedAmount(Fmt.ml(removed.amountMl)),
          ),
        ),
      );
  }

  Future<void> delete(BuildContext context, String id) async {
    await ref.read(waterLogRepositoryProvider).delete(id);
    await ref.read(appCoordinatorProvider).afterLocalChange();
  }
}
