import '../models/site_item.dart';

class DashboardController {
  bool showActiveOnly = false;
  String searchQuery = '';

  final List<SiteItem> _all = List.of(demoSites);

  List<SiteItem> get filtered {
    Iterable<SiteItem> items = _all;
    if (showActiveOnly) {
      items = items.where((e) => e.active);
    }
    if (searchQuery.isNotEmpty)
    {
      final q = searchQuery.toLowerCase();
      items = items.where((e) => 
        e.title.toLowerCase().contains(q) ||
        e.address.toLowerCase().contains(q) ||
        e.siteManager.toLowerCase().contains(q) ||
        e.siteSupervisor.toLowerCase().contains(q));
    }
    return items.toList(growable: false);
  }

  void updateSearch(String q) => searchQuery = q.trim();

  void clearSearch() => searchQuery = '';

  void toggleActiveFilter(bool v) => showActiveOnly = v;

}