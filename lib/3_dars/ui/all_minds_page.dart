import 'package:exa_app/3_dars/ui/widgets/app_drower.dart';
import 'package:exa_app/3_dars/ui/widgets/mind_item.dart';
import 'package:exa_app/3_dars/ui/write_to_db_page.dart';
import 'package:exa_app/3_dars/view_model/minds_view_model.dart';
import 'package:exa_app/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AllMindsPage extends StatefulWidget {
  const AllMindsPage({super.key});

  @override
  State<AllMindsPage> createState() => _AllMindsPageState();
}

class _AllMindsPageState extends State<AllMindsPage> {
  bool isFetched = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!isFetched) {
        context.read<MindsViewModel>().readMinds();
        isFetched = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(localizations.allMinds),
        centerTitle: true,
        backgroundColor: theme.colorScheme.primary,
      ),
      drawer: const AppDrawer(),
      body: Consumer<MindsViewModel>(
        builder: (context, value, child) {
          if (value.isLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (value.minds == null || value.minds!.isEmpty) {
            return Center(
              child: Text(
                localizations.noMind,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            );
          } else {
            return ListView.builder(
              itemCount: value.minds!.length,
              itemBuilder: (context, index) {
                final mind = value.minds![index];
                return MindItem(mind: mind, index: index);
              },
            );
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => WriteToDbPage()),
          );
        },
        backgroundColor: theme.colorScheme.primary,
        child: const Icon(Icons.add),
      ),
    );
  }
}
