
import 'package:material_ui/material_ui.dart';

import '../entry.dart';
import 'mood_icon.dart';

/// One entry in the home screen's list: a Card with a ListTile inside.
class EntryCard extends StatelessWidget {
  const EntryCard({super.key, required this.entry, required this.onTap});

  final Entry entry;

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        // TODO 2 SOLVED
        leading: Icon(moodIcon(entry.mood)),
        title: Text(
          entry.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text(formatDate(entry.date)),
        trailing: Text(entry.mood.label),
        onTap: onTap,
      ),
    );
  }
}
