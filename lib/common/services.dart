import 'package:url_launcher/url_launcher.dart';

void launchURL({String? url}) async {
  final Uri launcher = Uri(scheme: 'https', path: url!.replaceAll('https', ''));
  if (!await launchUrl(launcher)) {
    throw 'Could not launch $url';
  }
}
