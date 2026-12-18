part of '../../models.dart';

/// AdditionalResource
class AdditionalResource implements Model {
  /// Resource name
  final String name;

  /// Resource unit
  final String unit;

  /// Price currency
  final String currency;

  /// Price
  final double price;

  /// Resource value
  final int value;

  /// Number of base units in one billed unit, such as bytes in a GB. Set only for resources measured in a smaller unit than they are billed in.
  final int? multiplier;

  /// Description on invoice
  final String invoiceDesc;

  AdditionalResource({
    required this.name,
    required this.unit,
    required this.currency,
    required this.price,
    required this.value,
    this.multiplier,
    required this.invoiceDesc,
  });
  factory AdditionalResource.fromMap(
    Map<String, dynamic> map,
  ) {
    map = {
      'name': "",
      'unit': "",
      'currency': "",
      'price': 0,
      'value': 0,
      'invoiceDesc': "",
      ...map,
    };

    return AdditionalResource(
      name: map['name'].toString(),
      unit: map['unit'].toString(),
      currency: map['currency'].toString(),
      price: map['price'].toDouble(),
      value: map['value'],
      multiplier: map['multiplier'],
      invoiceDesc: map['invoiceDesc'].toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      "name": name,
      "unit": unit,
      "currency": currency,
      "price": price,
      "value": value,
      "multiplier": multiplier,
      "invoiceDesc": invoiceDesc,
    };
  }
}
