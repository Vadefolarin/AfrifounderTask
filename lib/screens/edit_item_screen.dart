import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../models/item.dart';
import '../providers/items_provider.dart';
import '../widgets/item_form.dart';

class EditItemScreen extends ConsumerStatefulWidget {
  const EditItemScreen({super.key, this.item});

  final Item? item;

  @override
  ConsumerState<EditItemScreen> createState() => _EditItemScreenState();
}

class _EditItemScreenState extends ConsumerState<EditItemScreen> {
  @override
  Widget build(BuildContext context) {
    final isEditing = widget.item != null;
    final itemsNotifier = ref.read(itemsProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: Text(isEditing ? 'Edit Item' : 'Add Item')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: ItemForm(
          initialTitle: widget.item?.title,
          initialDescription: widget.item?.description,
          onSave: (title, description) {
            if (isEditing) {
              final updatedItem = widget.item!.copyWith(
                title: title,
                description: description,
                updatedAt: DateTime.now(),
              );
              itemsNotifier.updateItem(updatedItem);
            } else {
              final newItem = Item(
                id: DateTime.now().millisecondsSinceEpoch.toString(),
                title: title,
                description: description,
                createdAt: DateTime.now(),
                updatedAt: DateTime.now(),
              );
              itemsNotifier.addItem(newItem);
            }
            Navigator.of(context).pop();
          },
          onCancel: () {
            Navigator.of(context).pop();
          },
        ),
      ),
    );
  }
}
