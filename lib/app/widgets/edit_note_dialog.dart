import 'package:material_ui/material_ui.dart';
import 'package:my_quran/app/localization.dart';

enum NoteDialogAction { save, delete }

class NoteDialogResult {
  const new(this.action, {this.text});
  final NoteDialogAction action;
  final String? text;
}

/// - If user cancels => returns null
/// - If user saves => returns NoteDialogResult(save, text: ...)
/// - If user deletes (only if canDelete) => returns NoteDialogResult(delete)
Future<NoteDialogResult?> showEditNoteDialog(
  BuildContext context, {
  String initialText = '',
  bool canDelete = false,
}) async {
  final controller = TextEditingController(text: initialText);

  return await showDialog<NoteDialogResult>(
    context: context,
    builder: (ctx) {
      final colorScheme = Theme.of(ctx).colorScheme;
      final l10n = ctx.l10n;

      return AlertDialog(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(l10n.note),
            if (canDelete)
              TextButton(
                onPressed: () => Navigator.pop(
                  ctx,
                  const NoteDialogResult(NoteDialogAction.delete),
                ),
                child: Text(
                  l10n.delete,
                  style: TextStyle(color: colorScheme.error),
                ),
              ),
          ],
        ),
        content: TextField(
          controller: controller,
          maxLines: 4,
          autofocus: true,
          decoration: InputDecoration(
            hintText: l10n.writeYourNoteHint,
            border: const OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () {
              final text = controller.text.trim();
              if (text.isEmpty) {
                // treat empty as cancel for new note, or delete for existing
                if (canDelete) {
                  Navigator.pop(
                    ctx,
                    const NoteDialogResult(NoteDialogAction.delete),
                  );
                } else {
                  Navigator.pop(ctx);
                }
                return;
              }
              Navigator.pop(
                ctx,
                NoteDialogResult(NoteDialogAction.save, text: text),
              );
            },
            child: Text(l10n.save),
          ),
        ],
      );
    },
  );
}
