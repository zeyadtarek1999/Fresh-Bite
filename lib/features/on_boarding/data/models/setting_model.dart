// lib/features/on_boarding/data/models/settings_model.dart
import 'package:FreshBite/features/on_boarding/domain/entities/setting_entity.dart';

class SettingsModel extends SettingsEntity {
    SettingsModel({
    required List<String> bannerImages,
    String? productListTextEn,
    String? productListTextAr,
    String? dayStart,
    String? dayEnd,
    String? minimumOrder,
    String? customerServiceNumber,
  }) : super(
    bannerImages: bannerImages,
    productListTextEn: productListTextEn,
    productListTextAr: productListTextAr,
    dayStart: dayStart,
    dayEnd: dayEnd,
    minimumOrder: minimumOrder,
    customerServiceNumber: customerServiceNumber,
  );

  factory SettingsModel.fromJson(Map<String, dynamic> json) {
    // Some endpoints wrap the payload under `data`; handle both shapes. [web:644]
    final root = (json['data'] is Map<String, dynamic>)
        ? json['data'] as Map<String, dynamic>
        : json;

    // banner_image can be a List or a single String; normalize to List<String>. [web:855]
    final bannerRaw = root['banner_image'];
    final List<String> banners = switch (bannerRaw) {
      List list => list.whereType<String>().toList(),
      String s => s.isNotEmpty ? <String>[s] : <String>[],
      _ => <String>[],
    };

    // product_list_text is an optional map; values may be null. [web:644]
    final plt = root['product_list_text'];
    final String? textEn = (plt is Map) ? (plt['en']?.toString()) : null;
    final String? textAr = (plt is Map) ? (plt['ar']?.toString()) : null;

    // Optional times and minimum order; keep null if missing to reflect payload. [web:657]
    final String? dayStart = root['day_start']?.toString();
    final String? dayEnd = root['day_end']?.toString();
    final String? minimumOrder = root['minimum_order']?.toString();
    final String? customerServiceNumber = root['customer_service_number']?.toString();

    return SettingsModel(
      bannerImages: banners,
      productListTextEn: textEn,
      productListTextAr: textAr,
      dayStart: dayStart,
      dayEnd: dayEnd,
      minimumOrder: minimumOrder,
      customerServiceNumber: customerServiceNumber,
    );
  }

  // Optional helper if callers expect an entity explicitly. Since the model extends
  // the entity, returning `this` is sufficient.
  SettingsEntity toEntity() => this;
}
