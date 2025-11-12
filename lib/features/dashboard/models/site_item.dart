class SiteItem {
  final String id;
  final String title;
  final String address;
  final bool active;
  final String siteManager;
  final String siteSupervisor;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<String> expiredDocs; // list data  “Expired Documents”, can be empty

  const SiteItem({
    required this.id,
    required this.title,
    required this.address,
    required this.active,
    required this.siteManager,
    required this.siteSupervisor,
    required this.createdAt,
    required this.updatedAt,
    this.expiredDocs = const [],
  });
}


final demoSites = <SiteItem> [
  SiteItem(
    id: '1002567',
    title: '1002567 Thirroul Development - Alternate Loc 1002567 Thirroul Development - Alternate Loc',
    address: '50 Redman AveT, THIRROUL, NSW, Australia',
    active: true,
    siteManager: 'Luke One1',
    siteSupervisor: 'Luke McIndoe',
    createdAt: DateTime(2021, 8, 10),
    updatedAt: DateTime(2025, 10, 30),
    expiredDocs: ['Some Special Swms', 'Roof Installation #1'],
  ),
  SiteItem(
    id: '53121',
    title: '53121 My first test site My Dude',
    address: '41, 124-130 Auburn Street, Wollongong, NSW, 2500, Australia',
    active: true,
    siteManager: 'Hugh Manager',
    siteSupervisor: 'Hugh Torney',
    createdAt: DateTime(2024, 9, 24),
    updatedAt: DateTime(2025, 10, 30),
  ),
  SiteItem(
    id: '53201',
    title: '53201 This A Real Job',
    address: '124-130 Auburn Street, Wollongong, 2500, NSW, Australia',
    active: true,
    siteManager: '0422502693',
    siteSupervisor: 'Hugh Torney',
    createdAt: DateTime(2024, 9, 26),
    updatedAt: DateTime(2025, 5, 20),
  ),
];