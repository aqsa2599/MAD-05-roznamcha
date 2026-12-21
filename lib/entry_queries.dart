
import 'entry.dart';

/// The orders the home screen can show the entries in.
enum SortOrder { newestFirst, oldestFirst, titleAToZ }

/// Returns the entries whose title contains [query].
List<Entry> searchEntries(List<Entry> entries, String query) {
  // TODO 3 SOLVED
  final searchQuery = query.trim().toLowerCase();

  return entries
      .where((entry) => entry.title.toLowerCase().contains(searchQuery))
      .toList();
}

/// Returns a new list with the same entries in the given [order].
List<Entry> sortEntries(List<Entry> entries, SortOrder order) {
  // TODO 4 SOLVED
  final sortedEntries = [...entries];

  switch (order) {
    case SortOrder.newestFirst:
      sortedEntries.sort(
        (a, b) => b.date.compareTo(a.date),
      );
      break;

    case SortOrder.oldestFirst:
      sortedEntries.sort(
        (a, b) => a.date.compareTo(b.date),
      );
      break;

    case SortOrder.titleAToZ:
      sortedEntries.sort(
        (a, b) => a.title.toLowerCase().compareTo(
              b.title.toLowerCase(),
            ),
      );
      break;
  }

  return sortedEntries;
}
