import 'package:freshBakes/features/on_boarding/domain/entities/setting_entity.dart';

class SettingsModel extends SettingsEntity {
  const SettingsModel({
    required String bannerImage,
    required String productListTextEn,
    required String productListTextAr,
    required String dayStart,
    required String dayEnd,
    required String minimumOrder,
  }) : super(
    bannerImage: bannerImage,
    productListTextEn: productListTextEn,
    productListTextAr: productListTextAr,
    dayStart: dayStart,
    dayEnd: dayEnd,
    minimumOrder: minimumOrder,
  );

  factory SettingsModel.fromJson(Map<String, dynamic> json) {
    final productListText = json['product_list_text'] ?? {};

    return SettingsModel(
      bannerImage: json['banner_image'] ?? '',
      productListTextEn: productListText['en'] ?? '',
      productListTextAr: productListText['ar'] ?? '',
      dayStart: json['day_start'] ?? '',
      dayEnd: json['day_end'] ?? '',
      minimumOrder: json['minimum_order'] ?? '',
    );
  }

  // Convert SettingsModel to SettingsEntity
  SettingsEntity toEntity() {
    return SettingsEntity(
      bannerImage: this.bannerImage,
      productListTextEn: this.productListTextEn,
      productListTextAr: this.productListTextAr,
      dayStart: this.dayStart,
      dayEnd: this.dayEnd,
      minimumOrder: this.minimumOrder,
    );
  }
}
