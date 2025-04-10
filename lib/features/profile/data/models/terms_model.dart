import 'package:freshBakes/features/profile/domain/entities/terms_entity.dart';

class TermsModel extends TermsEntity {
  final String status;
  final String msg;

  TermsModel({
    required this.status,
    required this.msg,
    required String title,
    required String subtitle,
    required String content,
  }) : super(title: title, subtitle: subtitle, content: content);

  factory TermsModel.fromJson(Map<String, dynamic> json, {String locale = 'ar'}) {
    final data = json['data'];
    final title = data['title'][locale] ?? '';
    final subtitle = data['subtitle'][locale] ?? '';
    final content = data['content'][locale] ?? '';

    return TermsModel(
      status: json['status'] ?? '',
      msg: json['msg'] ?? '',
      title: title,
      subtitle: subtitle,
      content: content,
    );
  }
}
