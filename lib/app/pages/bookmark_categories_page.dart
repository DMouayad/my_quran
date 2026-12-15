import 'package:material_ui/material_ui.dart';

import 'package:my_quran/app/localization.dart';
import 'package:my_quran/app/models.dart';
import 'package:my_quran/app/services/bookmark_service.dart';
import 'package:my_quran/app/utils.dart';

class ManageCategoriesScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<ManageCategoriesScreen> createState() => _ManageCategoriesScreenState();
}

class _ManageCategoriesScreenState extends State<ManageCategoriesScreen> {
  final _bookmarkService = BookmarkService();
  List<BookmarkCategory> _categories = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final cats = await _bookmarkService.getCategories();
    setState(() {
      _categories = cats;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.manageCategories),
        actions: !isCompactWidth(context)
            ? <Widget>[addCategoryButton(context, showLable: true)]
            : null,
      ),
      floatingActionButton: isCompactWidth(context)
          ? addCategoryButton(context)
          : null,
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _categories.isEmpty
          ? Center(child: Text(l10n.noCategories))
          : ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: _categories.length,
              itemBuilder: (context, index) {
                final cat = _categories[index];
                final isDefault = cat.id == 'default';
                return ListTile(
                  leading: CircleAvatar(backgroundColor: cat.color, radius: 16),
                  title: Text(context.localizedCategoryTitle(cat)),
                  subtitle: isDefault ? Text(l10n.defaultCategory) : null,
                  trailing: isDefault
                      ? null
                      : Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit_outlined),
                              onPressed: () => _editCategory(cat),
                            ),
                            IconButton(
                              icon: Icon(
                                Icons.delete_outline,
                                color: Theme.of(context).colorScheme.error,
                              ),
                              onPressed: () => _deleteCategory(cat),
                            ),
                          ],
                        ),
                );
              },
            ),
    );
  }

  Widget addCategoryButton(BuildContext context, {bool showLable = false}) {
    const icon = Icon(Icons.add, size: 20);
    if (showLable) {
      return Padding(
        padding: const .all(10),
        child: TextButton.icon(
          label: Text(
            context.l10n.addNewCategory,
            style: context.textTheme.bodyLarge?.copyWith(
              color: context.colorScheme.primary,
            ),
          ),
          icon: icon,
          style: ButtonStyle(
            backgroundColor: .all(context.colorScheme.primaryContainer),
            shape: .all(
              const RoundedRectangleBorder(borderRadius: .all(.circular(10))),
            ),
            fixedSize: .all(const Size(.infinity, 40)),
          ),
          onPressed: _addCategory,
        ),
      );
    }
    return FloatingActionButton(onPressed: _addCategory, child: icon);
  }

  Future<void> _addCategory() async {
    final titleController = TextEditingController();
    const Color selectedColor = Colors.blue;

    final result = await showDialog<BookmarkCategory>(
      context: context,
      builder: (ctx) => _CategoryFormDialog(
        title: ctx.l10n.newCategory,
        titleController: titleController,
        initialColor: selectedColor,
        actionLabel: ctx.l10n.create,
      ),
    );

    if (result != null) {
      await _bookmarkService.addCategory(result);
      await _load();
    }
  }

  Future<void> _editCategory(BookmarkCategory cat) async {
    final titleController = TextEditingController(text: cat.title);

    final result = await showDialog<BookmarkCategory>(
      context: context,
      builder: (ctx) => _CategoryFormDialog(
        title: ctx.l10n.editCategory,
        titleController: titleController,
        initialColor: cat.color,
        existingId: cat.id,
        actionLabel: ctx.l10n.save,
      ),
    );

    if (result != null) {
      await _bookmarkService.updateCategory(result);
      await _load();
    }
  }

  Future<void> _deleteCategory(BookmarkCategory cat) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(ctx.l10n.deleteCategory),
        content: Text(
          ctx.l10n.deleteCategoryConfirm(ctx.localizedCategoryTitle(cat)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(ctx.l10n.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(ctx).colorScheme.error,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(ctx.l10n.delete),
          ),
        ],
      ),
    );

    if (confirmed ?? false) {
      await _bookmarkService.removeCategory(cat.id);
      await _load();
    }
  }
}

class _CategoryFormDialog extends StatefulWidget {
  const new({
    required this.title,
    required this.titleController,
    required this.initialColor,
    required this.actionLabel,
    this.existingId,
  });

  final String title;
  final TextEditingController titleController;
  final Color initialColor;
  final String actionLabel;
  final String? existingId;

  @override
  State<_CategoryFormDialog> createState() => _CategoryFormDialogState();
}

class _CategoryFormDialogState extends State<_CategoryFormDialog> {
  late Color _selectedColor;

  static const List<Color> _colors = [
    Colors.blue,
    Colors.red,
    Colors.green,
    Colors.orange,
    Colors.purple,
    Colors.teal,
    Colors.pink,
    Colors.indigo,
    Colors.amber,
    Colors.cyan,
    Colors.brown,
    Colors.deepOrange,
    Colors.lime,
    Colors.lightBlue,
    Colors.deepPurple,
    Colors.blueGrey,
  ];

  @override
  void initState() {
    super.initState();
    _selectedColor = widget.initialColor;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return AlertDialog(
      title: Text(widget.title),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: widget.titleController,
              autofocus: true,
              decoration: InputDecoration(
                labelText: l10n.categoryName,
                isDense: true,
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            Text(l10n.color),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _colors.map((color) {
                final isSelected = _selectedColor == color;
                return GestureDetector(
                  onTap: () => setState(() => _selectedColor = color),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                      border: isSelected
                          ? Border.all(
                              color: Theme.of(context).colorScheme.onSurface,
                              width: 3,
                            )
                          : null,
                    ),
                    child: isSelected
                        ? const Icon(Icons.check, color: Colors.white, size: 20)
                        : null,
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: () {
            final title = widget.titleController.text.trim();
            if (title.isEmpty) return;
            final cat = BookmarkCategory(
              id:
                  widget.existingId ??
                  'cat_${DateTime.now().millisecondsSinceEpoch}',
              title: title,
              color: _selectedColor,
            );
            Navigator.pop(context, cat);
          },
          child: Text(widget.actionLabel),
        ),
      ],
    );
  }
}
