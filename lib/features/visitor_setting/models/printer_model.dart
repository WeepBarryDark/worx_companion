enum PrintOption {
  visitorSmall('Visitor Pass - Small'),
  visitorLarge('Visitor Pass - Large'),
  contractorPass('Contractor Pass'),
  staffBadge('Staff Badge');

  final String label;
  const PrintOption(this.label);
}

enum PaperSize {
  size62('62 mm'),
  size103('103 mm'),
  a6('A6'),
  a7('A7');

  final String label;
  const PaperSize(this.label);
}
