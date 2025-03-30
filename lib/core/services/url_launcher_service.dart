import 'dart:developer';
import 'package:url_launcher/url_launcher.dart';

class UrlLauncherService {
  Future<void> sendMail() async {
    final Uri mail = Uri.parse("mailto:");
    await launchUrl(mail, mode: LaunchMode.externalApplication);
  }

  Future<void> launchPhoneCall(String? phoneNumber) async {
    if (phoneNumber != null && phoneNumber.isNotEmpty) {
      final Uri callUri = Uri(scheme: 'tel', path: phoneNumber);
      try {
        if (await canLaunchUrl(callUri)) {
          await launchUrl(callUri, mode: LaunchMode.externalApplication);
        } else {
          throw 'Could not launch $callUri';
        }
      } catch (e) {
        log('Error launching phone call: $e');
        throw 'Error launching phone dialer: $e';
      }
    } else {
      log('Invalid phone number');
    }
  }


  Future<void> launchWhatsApp(String? phoneNumber) async {
    if (phoneNumber != null && phoneNumber.isNotEmpty) {
      final Uri whatsappUri = Uri.parse("https://wa.me/$phoneNumber");
      try {
        if (await canLaunchUrl(whatsappUri)) {
          await launchUrl(whatsappUri, mode: LaunchMode.externalApplication);
        } else {
          throw 'Could not launch WhatsApp for $phoneNumber';
        }
      } catch (e) {
        log('Error launching WhatsApp: $e');
        throw 'Error launching WhatsApp: $e';
      }
    } else {
      log('Invalid phone number');
    }
  }
}
