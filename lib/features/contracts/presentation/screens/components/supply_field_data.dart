class SupplyFieldData {
  final String label;
  final String value;
  final bool isLink;

  const SupplyFieldData({
    required this.label,
    required this.value,
    this.isLink = false,
  });
}
