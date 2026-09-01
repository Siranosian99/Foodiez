import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:foodiez/models/food_model.dart';
import 'package:foodiez/user/viewmodels/request_order_provider.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class PaymentManager {
  final Dio dio = Dio();

  Future<dynamic> paymentOpen() async {
    final response = await dio.post(
      'https://paynet.am/api/v1/payments',
      options: Options(
        headers: {
          'X-Paynet-Key':
              'sk_test_c24ac0ead85c986ad767e012b63ceafa2744deb4b87ddbc2',
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
      data: {
        'amount': 12000,
        'order_id': 'ORDER_123',
        'return_url': 'https://example.com/success',
      },
    );

    final checkoutUrl = response.data['checkout_url'];
    await launchUrl(checkoutUrl);
    return checkoutUrl;
  }

  Future<void> _launchInBrowserView(Uri url) async {
    if (!await launchUrl(url, mode: LaunchMode.inAppBrowserView)) {
      throw Exception('Could not launch $url');
    }
  }
}
