import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../../../database/app_database.dart';
import '../../../services/app_coordinator.dart';
import '../../../shared/providers.dart';
import '../../../shared/widgets/common.dart';

class ContainerManagerScreen extends ConsumerWidget {
  const ContainerManagerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final list = ref.watch(containersProvider).value ?? const <ContainerRow>[];
    return Scaffold(
      appBar: AppBar(title: Text(l.glassesAndBottles)),
      body: list.isEmpty
          ? EmptyState(
              icon: Icons.local_drink_outlined,
              message: l.noContainers,
            )
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Card(
                  child: Column(
                    children: [
                      for (final c in list)
                        ListTile(
                          leading: Icon(
                            c.kind == 'bottle'
                                ? Icons.water
                                : Icons.local_drink,
                            color: AppColors.waterBlue,
                          ),
                          title: Text(c.name),
                          subtitle: Text(Fmt.ml(c.volumeMl)),
                          trailing: IconButton(
                            tooltip: l.delete,
                            icon: const Icon(Icons.delete_outline),
                            onPressed: () async {
                              final yes = await confirm(
                                context,
                                title: l.deleteContainer,
                                message: l.deleteContainerMessage(c.name),
                                confirmLabel: l.delete,
                                destructive: true,
                              );
                              if (yes) {
                                await ref
                                    .read(containerRepositoryProvider)
                                    .delete(c.id);
                                ref
                                    .read(appCoordinatorProvider)
                                    .afterLocalChange();
                              }
                            },
                          ),
                          onTap: () => _edit(context, ref, c),
                        ),
                    ],
                  ),
                ),
              ],
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _edit(context, ref, null),
        icon: const Icon(Icons.add),
        label: Text(l.addContainer),
      ),
    );
  }

  Future<void> _edit(
    BuildContext context,
    WidgetRef ref,
    ContainerRow? c,
  ) async {
    final l = context.l10n;
    final name = TextEditingController(text: c?.name ?? '');
    final volume = TextEditingController(
      text: c == null ? '' : '${c.volumeMl}',
    );
    var kind = c?.kind ?? 'glass';
    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSt) => Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            0,
            20,
            MediaQuery.viewInsetsOf(ctx).bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                c == null ? l.addContainer : l.editContainer,
                style: Theme.of(ctx).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              SegmentedButton<String>(
                segments: [
                  ButtonSegment(value: 'glass', label: Text(l.kindGlass)),
                  ButtonSegment(value: 'bottle', label: Text(l.kindBottle)),
                  ButtonSegment(value: 'cup', label: Text(l.kindCup)),
                ],
                selected: {kind},
                onSelectionChanged: (s) => setSt(() => kind = s.first),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: name,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(labelText: l.fieldName),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: volume,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: InputDecoration(
                  labelText: l.volume,
                  suffixText: 'ml',
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () async {
                    final ml = int.tryParse(volume.text);
                    if (name.text.trim().isEmpty ||
                        ml == null ||
                        ml < 10 ||
                        ml > 5000) {
                      ScaffoldMessenger.of(ctx).showSnackBar(
                        SnackBar(content: Text(l.containerInvalid)),
                      );
                      return;
                    }
                    await ref
                        .read(containerRepositoryProvider)
                        .save(
                          id: c?.id,
                          name: name.text,
                          kind: kind,
                          volumeMl: ml,
                        );
                    if (ctx.mounted) Navigator.pop(ctx, true);
                  },
                  child: Text(l.save),
                ),
              ),
            ],
          ),
        ),
      ),
    );
    if (saved == true) ref.read(appCoordinatorProvider).afterLocalChange();
  }
}
