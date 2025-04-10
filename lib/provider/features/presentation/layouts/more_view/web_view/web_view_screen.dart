import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shahiah/features/presentation/layouts/more_view/web_view/web_view_screen.dart';

import '../payment/cubit/payment_cubit.dart';

export 'package:webview_flutter/webview_flutter.dart';

class WebViewScreen extends StatelessWidget {
  final PaymentCubit paymentCubit;
  const WebViewScreen({super.key, required this.paymentCubit});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder(
        bloc: paymentCubit,
        builder: (context, state) {
          return WebView(
            initialUrl: paymentCubit.amountProviderModel!.data!.paymentReceipt,
            javascriptMode: JavascriptMode.unrestricted,
          );
        },
      ),
    );
  }
}
