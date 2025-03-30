class SettingsEntity {
  final String bannerImage;
  final String productListTextEn;
  final String productListTextAr;
  final String dayStart;
  final String dayEnd;
  final String minimumOrder;

  const SettingsEntity({
    required this.bannerImage,
    required this.productListTextEn,
    required this.productListTextAr,
    required this.dayStart,
    required this.dayEnd,
    required this.minimumOrder,
  });
}
