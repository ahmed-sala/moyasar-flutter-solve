import 'package:moyasar/src/models/payment_type.dart';
import 'package:moyasar/src/models/sources/card/card_company.dart';
import 'package:moyasar/src/models/sources/payment_response_source.dart';

class CardPaymentResponseSource implements PaymentResponseSource {
  @override
  PaymentType type = PaymentType.creditcard;

  final CardCompany company;
  final String name;
  final String number;
  final String gatewayId;
  String? referenceNumber;
  String? token;
  String? message;
  String transactionUrl;

  CardPaymentResponseSource({
    required this.company,
    required this.name,
    required this.number,
    required this.gatewayId,
    this.referenceNumber,
    this.token,
    this.message,
    required this.transactionUrl,
  });

  CardPaymentResponseSource.fromJson(Map<String, dynamic> json)
      : company = _parseCardCompany(json['company']),
        name = json['name']?.toString() ?? '',
        number = json['number']?.toString() ?? '',
        gatewayId = json['gateway_id']?.toString() ?? '',
        referenceNumber = json['reference_number']?.toString(),
        token = json['token']?.toString(),
        message = json['message']?.toString(),
        transactionUrl = json['transaction_url']?.toString() ?? '';

  static CardCompany _parseCardCompany(dynamic value) {
    if (value == null) return CardCompany.unknown;
    final companyName = value.toString().toLowerCase();
    switch (companyName) {
      case 'visa':
        return CardCompany.visa;
      case 'master':
      case 'mastercard':
        return CardCompany.master;
      case 'mada':
        return CardCompany.mada;
      case 'amex':
        return CardCompany.amex;
      default:
        return CardCompany.unknown;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'company': company.name,
      'name': name,
      'number': number,
      'gateway_id': gatewayId,
      'reference_number': referenceNumber,
      'token': token,
      'message': message,
      'transaction_url': transactionUrl,
    };
  }
}