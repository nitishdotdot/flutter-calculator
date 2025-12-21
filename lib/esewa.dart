import 'package:flutter/material.dart';
import 'package:esewa_flutter/esewa_flutter.dart';

class Esewa extends StatefulWidget {
  const Esewa({super.key});

  @override
  State<Esewa> createState() => _EsewaState();
}

class _EsewaState extends State<Esewa> {
  double? amount = 100;
  double? taxAmount = 0;
  double? productServiceCharge = 0;
  double? productDeliveryCharge = 0;
  double? totalAmount;
  String serverUrl = 'https://rc-epay.esewa.com.np/api/epay/main/v2/form';
  String productCode = 'EPAYTEST';
  String? transactionUuid;
  String successUrl = 'https://developer.esewa.com.np/success';
  String failureUrl = 'https://developer.esewa.com.np/failure';
  String signedFieldNames = 'total_amount,transaction_uuid,product_code';
  String secretKey = '8gBm/:&EnhH.1/q';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          EsewaPayButton(
            width: 100,
            height: 50,
            title: 'eSewa',
            paymentConfig: ESewaConfig.dev(
              amount: amount!,
              taxAmount: taxAmount,
              productServiceCharge: productServiceCharge,
              productDeliveryCharge: productDeliveryCharge,
              totalAmount: amount,
              serverUrl: serverUrl,
              productCode: productCode,
              successUrl: successUrl,
              failureUrl: failureUrl,
              secretKey: secretKey,
            ),
            onSuccess: (resp) {
              print('Success base64: ${resp.data}');
            },
            onFailure: (message) {
              print('Failed: $message');
            },
          ),
        ],
      ),
    );
  }
}
