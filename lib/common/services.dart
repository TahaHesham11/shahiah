// ignore_for_file: unnecessary_null_comparison

import 'package:url_launcher/url_launcher.dart';

import 'alert_message.dart';

void launchURL(String? url) async {
  final Uri launcher = Uri(scheme: 'https', path: url!.replaceAll('https', ''));
  if (url == null || url == '') {
    showErrorToastNormal('url not found');
  }
  if (!await launchUrl(launcher)) {
    throw 'Could not launch $url';
  }
}
