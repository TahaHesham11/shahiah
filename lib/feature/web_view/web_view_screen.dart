import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../../../../core/consts/app_colors.dart';

class WebViewScreen extends StatelessWidget {
  final String url;
  const WebViewScreen({super.key, required this.url});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Web View'), backgroundColor: AppColors.kPrimary),
      body: WebView(initialUrl: url, javascriptMode: JavascriptMode.unrestricted),
    );
  }
}
