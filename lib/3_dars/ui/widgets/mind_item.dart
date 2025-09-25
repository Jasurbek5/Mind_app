import 'package:exa_app/3_dars/ui/mind_edit_page.dart';
import 'package:exa_app/3_dars/view_model/minds_view_model.dart';
import 'package:flutter/material.dart';
import 'package:exa_app/3_dars/data/model/mind_model.dart';
import 'package:provider/provider.dart';

class MindItem extends StatelessWidget {
  const MindItem({super.key, required this.mind, required this.index});

  final MindModel mind;
  final int index;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      elevation: 2,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: theme.dividerColor, width: 1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        onTap: () {
          // 🔵 Bu yerda dialog ochiladi
          showDialog(
            context: context,
            builder:
                (_) => AlertDialog(
                  title: Text(mind.author),
                  content: Text(mind.mind),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text(
                        "Yopish",
                        style: TextStyle(color: theme.colorScheme.primary),
                      ),
                    ),
                  ],
                ),
          );
        },
        leading: CircleAvatar(
          backgroundColor: theme.colorScheme.primary,
          child: Text(
            '${index + 1}', // Raqam chiqariladi (1-dan boshlab)
            style: TextStyle(color: theme.colorScheme.onPrimary),
          ),
        ),
        title: Text(
          mind.author,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
        subtitle: Text(
          mind.mind,
          style: theme.textTheme.bodyMedium?.copyWith(color: theme.hintColor),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: Icon(Icons.edit, color: Colors.orange),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => MindEditPage(mind: mind),
                  ),
                );
              },
            ),
            IconButton(
              icon: Icon(Icons.delete, color: Colors.red),
              onPressed: () {
                if (mind.id != null) {
                  context.read<MindsViewModel>().deleteMind(mind.id!);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
