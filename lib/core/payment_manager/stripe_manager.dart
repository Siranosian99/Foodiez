import 'dart:convert';

import 'package:dio/dio.dart';

import 'package:url_launcher/url_launcher.dart';

class PaymentManager {
  final Dio dio = Dio();
  final apiKey='sk_test_c24ac0ead85c986ad767e012b63ceafa2744deb4b87ddbc2';
  Future<bool> paymentOpen(String orderId,int amount) async {
try{
  final response = await dio.post(
    'https://paynet.am/api/v1/payments',
    options: Options(
      headers: {
        'X-Paynet-Key':
        apiKey,
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ),
    data: {
      'amount': amount,
      'order_id': orderId,
      'return_url': 'https://example.com/success',
    },
  );
  final checkoutUrl = response.data['checkout_url'];
  final bool opened = await launchUrl(
    Uri.parse(checkoutUrl),
    mode: LaunchMode.externalApplication,
  );
  print("----------------${response.data}");
  return opened;
}
catch(e){
  print('PAYNET OPEN ERROR: $e');
  return false;
}
  }


  Future<bool> checkPayment(String orderId) async {
    try {
      print('CHECK ORDER ID: $orderId');

      final response = await dio.get(
        'https://paynet.am/api/v1/orders/$orderId/payment',
        options: Options(
          headers: {
            'X-Paynet-Key': apiKey,
            'Accept': 'application/json',
          },
        ),
      );

      print('PAYNET RESPONSE: ${response.data}');

      return response.data['status'] == 'completed';
    } on DioException catch (e) {
      print('STATUS: ${e.response?.statusCode}');
      print('DATA: ${e.response?.data}');
      print('URL: ${e.requestOptions.uri}');
      print('METHOD: ${e.requestOptions.method}');

      rethrow;
    }
  }
}
