import 'dart:developer';

import 'package:url_launcher/url_launcher.dart';

class PhoneService {

  Future<void> launchPhoneCall(String? phoneNumber) async {
    if (phoneNumber != null && phoneNumber.isNotEmpty) {
      final Uri callUri = Uri(scheme: 'tel', path: phoneNumber);
      if (await canLaunchUrl(callUri)) {
        await launchUrl(callUri);
      } else {
        throw 'Could not launch $callUri';
      }
    } else {
      log('Invalid phone number');
    }
  }

  Future<void> launchWhatsApp(String? phoneNumber) async {
    if (phoneNumber != null && phoneNumber.isNotEmpty) {
      final Uri whatsappUri = Uri.parse("https://wa.me/$phoneNumber");
      if (await canLaunchUrl(whatsappUri)) {
        await launchUrl(whatsappUri);
      } else {
        throw 'Could not launch WhatsApp for $phoneNumber';
      }
    } else {
      log('Invalid phone number');
    }
  }
}
