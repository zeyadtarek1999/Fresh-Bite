class Address {
  final String name;
  final String details;
  final bool isPrimary;

  Address({
    required this.name,
    required this.details,
    this.isPrimary = false,
  });
}
