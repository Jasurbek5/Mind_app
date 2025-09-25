import 'package:exa_app/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:exa_app/3_dars/view_model/minds_view_model.dart';
import 'package:exa_app/3_dars/data/model/mind_model.dart';

class MindEditPage extends StatefulWidget {
  final MindModel mind;

  const MindEditPage({super.key, required this.mind});

  @override
  State<MindEditPage> createState() => _MindEditPageState();
}

class _MindEditPageState extends State<MindEditPage> {
  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    TextEditingController mindController = TextEditingController(
      text: widget.mind.mind,
    );
    TextEditingController authorController = TextEditingController(
      text: widget.mind.author,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(localizations.editMind),
        backgroundColor: theme.colorScheme.primary,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              TextField(
                controller: authorController,
                decoration: InputDecoration(
                  labelText: localizations.subjectLabel,
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: mindController,
                maxLines: null,
                keyboardType: TextInputType.multiline,
                decoration: InputDecoration(
                  labelText: localizations.mind,
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  if (mindController.text.trim().isNotEmpty &&
                      authorController.text.trim().isNotEmpty) {
                    final updatedMind = MindModel(
                      id: widget.mind.id,
                      mind: mindController.text.trim(),
                      author: authorController.text.trim(),
                    );

                    context.read<MindsViewModel>().editMind(updatedMind);
                    Navigator.pop(context);
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.colorScheme.primary,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  localizations.save,
                  style: TextStyle(
                    color: theme.colorScheme.onPrimary,
                    fontSize: 18,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
