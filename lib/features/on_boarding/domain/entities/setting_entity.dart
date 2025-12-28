// lib/features/on_boarding/domain/entities/setting_entity.dart
class SettingsEntity {
  final List<String> bannerImages;     // full list from API
  final String? productListTextEn;     // may be null
  final String? productListTextAr;     // may be null
  final String? dayStart;              // may be null
  final String? dayEnd;                // may be null
  final String? minimumOrder;          // may be null
  final String? customerServiceNumber; // may be null

  const SettingsEntity({
    required this.bannerImages,
    this.productListTextEn,
    this.productListTextAr,
    this.dayStart,
    this.dayEnd,
    this.minimumOrder,
    this.customerServiceNumber,
  });
}
