// ignore_for_file: unnecessary_null_comparison

import 'package:url_launcher/url_launcher.dart';

import '../core/helpers/navigator/named_navigator_impl.dart';
import 'alert_message.dart';

void launchURL(String? url) async {
  final Uri launcher = Uri(scheme: 'https', path: url!.replaceAll('https', ''));
  if (url == null || url == '') {
    showErrorToast(NamedNavigatorImpl.context, msg: 'url not found');
  }
  if (!await launchUrl(launcher)) {
    throw 'Could not launch $url';
  }
}
