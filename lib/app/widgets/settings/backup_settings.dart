part of 'settings_screen.dart';

class BackupSettings extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Column(
      children: [
        SettingsGroup(
          title: l10n.sectionBackup,
          children: [
            _ActionRow(
              icon: Icons.upload_file,
              title: l10n.exportBackup,
              subtitle: l10n.exportBackupSubtitle,
              onTap: () async {
                await BackupService().exportAndShare();
              },
            ),
            _ActionRow(
              icon: Icons.download,
              title: l10n.importBackup,
              subtitle: l10n.importBackupSubtitle,
              onTap: () async {
                final backup = BackupService();
                final file = await backup.pickBackupFile();
                if (file == null) return;

                final preview = await backup.preview(file);
                if (!context.mounted) return;

                final mode = await showDialog<ImportMode>(
                  context: context,
                  builder: (ctx) {
                    final l10n = ctx.l10n;
                    return AlertDialog(
                      title: Text(l10n.importBackup),
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(l10n.backupDate('${preview.createdAt}')),
                          const SizedBox(height: 8),
                          Text(
                            l10n.backupCategoriesCount(preview.categoryCount),
                          ),
                          Text(
                            l10n.backupBookmarksCount(preview.bookmarkCount),
                          ),
                          Text(l10n.backupNotesCount(preview.noteCount)),
                          const SizedBox(height: 12),
                          Text(l10n.chooseImportMethod),
                        ],
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(ctx),
                          child: Text(l10n.cancel),
                        ),
                        TextButton(
                          onPressed: () => Navigator.pop(ctx, ImportMode.merge),
                          child: Text(l10n.merge),
                        ),
                        FilledButton(
                          onPressed: () =>
                              Navigator.pop(ctx, ImportMode.replace),
                          child: Text(l10n.replace),
                        ),
                      ],
                    );
                  },
                );

                if (mode == null) return;

                if (!context.mounted) return;

                showDialog<void>(
                  context: context,
                  barrierDismissible: false,
                  builder: (_) =>
                      const Center(child: CircularProgressIndicator()),
                );

                try {
                  await backup.import(file, mode: mode);
                  if (context.mounted) {
                    Navigator.pop(context); // close progress
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(context.l10n.backupImportSuccess)),
                    );
                  }
                } catch (e) {
                  if (context.mounted) {
                    Navigator.pop(context); // close progress
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(context.l10n.backupImportFailed('$e')),
                      ),
                    );
                  }
                }
              },
            ),
          ],
        ),
      ],
    );
  }
}
